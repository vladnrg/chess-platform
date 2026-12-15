-- Giuoco Piano, varianta „10…Ne6” (2026-12-15): finalul cu textul utilizatorului.
-- Motorul (adâncime 22), după Dc5 Db6: rocada întâi (+1,62), iar dacă negrul
-- schimbă damele pe c5, iei înapoi cu pionul (Dxc5 dxc5). Luatul pe b6 nu e
-- printre primele patru. Săgeţi: Db6 şi Dxc5 roşii, rocada şi dxc5 verzi.
do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_i int;
  v_final text := 'Am finalizat faza deschiderii cu un pion în plus și cu o activitate mai bună a pieselor decât negrul, care probabil ne va propune un schimb de dame prin Db6. Vom accepta schimbul și vom face rocada, fiind gata să ne bucurăm de un joc de mijloc avantajos.';
begin
  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line and e.v ->> 'nume' = 'Dacă adversarul joacă 10…Ne6';
  if v_i is null then raise exception '176: varianta 10…Ne6 nu s-a găsit'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(variante,
           array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'final_arrows'], '[
             {"from": "d8", "to": "b6", "color": "red"},
             {"from": "e1", "to": "g1", "color": "green"},
             {"from": "b6", "to": "c5", "color": "red"},
             {"from": "d4", "to": "c5", "color": "green"}
           ]'::jsonb)
   where id = v_line
     and variante -> v_i ->> 'final_text' like 'Ai un pion în plus, iar dama ta atacă doi cai deodată.%';
  if not found then raise exception '176: finalul variantei 10…Ne6 nu mai e cel din migrarea 171'; end if;

  raise notice '176: finalul variantei 10…Ne6 cu textul utilizatorului.';
end $$;
