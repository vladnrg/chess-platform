-- ============================================================
-- Giuoco Piano, varianta „10…De7+” (2026-12-15): începutul finalului,
-- reformulat de utilizator: tura noastră ar lega din nou dama de rege, iar pe
-- e6 ar fi apărată de dama de pe b3. Dama de pe b3 e evidenţiată (control:
-- piesa noastră, deci culoarea pentru piesele noastre).
-- Motorul (adâncime 22): după 13…fxe6, Txe6 e prima mutare, +5,46 (dama
-- neagră e legată, tura e apărată de Db3); de aceea O-O e răul cel mai mic.
-- ============================================================

do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_i int;
  v_final text := E'Cum fxe6 ne invită tura să îi legăm din nou dama de rege, aceasta fiind apărată de dama de pe b3, negrul optează pentru răul cel mai mic în această poziție (O-O) și își pune regele la adăpost, acceptând dezavantajul de o piesă minoră în minus.\n\nÎn acest caz, vom continua cu Nf5, redescoperind atacul turei asupra damei negrului, iar în viitorul apropiat prioritățile sunt să ne conectăm turele prin g3, Rg2, să jucăm în centru și să propunem cât mai multe schimburi de piese negrului, convertind jocul într-o victorie fără emoții.';
begin
  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line and e.v ->> 'nume' = 'Dacă adversarul joacă 10…De7+';
  if v_i is null then raise exception '181: varianta 10…De7+ nu s-a găsit'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(variante,
           array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'move_marks'],
           coalesce(variante -> v_i -> 'move_marks', '{}'::jsonb)
             || jsonb_build_object('final', jsonb_build_object('control', jsonb_build_array('b3'))))
   where id = v_line
     and variante -> v_i ->> 'final_text' like 'Cum fxe6 invită tura albului%';
  if not found then raise exception '181: finalul variantei 10…De7+ nu mai e cel vechi'; end if;

  raise notice '181: finalul variantei 10…De7+ reformulat, cu dama de pe b3 evidenţiată.';
end $$;
