-- 199: Giuoco Piano, 12…c6 (v24), balonul 13…Rg8 / 14.Tfe1 (cheia 25). Aceeaşi poziţie apare în
-- 7…Cxe4 (v17), unde negrul a jucat în altă ordine (12…Rg8 13.Cc3 c6 14.Tfe1). Textul vechi
-- („Regele merge pe g8. Tura atacă încă o dată calul de pe e4.”) se înlocuieşte cu frazele
-- utilizatorului din 7…Cxe4: cea despre Rg8 (de la 12…Rg8, cu diacritice) şi cea despre Tfe1.
do $$
declare
  g constant uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v jsonb;
begin
  select variante->23 into v from public.opening_lines where id = g;
  if v->>'nume' <> 'Dacă adversarul joacă 12…c6' then raise exception '199: varianta 24 nu e 12…c6'; end if;
  if v->'move_explanations'->>'25' is distinct from E'Regele merge pe g8.\n\nTura atacă încă o dată calul de pe e4.' then
    raise exception '199: textul de la 13…Rg8 s-a schimbat între timp: %', v->'move_explanations'->>'25';
  end if;
  update public.opening_lines
     set variante = jsonb_set(variante, '{23,move_explanations,25}',
           to_jsonb(E'Regele adversarului se îndepărtează de pericol (Rg8).\n\nContinuăm cu Tfe1, atacând încă o dată calul de pe e4.'::text))
   where id = g;
end $$;
