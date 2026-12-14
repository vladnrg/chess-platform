-- ============================================================
-- 150 · Giuoco Piano, varianta „Dacă adversarul joacă 4…h6": textul de la b4
--
-- Cerut pe 2026-12-14: tot balonul de la poziţia de după 4…h6 (cele două
-- explicaţii, a lui h6 şi a lui b4) se înlocuieşte cu textul utilizatorului.
-- Balonul lipeşte explicaţia mutării adversarului (semi-mutarea 7) de a ta
-- (semi-mutarea 8); textul nou stă pe 7, iar cea de pe 8 se scoate, ca să nu
-- apară după el.
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_text text := 'Negrul joacă mutarea prudentă h6. Asta ne dă timp să ne extindem pe flancul damei prin b4, amenințând nebunul de pe c5.';
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul joacă 4…h6';

  if v_line is null then
    raise exception '150: varianta „Dacă adversarul joacă 4…h6" din Giuoco Piano nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(
           variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '8') || jsonb_build_object('7', v_text))
   where id = v_line;

  -- Dovada: textul nou e pe 7, iar pe 8 nu mai e nimic.
  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i -> 'move_explanations' ->> '7' = v_text
     and not (variante -> v_i -> 'move_explanations' ? '8');
  if not found then
    raise exception '150: textul nu s-a scris cum trebuia';
  end if;
  raise notice '150: varianta % din capitolul %, text înlocuit', v_i, v_line;
end $$;
