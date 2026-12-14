-- ============================================================
-- 163 · Conţinutul cursurilor deblocat pentru contul care le verifică
--
-- Cerut pe 2026-12-14: utilizatorul (vladnrg) trece prin toate cursurile ca să
-- verifice textele, sărind de la un studiu la altul fără exersări. Pentru
-- conturile din tabel nu mai există lacăte: nici ordinea paşilor din hartă,
-- nici studiile care aşteaptă după cel dinainte, nici cursurile Pro.
--
-- Tabel separat, nu o coloană în `profiles`: profilul îl poate modifica omul
-- însuşi, deci şi-ar putea da singur deblocarea. Aici nu există nicio regulă de
-- scriere: rândurile se pun doar prin migrări. Fiecare îşi citeşte doar rândul lui.
-- ============================================================

create table if not exists public.continut_deblocat (
  user_id uuid primary key references public.profiles(id) on delete cascade,
  motiv text not null,
  creat_la timestamptz not null default now()
);

alter table public.continut_deblocat enable row level security;

drop policy if exists "fiecare isi vede deblocarea" on public.continut_deblocat;
create policy "fiecare isi vede deblocarea" on public.continut_deblocat
  for select to authenticated using (auth.uid() = user_id);

grant select on public.continut_deblocat to authenticated;

insert into public.continut_deblocat (user_id, motiv)
select id, 'Verificarea textelor din toate cursurile (2026-12-14)'
  from public.profiles where username = 'vladnrg'
on conflict (user_id) do nothing;

do $$
begin
  if not exists (select 1 from public.continut_deblocat d join public.profiles p on p.id = d.user_id where p.username = 'vladnrg') then
    raise exception '163: contul vladnrg nu s-a găsit';
  end if;
  raise notice '163: conţinut deblocat pentru vladnrg';
end $$;
