-- ============================================================
-- 169 · Giuoco Piano, varianta cu 9…Ch5: finalul din 168, corectat după ce
--       s-a văzut pe tablă
--
-- Linia se opreşte după Nxh7+, deci regele negrului e încă pe g8: Rh8 (singura
-- mutare) se spune în text şi primeşte săgeată roşie. Săgeata turei f1→e1 se
-- suprapunea cu cea a rocadei (e1→g1); planul ia tura de pe a1 (Tae1, +0,93
-- după O-O dxe5, faţă de +1,11 cu Tfe1), care se vede separat.
-- ============================================================

do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_i int;
  v_final text := 'Regele negrului are o singură mutare, Rh8, în colţul tablei, iar tu ai un pion în plus. Planul de acum: faci rocada, aduci tura de pe a1 pe e1, în centru, apoi împingi b4, care alungă calul de pe a5.';
begin
  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line
     and e.v ->> 'nume' = 'Dacă adversarul joacă 9…Ch5';
  if v_i is null then raise exception '169: varianta 9…Ch5 nu s-a găsit'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(variante,
           array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'final_arrows'], '[
             {"from": "g8", "to": "h8", "color": "red"},
             {"from": "e1", "to": "g1", "color": "green"},
             {"from": "a1", "to": "e1", "color": "green"},
             {"from": "b2", "to": "b4", "color": "green"}
           ]'::jsonb)
   where id = v_line;
  raise notice '169: finalul 9…Ch5 actualizat.';
end $$;
