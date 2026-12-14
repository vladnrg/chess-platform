-- ============================================================
-- 153 · Giuoco Piano, varianta „Dacă adversarul joacă 4…h6": textul de la Cxe5+
--
-- Cerut pe 2026-12-14, ca migrarea 150: balonul de după 7…Rxf7 (explicaţia lui
-- Rxf7 şi a lui Cxe5+) se înlocuieşte cu textul utilizatorului. Textul nou stă pe
-- semi-mutarea 13 (a adversarului), iar explicaţia de pe 14 se scoate.
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_text text := 'Regele capturează. Vom menține inițiativa prin Cxe5+.';
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul joacă 4…h6';

  if v_line is null then
    raise exception '153: varianta „Dacă adversarul joacă 4…h6" din Giuoco Piano nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(
           variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '14') || jsonb_build_object('13', v_text))
   where id = v_line;

  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i -> 'move_explanations' ->> '13' = v_text
     and not (variante -> v_i -> 'move_explanations' ? '14');
  if not found then
    raise exception '153: textul nu s-a scris cum trebuia';
  end if;
  raise notice '153: varianta % din capitolul %, text înlocuit', v_i, v_line;
end $$;
