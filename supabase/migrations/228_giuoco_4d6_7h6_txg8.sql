-- Giuoco Piano cu 4…d6, „Dacă adversarul joacă 7…h6” din studiul liniei principale (finalul după
-- 10.Nxf7+): „Txg8 este o mutare forţată” → „cea mai bună continuare pentru negru” (cerut pe
-- 2026-12-22). Stockfish (adâncime 16) după 10…Rf8 11.Nxg8: Txg8 +1,77, De8 +1,93, deci Txg8 e cea
-- mai bună, dar nu singura.
do $m$
declare
  l uuid := (select l.id from public.opening_lines l join public.courses c on c.id = l.course_id
              where c.slug = 'italian-game' and l.variation_code = 'A2');
  i int;
  n int;
begin
  select (x.o - 1)::int into i from public.opening_lines, jsonb_array_elements(variante) with ordinality x(v, o)
   where id = l and x.v->>'nume' = 'Dacă adversarul joacă 7…h6' and x.v->>'final_text' like '%Txg8 este o mutare forţată.%';
  if i is null then raise exception 'varianta nu s-a găsit'; end if;
  update public.opening_lines
     set variante = jsonb_set(variante, array[i::text, 'final_text'],
           to_jsonb(replace(variante->i->>'final_text', 'Txg8 este o mutare forţată.', 'Txg8 este cea mai bună continuare pentru negru.')))
   where id = l;
  get diagnostics n = row_count;
  if n <> 1 then raise exception '% rânduri', n; end if;
end
$m$;
