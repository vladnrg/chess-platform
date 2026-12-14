-- ============================================================
-- 160 · Giuoco Piano, varianta „Dacă adversarul face rocada la mutarea 8":
--       balonul de la 9…Ce8 / 10.O-O, textul utilizatorului
--
-- Cerut pe 2026-12-14. Textul stă pe semi-mutarea adversarului (17); cea de
-- pe 18 se scoate. Verificat cu Stockfish (adâncime 24) după 9.e5: Ce8 −0,76,
-- Te8 −0,96 pentru negru, deci Ce8 e într-adevăr puţin mai precisă.
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_17 text := 'Calul se retrage pe e8, o variantă ceva mai precisă decât Te8. Facem rocada şi pregătim Te1 la mutarea următoare.';
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul face rocada la mutarea 8';

  if v_line is null then
    raise exception '160: varianta „Dacă adversarul face rocada la mutarea 8" din Giuoco Piano nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(
           variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '18') || jsonb_build_object('17', v_17))
   where id = v_line;

  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i -> 'move_explanations' ->> '17' = v_17
     and not (variante -> v_i -> 'move_explanations' ? '18');
  if not found then
    raise exception '160: textul nu s-a scris cum trebuia';
  end if;
  raise notice '160: varianta % din capitolul %, text înlocuit', v_i, v_line;
end $$;
