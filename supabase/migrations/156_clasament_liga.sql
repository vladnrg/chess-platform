-- ============================================================
-- 156 · Clasamentul întreg al ligii mele, ca la Chessly
--
-- Cerut pe 2026-12-14: clasamentul ligii cu „Zona de promovare”, „Zona de
-- menţinere în ligă” şi „Zona de retrogradare”, în pagina Clasament şi în
-- fereastra de după exersări. Zonele vin din `my_league_standing` (migrarea
-- 038), care numără TOŢI membrii ligii, şi pe cei fără XP săptămâna asta. Lista
-- veche (`user_weekly_xp`) îi arăta doar pe cei cu XP, deci zonele n-ar fi căzut
-- pe rândurile potrivite. Aici: aceiaşi membri, aceeaşi ordine (XP descrescător,
-- apoi id), deci locul de aici e exact locul din `my_league_standing`.
-- Doar coloane publice ale profilului (vezi migrarea 117).
-- ============================================================

create or replace function public.clasament_liga(p_week_start date)
returns table (
  rank integer,
  user_id uuid,
  username text,
  xp integer,
  title text,
  city text,
  streak_days integer
)
language sql security definer stable
set search_path = public
as $$
  with liga as (
    select current_league from public.profiles where id = auth.uid()
  )
  select
    (row_number() over (order by coalesce(w.xp_earned, 0) desc, p.id))::integer as rank,
    p.id as user_id,
    p.username,
    coalesce(w.xp_earned, 0)::integer as xp,
    p.title,
    p.city,
    coalesce(p.streak_days, 0)::integer as streak_days
  from public.profiles p
  left join public.user_weekly_xp w
    on w.user_id = p.id and w.week_start = p_week_start
  where auth.uid() is not null
    and p.current_league = (select current_league from liga)
  order by rank
  limit 500;
$$;

revoke all on function public.clasament_liga(date) from public, anon;
grant execute on function public.clasament_liga(date) to authenticated;
