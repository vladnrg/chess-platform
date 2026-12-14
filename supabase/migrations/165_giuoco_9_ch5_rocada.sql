-- ============================================================
-- 165 · Giuoco Piano, varianta „Dacă adversarul joacă 9…Ch5": balonul de la
--       8…O-O / 9.e5 preia textul utilizatorului (migrarea 164)
--
-- Regula din 2026-12-14: aceeaşi poziţie, deja editată de utilizator, primeşte
-- automat acelaşi text. Varianta trece prin exact aceleaşi mutări până la
-- 9.e5 ca variantele cu rocada la mutarea 8 şi cu 9…Te8. Textul stă pe 15, iar
-- cel de pe 16 se scoate.
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_15 text := 'Adversarul optează pentru rocadă. O mutare mai precisă ar fi fost d5, care ne-ar fi pus centrul sub presiune. La fel ca în varianta cu 7…O-O, vom răspunde prin e5, o mutare care atacă calul de pe f6 şi câştigă spaţiu în acelaşi timp.';
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul joacă 9…Ch5';
  if v_line is null then
    raise exception '165: varianta „Dacă adversarul joacă 9…Ch5" nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(variante, array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '16') || jsonb_build_object('15', v_15))
   where id = v_line;

  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i -> 'move_explanations' ->> '15' = v_15
     and not (variante -> v_i -> 'move_explanations' ? '16');
  if not found then
    raise exception '165: textul nu s-a scris cum trebuia';
  end if;
  raise notice '165: varianta % din capitolul %, text preluat', v_i, v_line;
end $$;
