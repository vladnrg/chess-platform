-- Giuoco Piano, 6…Nb6: „Ch6 este singura mutare logică” → „cea mai logică mutare”
-- (în acelaşi studiu există şi 8…Cxf2 şi 8…d5). Cerut pe 2026-12-16.
begin;

update opening_lines
   set variante = replace(variante::text, 'Ch6 este singura mutare logică', 'Ch6 este cea mai logică mutare')::jsonb
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
   and variante::text like '%Ch6 este singura mutare logică%';

do $$
begin
  if exists (select 1 from opening_lines where variante::text like '%singura mutare logică%') then
    raise exception 'A rămas „singura mutare logică”';
  end if;
end $$;

commit;
