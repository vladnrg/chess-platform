-- Giuoco Piano (2026-12-15), cerute de utilizator:
-- • cheia 5 (Nc5): scoasă propoziţia „O mutare în oglindă cu mutarea noastră
--   precedentă.” din ambele linii principale (vs Nc5 şi cu 4…d6); variantele
--   o moştenesc din linia principală, deci dispare şi din ele;
-- • varianta „10…De7+”, cheia 19: ameninţarea numită (Te1), cu săgeată verde
--   a1→e1 lângă d5 roz.
do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_d6 uuid := '36abf5fd-28be-447d-a930-a18376a3111e';
  v_oglinda text := ' O mutare în oglindă cu mutarea noastră precedentă.';
  v_vechi19 text := 'Prin această mutare amenințăm ceva destul de greu de oprit.';
  v_nou19 text := 'Prin această mutare amenințăm ceva destul de greu de oprit: Te1.';
  v_i int;
  v_n int;
begin
  update public.opening_lines
     set move_explanations = jsonb_set(move_explanations, '{5}',
           to_jsonb(replace(move_explanations ->> '5', v_oglinda, '')))
   where id in (v_line, v_d6)
     and position(v_oglinda in move_explanations ->> '5') > 0;
  get diagnostics v_n = row_count;
  if v_n <> 2 then raise exception '177: propoziţia cu oglinda nu era în ambele linii (%)', v_n; end if;

  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line and e.v ->> 'nume' = 'Dacă adversarul joacă 10…De7+';
  if v_i is null then raise exception '177: varianta 10…De7+ nu s-a găsit'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(variante,
           array[v_i::text, 'move_explanations', '19'],
           to_jsonb(replace(variante -> v_i -> 'move_explanations' ->> '19', v_vechi19, v_nou19))),
           array[v_i::text, 'move_marks', '20'],
           '{"squares": ["d5"], "arrows": [{"from": "a1", "to": "e1", "color": "green"}]}'::jsonb)
   where id = v_line
     and position(v_vechi19 in variante -> v_i -> 'move_explanations' ->> '19') > 0;
  if not found then raise exception '177: textul de la De7+ nu mai e cel din migrarea 175'; end if;

  raise notice '177: oglinda scoasă din 2 linii; Te1 numit la De7+.';
end $$;
