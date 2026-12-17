-- 220: prima victorie a zilei într-o partidă clasată dublează XP-ul câştigat (cerut pe 2026-12-17).
-- Se adaugă peste dublarea pentru deschiderea din curs: 25 XP devin 50 cu deschiderea şi 100
-- dacă e şi prima victorie a zilei. Ziua se socoteşte după ora României. Restul e ca în 219.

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
  v_prima boolean;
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

      -- Prima victorie a zilei (ora României), cu orice adversar: XP-ul câştigat se dublează.
      select not exists (
        select 1 from public.matches
         where winner_id = v_winner and rated and status = 'finished'
           and finished_at >= (date_trunc('day', now() at time zone 'Europe/Bucharest') at time zone 'Europe/Bucharest')
      ) into v_prima;
      if v_prima then
        if v_winner = v_m.white_id then v_white_gain := v_white_gain * 2; v_xp := v_white_gain;
        else v_black_gain := v_black_gain * 2; v_xp := v_black_gain; end if;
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
