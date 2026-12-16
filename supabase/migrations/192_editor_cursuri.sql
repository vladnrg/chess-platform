-- ============================================================
-- 192 · Editorul de cursuri (cerut pe 2026-12-16)
--
-- Utilizatorul (vladnrg) îşi scrie textele direct în aplicaţie, pe pagina
-- /editor, în loc să trimită capturi. Tabelele cursurilor rămân doar de citit
-- pentru toată lumea; scrierea trece prin două funcţii care verifică întâi că
-- omul e în `editori_cursuri`. Rândurile de acolo se pun doar prin migrări,
-- la fel ca la `continut_deblocat` (163): nimeni nu şi le poate da singur.
--
-- Varianta: 0 = linia principală (deschiderea + continuarea din
-- `middlegame_plans`, lipite la încărcare), k = `variante[k - 1]`.
-- ============================================================

create table if not exists public.editori_cursuri (
  user_id uuid primary key references public.profiles(id) on delete cascade,
  creat_la timestamptz not null default now()
);

alter table public.editori_cursuri enable row level security;

drop policy if exists "fiecare se vede pe sine" on public.editori_cursuri;
create policy "fiecare se vede pe sine" on public.editori_cursuri
  for select to authenticated using (auth.uid() = user_id);

grant select on public.editori_cursuri to authenticated;

insert into public.editori_cursuri (user_id)
select id from public.profiles where username = 'vladnrg'
on conflict (user_id) do nothing;

create or replace function public.este_editor() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.editori_cursuri where user_id = auth.uid())
$$;

/** Cheile semi-mutărilor de la `lungime` încolo, scoase (cele ca `final` rămân). */
create or replace function public.editor_taie_chei(obj jsonb, lungime int) returns jsonb
language sql immutable set search_path = public as $$
  select coalesce(jsonb_object_agg(k, v), '{}'::jsonb)
    from jsonb_each(coalesce(obj, '{}'::jsonb)) as e(k, v)
   where k !~ '^\d+$' or k::int < lungime
$$;

/** Cheia `cheie` din `obj` primeşte textul `t`; text gol = cheia dispare. */
create or replace function public.editor_pune_text(obj jsonb, cheie text, t text) returns jsonb
language sql immutable set search_path = public as $$
  select case when t is null then coalesce(obj, '{}'::jsonb) - cheie
              else coalesce(obj, '{}'::jsonb) || jsonb_build_object(cheie, t) end
$$;

-- Textul unui balon (cheia = semi-mutarea adversarului) sau finalul (cheia `final`).
create or replace function public.editor_text(p_linie uuid, p_varianta int, p_cheie text, p_text text)
returns void language plpgsql security definer set search_path = public as $$
declare
  t text := nullif(btrim(coalesce(p_text, '')), '');
  n0 int;
  plan_id uuid;
  i int := p_varianta - 1;
begin
  if not public.este_editor() then raise exception 'Doar editorii pot modifica textele cursurilor'; end if;
  if p_cheie !~ '^(\d+|final)$' then raise exception 'Cheie necunoscută: %', p_cheie; end if;

  if p_varianta > 0 then
    update public.opening_lines
       set variante = case when p_cheie = 'final'
             then jsonb_set(variante, array[i::text, 'final_text'], coalesce(to_jsonb(t), 'null'::jsonb))
             else jsonb_set(variante, array[i::text, 'move_explanations'],
                    public.editor_pune_text(variante->i->'move_explanations', p_cheie, t)) end
     where id = p_linie and jsonb_array_length(coalesce(variante, '[]'::jsonb)) > i;
    if not found then raise exception 'Varianta % nu există în capitolul acesta', p_varianta; end if;
    return;
  end if;

  select array_length(regexp_split_to_array(btrim(moves_uci), '\s+'), 1) into n0
    from public.opening_lines where id = p_linie;
  if n0 is null then raise exception 'Capitolul nu există'; end if;
  select id into plan_id from public.middlegame_plans where opening_line_id = p_linie and coalesce(moves_uci, '') <> '';

  if p_cheie = 'final' then
    if plan_id is not null then
      update public.middlegame_plans set final_text = t where id = plan_id;
    else
      update public.opening_lines set final_text = t where id = p_linie;
    end if;
  elsif plan_id is null or p_cheie::int < n0 then
    update public.opening_lines set move_explanations = public.editor_pune_text(move_explanations, p_cheie, t) where id = p_linie;
  else
    update public.middlegame_plans
       set move_explanations = public.editor_pune_text(move_explanations, (p_cheie::int - n0)::text, t)
     where id = plan_id;
  end if;
end $$;

-- Mutările unei variante, întregi (de la prima). Textele şi marcajele de după
-- capătul nou se şterg, ca să nu rămână baloane fără mutare.
create or replace function public.editor_mutari(p_linie uuid, p_varianta int, p_mutari text)
returns void language plpgsql security definer set search_path = public as $$
declare
  m text := btrim(regexp_replace(coalesce(p_mutari, ''), '\s+', ' ', 'g'));
  lung int;
  deschidere text;
  n0 int;
  plan_id uuid;
  rest text;
  i int := p_varianta - 1;
begin
  if not public.este_editor() then raise exception 'Doar editorii pot modifica mutările cursurilor'; end if;
  if m !~ '^[a-h][1-8][a-h][1-8][qrbn]?( [a-h][1-8][a-h][1-8][qrbn]?)*$' then raise exception 'Mutări scrise greşit'; end if;
  lung := array_length(string_to_array(m, ' '), 1);

  if p_varianta > 0 then
    update public.opening_lines
       set variante = jsonb_set(jsonb_set(jsonb_set(variante,
             array[i::text, 'moves_uci'], to_jsonb(m)),
             array[i::text, 'move_explanations'], public.editor_taie_chei(variante->i->'move_explanations', lung)),
             array[i::text, 'move_marks'], public.editor_taie_chei(variante->i->'move_marks', lung))
     where id = p_linie and jsonb_array_length(coalesce(variante, '[]'::jsonb)) > i;
    if not found then raise exception 'Varianta % nu există în capitolul acesta', p_varianta; end if;
    return;
  end if;

  select btrim(moves_uci) into deschidere from public.opening_lines where id = p_linie;
  if deschidere is null then raise exception 'Capitolul nu există'; end if;
  n0 := array_length(string_to_array(deschidere, ' '), 1);
  select id into plan_id from public.middlegame_plans where opening_line_id = p_linie;

  if plan_id is null then
    update public.opening_lines
       set moves_uci = m,
           move_explanations = public.editor_taie_chei(move_explanations, lung),
           move_marks = public.editor_taie_chei(move_marks, lung)
     where id = p_linie;
    return;
  end if;

  -- Cu continuare: deschiderea rămâne aceeaşi, se schimbă doar ce vine după ea.
  if lung < n0 or array_to_string((string_to_array(m, ' '))[1:n0], ' ') <> deschidere then
    raise exception 'În linia principală se schimbă doar mutările de după deschidere (primele % rămân)', n0;
  end if;
  rest := nullif(array_to_string((string_to_array(m, ' '))[n0 + 1:lung], ' '), '');
  update public.middlegame_plans
     set moves_uci = rest,
         move_explanations = public.editor_taie_chei(move_explanations, lung - n0),
         move_marks = public.editor_taie_chei(move_marks, lung - n0)
   where id = plan_id;
end $$;

revoke all on function public.editor_text(uuid, int, text, text) from public, anon;
revoke all on function public.editor_mutari(uuid, int, text) from public, anon;
grant execute on function public.este_editor() to authenticated;
grant execute on function public.editor_text(uuid, int, text, text) to authenticated;
grant execute on function public.editor_mutari(uuid, int, text) to authenticated;

do $$
begin
  if not exists (select 1 from public.editori_cursuri e join public.profiles p on p.id = e.user_id where p.username = 'vladnrg') then
    raise exception '192: contul vladnrg nu s-a găsit';
  end if;
end $$;
