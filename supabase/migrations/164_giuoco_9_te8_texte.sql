-- ============================================================
-- 164 · Giuoco Piano, varianta „Dacă adversarul joacă 9…Te8": textele
--       utilizatorului, plus aceeaşi poziţie din varianta cu rocada la mutarea 8
--
-- Cerut pe 2026-12-14.
--   · 8…O-O / 9.e5 (semi-mutarea 15; 16 se scoate): textul nou. Stockfish
--     (adâncime 24) după 8.Cbxd2: 8…d5 0,00, 8…O-O +0,47 pentru alb, deci d5
--     e într-adevăr mai precisă.
--   · 9…Te8 / 10.O-O (17; 18 se scoate): textul utilizatorului din varianta cu
--     rocada la mutarea 7 (migrarea 158), aceeaşi idee: tura leagă pionul de pe
--     e5 de rege, iar rocada reînnoieşte ameninţarea exf6.
-- Varianta cu rocada la mutarea 8 trece prin exact aceeaşi poziţie la 8…O-O
-- (aceleaşi mutări până acolo), deci primeşte acelaşi text la 15: regula din
-- 2026-12-14, aceeaşi poziţie, acelaşi text.
-- ============================================================

do $$
declare
  v_line uuid;
  v_te8 int;
  v_r8 int;
  v_15 text := 'Adversarul optează pentru rocadă. O mutare mai precisă ar fi fost d5, care ne-ar fi pus centrul sub presiune. La fel ca în varianta cu 7…O-O, vom răspunde prin e5, o mutare care atacă calul de pe f6 şi câştigă spaţiu în acelaşi timp.';
  v_17 text := 'În loc să retragă calul, negrul ne leagă pionul de rege cu tura. Vom face rocada, pentru a reiniţia ameninţarea de captură a calului.';
begin
  select l.id into v_line
    from public.opening_lines l join public.courses c on c.id = l.course_id
   where c.slug = 'italian-game' and l.variation_code = 'A';
  select (e.ord - 1)::int into v_te8
    from public.opening_lines l cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line and e.v ->> 'nume' = 'Dacă adversarul joacă 9…Te8';
  select (e.ord - 1)::int into v_r8
    from public.opening_lines l cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line and e.v ->> 'nume' = 'Dacă adversarul face rocada la mutarea 8';
  if v_te8 is null or v_r8 is null then
    raise exception '164: variantele nu s-au găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(
           jsonb_set(variante, array[v_te8::text, 'move_explanations'],
             ((variante -> v_te8 -> 'move_explanations') - '16' - '18') || jsonb_build_object('15', v_15, '17', v_17)),
           array[v_r8::text, 'move_explanations', '15'], to_jsonb(v_15))
   where id = v_line;

  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_te8 -> 'move_explanations' ->> '15' = v_15
     and variante -> v_te8 -> 'move_explanations' ->> '17' = v_17
     and not (variante -> v_te8 -> 'move_explanations' ?| array['16', '18'])
     and variante -> v_r8 -> 'move_explanations' ->> '15' = v_15;
  if not found then
    raise exception '164: textele nu s-au scris cum trebuia';
  end if;
  raise notice '164: variantele % şi %, texte înlocuite', v_te8, v_r8;
end $$;
