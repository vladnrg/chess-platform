-- ============================================================
-- 155 · Giuoco Piano, varianta „Dacă adversarul joacă 4…h6": textul de final
--
-- Cerut pe 2026-12-14: textul utilizatorului în locul celui vechi („Ai dat
-- nebunul pe doi pioni…”). Săgeţile Dh5+ şi d4 (migrarea 154) rămân.
-- Verificat cu Stockfish (adâncime 22): după 8.Cxe5+, albul are +2,5, iar
-- linia cea mai bună trece prin Dh5+ şi d4 — „avantajul este deja
-- considerabil” e adevărat.
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_text text := 'Am sacrificat o piesă pe doi pioni, iar liniile de atac către regele negrului sunt deschise. Urmează Dh5+ sau d4, cu un atac greu de strunit de către negru. Avantajul este deja considerabil pentru alb.';
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul joacă 4…h6';

  if v_line is null then
    raise exception '155: varianta „Dacă adversarul joacă 4…h6" din Giuoco Piano nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(variante, array[v_i::text, 'final_text'], to_jsonb(v_text))
   where id = v_line;

  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i ->> 'final_text' = v_text
     and jsonb_array_length(variante -> v_i -> 'final_arrows') = 2;
  if not found then
    raise exception '155: textul nu s-a scris, sau săgeţile s-au pierdut';
  end if;
  raise notice '155: varianta % din capitolul %, text de final înlocuit', v_i, v_line;
end $$;
