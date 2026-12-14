-- ============================================================
-- 161 · Giuoco Piano, varianta „Dacă adversarul face rocada la mutarea 8":
--       explicaţia lui 12.dxe5, textul utilizatorului
--
-- Cerut pe 2026-12-14. Prima frază a balonului („Adversarul schimbă pionii.",
-- semi-mutarea 21) rămâne cum e; se înlocuieşte explicaţia ta (22).
-- Pionul de pe e5 ţine d6 şi f6, adică exact câmpurile calului de pe e8
-- (g7 e ocupat de pionul lui).
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_22 text := 'Iei înapoi. Pionul de pe e5 are rolul de a nu-i permite calului de pe e8 să reintre uşor în joc. În plus, ocupăm deja un spaţiu considerabil mai mare decât negrul.';
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul face rocada la mutarea 8';

  if v_line is null then
    raise exception '161: varianta „Dacă adversarul face rocada la mutarea 8" din Giuoco Piano nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(variante, array[v_i::text, 'move_explanations', '22'], to_jsonb(v_22))
   where id = v_line;

  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i -> 'move_explanations' ->> '22' = v_22
     and variante -> v_i -> 'move_explanations' ->> '21' = 'Adversarul schimbă pionii.';
  if not found then
    raise exception '161: textul nu s-a scris cum trebuia';
  end if;
  raise notice '161: varianta % din capitolul %, text înlocuit', v_i, v_line;
end $$;
