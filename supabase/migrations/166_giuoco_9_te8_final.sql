-- ============================================================
-- 166 · Giuoco Piano, varianta „Dacă adversarul joacă 9…Te8": restul
--       textelor utilizatorului şi câmpul h7 în roz la final
--
-- Cerut pe 2026-12-14.
--   · 10…Cg4 / 11.h3 (semi-mutarea 19; 20 se scoate).
--   · 11…Ch6 / 12.Te1 (21; 22 se scoate). „Singurul câmp sigur”: de pe g4,
--     calul mai are e3, f2, h2, f6 şi e5, toate pierd piesa; h6 rămâne.
--   · Finalul: Ce4 şi Nd3 (săgeţile verzi erau deja, migrarea 162), iar h7,
--     ţintit, în roz (regula 1 a culorilor) prin cheia nouă `final` din
--     `move_marks`, pe care aplicaţia o arată lângă textul de final.
--     Stockfish (adâncime 22): albul +1,3; h7 e apărat doar de rege, calul de
--     pe h6 nu-l acoperă.
-- Pozițiile acestea nu mai apar în nicio altă variantă (verificat pe toate
-- cursurile), deci textele nu se preiau în altă parte.
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_19 text := 'Calul nu va sta mult pe g4, fiindcă imediat îl alungăm cu h3. Ultimele câteva mutări ne-au îmbunătăţit vizibil poziţia, în timp ce negrul a fost nevoit să facă mutări forţate, iar poziţia lui s-a înrăutăţit mai degrabă.';
  v_21 text := 'Singurul câmp sigur este h6. E timpul să centralizăm tura prin Te1, o idee evidenţiată şi în variantele anterioare.';
  v_final text := 'Vom profita de aşezarea deficitară a calului de pe h6 şi vom porni spre atac cu Ce4 şi Nd3, ţintind pionul vulnerabil de pe h7.';
  v_sageti jsonb := '[{"from": "d2", "to": "e4"}, {"from": "c4", "to": "d3"}]'::jsonb;
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul joacă 9…Te8';
  if v_line is null then
    raise exception '166: varianta „Dacă adversarul joacă 9…Te8" nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '20' - '22') || jsonb_build_object('19', v_19, '21', v_21)),
           array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'final_arrows'], v_sageti),
           array[v_i::text, 'move_marks'],
           coalesce(variante -> v_i -> 'move_marks', '{}'::jsonb) || '{"final": {"squares": ["h7"]}}'::jsonb)
   where id = v_line;

  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i -> 'move_explanations' ->> '19' = v_19
     and variante -> v_i -> 'move_explanations' ->> '21' = v_21
     and not (variante -> v_i -> 'move_explanations' ?| array['20', '22'])
     and variante -> v_i ->> 'final_text' = v_final
     and variante -> v_i -> 'move_marks' -> 'final' -> 'squares' = '["h7"]'::jsonb;
  if not found then
    raise exception '166: textele nu s-au scris cum trebuia';
  end if;
  raise notice '166: varianta % din capitolul %, texte şi h7 scrise', v_i, v_line;
end $$;
