-- ============================================================
-- 159 · Giuoco Piano, varianta „Dacă adversarul face rocada la mutarea 8":
--       balonul de la 8…O-O / 9.e5, după modelul variantei cu rocada la 7
--
-- Cerut pe 2026-12-14: explicaţia se preia din varianta precedentă (migrarea
-- 158, textul utilizatorului), schimbând doar ce diferă: nebunii sunt deja
-- schimbaţi, deci rocada vine în locul lui d5, iar calul atacat e cel de pe f6.
-- Textul stă pe semi-mutarea adversarului (15); cea de pe 16 se scoate.
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_15 text := 'Adversarul face rocada de data aceasta, în loc să lovească în centru cu d5. Ca în varianta precedentă, vom ataca calul de pe f6 cu e5.';
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul face rocada la mutarea 8';

  if v_line is null then
    raise exception '159: varianta „Dacă adversarul face rocada la mutarea 8" din Giuoco Piano nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(
           variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '16') || jsonb_build_object('15', v_15))
   where id = v_line;

  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i -> 'move_explanations' ->> '15' = v_15
     and not (variante -> v_i -> 'move_explanations' ? '16');
  if not found then
    raise exception '159: textul nu s-a scris cum trebuia';
  end if;
  raise notice '159: varianta % din capitolul %, text înlocuit', v_i, v_line;
end $$;
