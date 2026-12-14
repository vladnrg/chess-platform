-- ============================================================
-- 154 · Giuoco Piano, varianta „Dacă adversarul joacă 4…h6": săgeţile finalului
--
-- Cerut pe 2026-12-14: mutările de după, numite în textul de final („Urmează
-- Dh5+ sau d4”), se arată şi pe tablă. Sunt mutări viitoare ale tale, deci
-- verzi (codul de culori din 2026-11-23); aplicaţia desenează `final_arrows`
-- cu verde.
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_sageti jsonb := '[{"from":"d1","to":"h5"},{"from":"d2","to":"d4"}]';
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul joacă 4…h6';

  if v_line is null then
    raise exception '154: varianta „Dacă adversarul joacă 4…h6" din Giuoco Piano nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(variante, array[v_i::text, 'final_arrows'], v_sageti)
   where id = v_line;

  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i -> 'final_arrows' = v_sageti
     and variante -> v_i ->> 'final_text' like '%Dh5+ sau d4%';
  if not found then
    raise exception '154: săgeţile nu s-au scris, sau textul de final nu mai pomeneşte Dh5+ şi d4';
  end if;
  raise notice '154: varianta % din capitolul %, săgeţi d1-h5 şi d2-d4', v_i, v_line;
end $$;
