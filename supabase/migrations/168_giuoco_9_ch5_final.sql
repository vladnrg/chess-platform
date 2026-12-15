-- ============================================================
-- 168 · Giuoco Piano, varianta „Dacă adversarul joacă 9…Ch5": textele
--       utilizatorului la Cf4 / Dc2 şi d6 / Nxh7+, plus finalul cu planul albului
--
-- 21 (Cf4) + 22 (Dc2): un singur balon pe 21; h7 roz, săgeată roşie Cxd3
-- (captura pe care o lasă negrul) şi verde Nxh7+ (ameninţarea).
-- 23 (d6) + 24 (Nxh7+): un singur balon pe 23. Motorul: d6 e prima (−1,24
-- pentru negru), iar după Nxh7+ regele are doar h8 (dama de pe c2 apără h7).
-- Finalul, după Nxh7+ Rh8: O-O +1,12, apoi Tfe1 şi b4 (în liniile motorului);
-- De4 dă doar +0,26 din cauza lui Cxg2+.
-- ============================================================

do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_i int;
  v_21 text := 'Negrul înţelege ameninţarea iminentă a nebunului şi decide să îl atace mai departe şi cu celălalt cal. Noi suntem pregătiţi să renunţăm la el şi jucăm Dc2, pentru a recaptura cu dama. În cazul în care negrul nu îşi duce la final planul capturii, ameninţăm să jucăm Nxh7+.';
  v_23 text := 'Adversarul alege să piardă pionul de pe h7 cu şah, ca în schimb să ne strice supremaţia din centru cu d6, cea mai bună mutare conform Stockfish. Vom captura aşadar pionul de pe h7, forţând regele să se mute în colţul tablei.';
  v_final text := 'Ai un pion în plus, iar regele negrului stă în colţul tablei. Planul de acum: faci rocada, aduci tura de pe f1 pe e1, în centru, apoi împingi b4, care alungă calul de pe a5.';
  v_n int;
begin
  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line
     and e.v ->> 'nume' = 'Dacă adversarul joacă 9…Ch5';
  if v_i is null then raise exception '168: varianta 9…Ch5 nu s-a găsit'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '22' - '24')
             || jsonb_build_object('21', v_21, '23', v_23)),
           array[v_i::text, 'move_marks'],
           coalesce(variante -> v_i -> 'move_marks', '{}'::jsonb) || '{
             "22": {"squares": ["h7"], "arrows": [
               {"from": "f4", "to": "d3", "color": "red"},
               {"from": "d3", "to": "h7", "color": "green"}]}
           }'::jsonb),
           array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'final_arrows'], '[
             {"from": "e1", "to": "g1", "color": "green"},
             {"from": "f1", "to": "e1", "color": "green"},
             {"from": "b2", "to": "b4", "color": "green"}
           ]'::jsonb)
   where id = v_line;

  select count(*) into v_n
    from public.opening_lines l, jsonb_array_elements(l.variante) v
   where l.id = v_line
     and v ->> 'nume' = 'Dacă adversarul joacă 9…Ch5'
     and v -> 'move_explanations' ->> '21' = v_21
     and v -> 'move_explanations' ->> '23' = v_23
     and not (v -> 'move_explanations' ? '22')
     and not (v -> 'move_explanations' ? '24')
     and v ->> 'final_text' = v_final
     and jsonb_array_length(v -> 'final_arrows') = 3
     and v -> 'move_marks' -> '22' -> 'squares' ? 'h7';
  if v_n <> 1 then raise exception '168: verificarea a picat (%)', v_n; end if;
  raise notice '168: 9…Ch5 actualizată (21, 23, final cu 3 săgeţi).';
end $$;
