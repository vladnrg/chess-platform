-- 219: XP dublu pentru partidele în care aplici deschiderea dintr-un curs (cerut pe 2026-12-17).
--
-- Regula: jucătorul face cel puţin 10 mutări de-ale lui, de la începutul partidei, exact ca
-- într-o variantă (sau linia principală) dintr-un capitol de curs pe care l-a parcurs deja în
-- aplicaţie (capitolul e în user_course_progress.completed_lesson_ids) şi cu culoarea capitolului.
-- Atunci, în partidele clasate:
--   victorie şi remiză: XP-ul obişnuit, dublat;
--   înfrângere: +10 XP pentru deschiderea aplicată (altfel 0);
-- tot în limita zilnică de partide cu acelaşi adversar (daily_xp_limit), ca până acum.
-- Fiecare partidă cu deschiderea aplicată se ţine minte (match_openings), pentru mesajul de la
-- final şi pentru insigne (user_badges): prima, 10 şi 50 de partide, şi „<curs> în practică”
-- după 10 partide cu acelaşi curs. Insignele numără doar partidele care au dat XP, ca să nu
-- se poată strânge cu partide amicale repetate.

-- ── Tabele ──────────────────────────────────────────────────────────────────
alter table public.matches
  add column if not exists white_xp integer not null default 0,
  add column if not exists black_xp integer not null default 0;

create table if not exists public.match_openings (
  match_id uuid not null references public.matches on delete cascade,
  user_id uuid not null references public.profiles on delete cascade,
  course_id uuid not null references public.courses on delete cascade,
  opening_line_id uuid not null references public.opening_lines on delete cascade,
  varianta text not null,
  mutari integer not null,
  xp_acordat boolean not null default false,
  creat_la timestamptz not null default now(),
  primary key (match_id, user_id)
);
alter table public.match_openings enable row level security;
drop policy if exists "match_openings_citire" on public.match_openings;
create policy "match_openings_citire" on public.match_openings for select to authenticated using (true);
grant select on public.match_openings to authenticated;

create table if not exists public.user_badges (
  user_id uuid not null references public.profiles on delete cascade,
  badge text not null,
  course_id uuid references public.courses on delete cascade,
  awarded_at timestamptz not null default now(),
  primary key (user_id, badge)
);
alter table public.user_badges enable row level security;
drop policy if exists "user_badges_citire" on public.user_badges;
create policy "user_badges_citire" on public.user_badges for select to authenticated using (true);
grant select on public.user_badges to authenticated;

-- ── Ce deschidere din curs a aplicat jucătorul ─────────────────────────────
-- Cea mai lungă potrivire de la începutul partidei, dacă are cel puţin 10 mutări ale lui.
create or replace function public.deschidere_aplicata(p_user uuid, p_moves text, p_color text)
returns table (course_id uuid, opening_line_id uuid, varianta text, mutari integer)
language plpgsql stable security definer set search_path = public as $$
declare
  v_joc text[] := string_to_array(nullif(trim(p_moves), ''), ' ');
  v_gata uuid[];
  r record;
  v jsonb;
  v_lin text[];
  v_comune integer;
  v_ale_mele integer;
  v_best integer := 0;
  v_curs uuid; v_linie uuid; v_nume text;
begin
  if v_joc is null then return; end if;
  select coalesce(array_agg(x), '{}') into v_gata
    from public.user_course_progress ucp, unnest(ucp.completed_lesson_ids) x
   where ucp.user_id = p_user;
  if coalesce(array_length(v_gata, 1), 0) = 0 then return; end if;

  for r in
    select l.id, l.course_id as curs, l.moves_uci, l.variante, mp.moves_uci as plan
      from public.opening_lines l
      left join public.middlegame_plans mp on mp.opening_line_id = l.id
     where l.id = any(v_gata) and l.user_color = p_color
  loop
    for v in
      select jsonb_build_object('nume', 'Linia principală', 'moves_uci', trim(coalesce(r.moves_uci, '') || ' ' || coalesce(r.plan, '')))
      union all
      select e from jsonb_array_elements(coalesce(r.variante, '[]'::jsonb)) e
    loop
      v_lin := case jsonb_typeof(v->'moves_uci')
                 when 'array' then array(select jsonb_array_elements_text(v->'moves_uci'))
                 else string_to_array(nullif(trim(v->>'moves_uci'), ''), ' ') end;
      continue when v_lin is null;
      v_comune := 0;
      while v_comune < least(array_length(v_joc, 1), array_length(v_lin, 1))
        and v_joc[v_comune + 1] = v_lin[v_comune + 1] loop
        v_comune := v_comune + 1;
      end loop;
      v_ale_mele := case when p_color = 'white' then (v_comune + 1) / 2 else v_comune / 2 end;
      if v_ale_mele > v_best then
        v_best := v_ale_mele; v_curs := r.curs; v_linie := r.id; v_nume := v->>'nume';
      end if;
    end loop;
  end loop;

  if v_best >= 10 then
    course_id := v_curs; opening_line_id := v_linie; varianta := v_nume; mutari := v_best;
    return next;
  end if;
end;
$$;
revoke execute on function public.deschidere_aplicata(uuid, text, text) from public, anon, authenticated;

-- ── Insignele ───────────────────────────────────────────────────────────────
create or replace function public.acorda_insigne_deschideri(p_user uuid, p_course uuid)
returns void language plpgsql security definer set search_path = public as $$
declare
  v_total integer;
  v_curs integer;
begin
  select count(*) into v_total from public.match_openings where user_id = p_user and xp_acordat;
  if v_total >= 1 then insert into public.user_badges (user_id, badge) values (p_user, 'deschidere-1') on conflict do nothing; end if;
  if v_total >= 10 then insert into public.user_badges (user_id, badge) values (p_user, 'deschidere-10') on conflict do nothing; end if;
  if v_total >= 50 then insert into public.user_badges (user_id, badge) values (p_user, 'deschidere-50') on conflict do nothing; end if;

  select count(*) into v_curs from public.match_openings where user_id = p_user and course_id = p_course and xp_acordat;
  if v_curs >= 10 then
    insert into public.user_badges (user_id, badge, course_id) values (p_user, 'curs:' || p_course, p_course) on conflict do nothing;
  end if;
end;
$$;
revoke execute on function public.acorda_insigne_deschideri(uuid, uuid) from public, anon, authenticated;

-- ── finish_match, cu deschiderea din curs ──────────────────────────────────
create or replace function public.finish_match(
  p_match_id uuid, p_result text, p_reason text
)
returns void language plpgsql security definer as $$
declare
  v_m public.matches%rowtype;
  v_winner uuid;
  v_loser uuid;
  v_winner_league text;
  v_loser_league text;
  v_diff integer;
  v_xp integer := 0;
  v_recent integer;
  v_white_xp integer;
  v_black_xp integer;
  v_white_ok boolean := false;
  v_black_ok boolean := false;
  v_white_gain integer := 0;
  v_black_gain integer := 0;
  -- deschiderea aplicată, pe culori (null dacă nu)
  v_w_curs uuid; v_w_linie uuid; v_w_var text; v_w_mut integer;
  v_b_curs uuid; v_b_linie uuid; v_b_var text; v_b_mut integer;
begin
  select * into v_m from public.matches where id = p_match_id for update;
  if not found then raise exception 'match_not_found'; end if;
  if v_m.status <> 'active' then return; end if;  -- deja încheiată, nimic de făcut

  if p_result = 'white' then
    v_winner := v_m.white_id; v_loser := v_m.black_id;
    v_winner_league := v_m.white_league; v_loser_league := v_m.black_league;
  elsif p_result = 'black' then
    v_winner := v_m.black_id; v_loser := v_m.white_id;
    v_winner_league := v_m.black_league; v_loser_league := v_m.white_league;
  end if;

  -- Câte partide clasate au jucat deja azi, cei doi între ei
  select count(*) into v_recent
  from public.matches
  where status = 'finished' and rated
    and finished_at >= date_trunc('day', now())
    and ((white_id = v_m.white_id and black_id = v_m.black_id)
      or (white_id = v_m.black_id and black_id = v_m.white_id));

  select d.course_id, d.opening_line_id, d.varianta, d.mutari into v_w_curs, v_w_linie, v_w_var, v_w_mut
    from public.deschidere_aplicata(v_m.white_id, v_m.moves, 'white') d;
  select d.course_id, d.opening_line_id, d.varianta, d.mutari into v_b_curs, v_b_linie, v_b_var, v_b_mut
    from public.deschidere_aplicata(v_m.black_id, v_m.moves, 'black') d;

  if v_m.rated then
    select xp into v_white_xp from public.profiles where id = v_m.white_id;
    select xp into v_black_xp from public.profiles where id = v_m.black_id;
    v_white_ok := v_recent < public.daily_xp_limit(v_white_xp);
    v_black_ok := v_recent < public.daily_xp_limit(v_black_xp);

    if p_result = 'draw' then
      v_diff := public.league_rank(v_m.white_league) - public.league_rank(v_m.black_league);
      if v_white_ok then
        v_white_gain := case when v_diff < 0 then 20 when v_diff > 0 then 5 else 10 end
                        * case when v_w_mut is not null then 2 else 1 end;
      end if;
      if v_black_ok then
        v_black_gain := case when v_diff > 0 then 20 when v_diff < 0 then 5 else 10 end
                        * case when v_b_mut is not null then 2 else 1 end;
      end if;
      v_xp := greatest(v_white_gain, v_black_gain);

    elsif v_winner is not null then
      v_diff := public.league_rank(v_loser_league) - public.league_rank(v_winner_league);
      v_xp := case
        when v_diff > 0 then 40   -- adversar dintr-o ligă superioară
        when v_diff < 0 then 15   -- adversar dintr-o ligă inferioară
        else 25                   -- aceeaşi ligă
      end;
      if v_winner = v_m.white_id then
        v_white_gain := case when v_white_ok then v_xp * case when v_w_mut is not null then 2 else 1 end else 0 end;
        v_black_gain := case when v_black_ok and v_b_mut is not null then 10 else 0 end;
        v_xp := v_white_gain;
      else
        v_black_gain := case when v_black_ok then v_xp * case when v_b_mut is not null then 2 else 1 end else 0 end;
        v_white_gain := case when v_white_ok and v_w_mut is not null then 10 else 0 end;
        v_xp := v_black_gain;
      end if;
    end if;

    if v_white_gain > 0 then
      perform public.award_xp(v_m.white_id, v_white_gain, case when v_w_mut is not null then 'partida-deschidere' else 'partida' end);
    end if;
    if v_black_gain > 0 then
      perform public.award_xp(v_m.black_id, v_black_gain, case when v_b_mut is not null then 'partida-deschidere' else 'partida' end);
    end if;
  end if;

  if v_w_mut is not null then
    insert into public.match_openings (match_id, user_id, course_id, opening_line_id, varianta, mutari, xp_acordat)
    values (p_match_id, v_m.white_id, v_w_curs, v_w_linie, v_w_var, v_w_mut, v_white_gain > 0)
    on conflict do nothing;
    if v_white_gain > 0 then perform public.acorda_insigne_deschideri(v_m.white_id, v_w_curs); end if;
  end if;
  if v_b_mut is not null then
    insert into public.match_openings (match_id, user_id, course_id, opening_line_id, varianta, mutari, xp_acordat)
    values (p_match_id, v_m.black_id, v_b_curs, v_b_linie, v_b_var, v_b_mut, v_black_gain > 0)
    on conflict do nothing;
    if v_black_gain > 0 then perform public.acorda_insigne_deschideri(v_m.black_id, v_b_curs); end if;
  end if;

  update public.matches set
    status = 'finished',
    result = p_result,
    result_reason = p_reason,
    winner_id = v_winner,
    xp_awarded = v_xp,
    white_xp = v_white_gain,
    black_xp = v_black_gain,
    finished_at = now()
  where id = p_match_id;
end;
$$;

revoke execute on function public.finish_match(uuid, text, text) from authenticated;
