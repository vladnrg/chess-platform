-- Giuoco Piano (vs Nc5): studiile capitolului ţin variantele după numărul lor de
-- ordine, iar migrările 201 şi 202 au scos două variante (12…c6, fosta 24, şi
-- 11…c6, fosta 9) fără să renumeroteze studiile. Editorul arăta „Varianta 25/26”,
-- iar în curs studiile 2 şi 3 începeau cu o variantă din studiul anterior.
-- Numerotarea veche → nouă: 0–8 rămân; 10–23 → 9–22; 25 → 23; 26 → 24.
do $$
begin
  update opening_lines
  set studii = $j$[
    {"titlu":"Linia principală","variante":[0,1,2,3,4,5,6,7,8]},
    {"titlu":"Negrul joacă 6…Nb6","variante":[9,10,11,12,13,14,15]},
    {"titlu":"Negrul joacă 7…Cxe4","variante":[16,17,18,19,20,21,22,23,24]}
  ]$j$::jsonb
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
    and studii = $j$[
      {"titlu":"Linia principală","variante":[0,1,2,3,4,5,6,7,8,9]},
      {"titlu":"Negrul joacă 6…Nb6","variante":[10,11,12,13,14,15,16]},
      {"titlu":"Negrul joacă 7…Cxe4","variante":[17,18,19,20,21,22,23,24,25,26]}
    ]$j$::jsonb
    and jsonb_array_length(variante) = 24
    and variante->8->>'nume' = 'Dacă adversarul joacă 6…Nb6'
    and variante->15->>'nume' = 'Dacă adversarul joacă 7…Cxe4'
    and variante->23->>'nume' = 'Dacă adversarul joacă 13…Cxc3';
  if not found then raise exception 'Studiile sau variantele s-au schimbat între timp'; end if;
end $$;
