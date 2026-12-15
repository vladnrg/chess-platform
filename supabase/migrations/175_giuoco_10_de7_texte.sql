-- ============================================================
-- Giuoco Piano, varianta „10…De7+” (2026-12-15): textele utilizatorului pe
-- 19 (De7+ / Rf1), 21 (Cb6 / Te1) şi 23 (Ne6 / Nxe6), câte un singur balon;
-- d5 roz la Rf1, c4 şi e7 roz la Te1.
-- Finalul: planul utilizatorului, verificat cu motorul (adâncime 22):
--   după Nxe6, O-O e cea mai bună pentru negru (−4,43; fxe6 Txe6 −5,62);
--   după O-O, Nf5 e prima mutare a albului (+4,40), apoi g3 şi Rg2.
-- Săgeţi: O-O roşie, Nf5 / g3 / Rg2 verzi.
-- ============================================================

do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_i int;
  v_19 text := 'Adversarul joacă De7+, alegând să nu răspundă încă direct la amenințarea noastră de a captura calul de pe d5. Nu ne temem să pierdem dreptul la rocadă și mutăm regele pe f1. Prin această mutare amenințăm ceva destul de greu de oprit.';
  v_21 text := 'Calul se retrage pe b6, de unde ne monitorizează nebunul. Fiindcă acesta este apărat deja de două ori, putem să ne concentrăm pe un atac asupra damei negrului: Te1!';
  v_23 text := 'Adversarul nu are de ales și trebuie să blocheze atacul cu nebunul prin Ne6. Dama nu se putea feri, fiindcă era legată absolut de rege. Vom face schimb de nebuni.';
  v_final text := E'Cum fxe6 invită tura albului să îi lege din nou dama de rege, negrul optează pentru răul cel mai mic în această poziție (O-O) și își pune regele la adăpost, acceptând dezavantajul de o piesă minoră în minus.\n\nÎn acest caz, vom continua cu Nf5, redescoperind atacul turei asupra damei negrului, iar în viitorul apropiat prioritățile sunt să ne conectăm turele prin g3, Rg2, să jucăm în centru și să propunem cât mai multe schimburi de piese negrului, convertind jocul într-o victorie fără emoții.';
begin
  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line and e.v ->> 'nume' = 'Dacă adversarul joacă 10…De7+';
  if v_i is null then raise exception '175: varianta 10…De7+ nu s-a găsit'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '20' - '22' - '24')
             || jsonb_build_object('19', v_19, '21', v_21, '23', v_23)),
           array[v_i::text, 'move_marks'],
           coalesce(variante -> v_i -> 'move_marks', '{}'::jsonb) || '{
             "20": {"squares": ["d5"]},
             "22": {"squares": ["c4", "e7"]}
           }'::jsonb),
           array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'final_arrows'], '[
             {"from": "e8", "to": "g8", "color": "red"},
             {"from": "e6", "to": "f5", "color": "green"},
             {"from": "g2", "to": "g3", "color": "green"},
             {"from": "f1", "to": "g2", "color": "green"}
           ]'::jsonb)
   where id = v_line
     and variante -> v_i ->> 'final_text' like 'Pe coloana e, dama şi regele adversarului%';
  if not found then raise exception '175: finalul variantei 10…De7+ nu mai e cel vechi'; end if;

  raise notice '175: varianta 10…De7+ cu textele utilizatorului.';
end $$;
