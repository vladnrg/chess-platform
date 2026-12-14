-- ============================================================
-- 151 · Giuoco Piano, varianta „Dacă adversarul joacă 4…h6": textul de la b5
--
-- Cerut pe 2026-12-14, ca migrarea 150: balonul de după 5…Nb6 (explicaţia lui
-- Nb6 şi a lui b5) se înlocuieşte cu textul utilizatorului. Textul nou stă pe
-- semi-mutarea 9 (a adversarului), iar explicaţia de pe 10 se scoate.
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_text text := 'Nb6 este cel mai logic răspuns. Vom continua cu b5, atacând calul care este singurul apărător al pionului central de pe e5.';
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul joacă 4…h6';

  if v_line is null then
    raise exception '151: varianta „Dacă adversarul joacă 4…h6" din Giuoco Piano nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(
           variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '10') || jsonb_build_object('9', v_text))
   where id = v_line;

  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i -> 'move_explanations' ->> '9' = v_text
     and not (variante -> v_i -> 'move_explanations' ? '10');
  if not found then
    raise exception '151: textul nu s-a scris cum trebuia';
  end if;
  raise notice '151: varianta % din capitolul %, text înlocuit', v_i, v_line;
end $$;
