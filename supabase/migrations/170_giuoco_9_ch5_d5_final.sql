-- ============================================================
-- 170 · Giuoco Piano, varianta „Dacă adversarul joacă 9…Ch5": textul
--       utilizatorului la d5 şi finalul lui, cu g6 în roşu
--
-- 18 (d5): „…invadând simultan teritoriul adversarului”.
-- Finalul: utilizatorul a scris „Tae1 şi O-O”, dar înainte de rocadă regele
-- stă pe e1 şi tura nu poate veni acolo, deci ordinea e O-O, apoi Tae1.
-- Motorul, după Nxh7+ Rh8 O-O g6: albul +2,70 (De4), iar sacrificiul Nxg6 dă
-- +1,19, deci g6 e într-adevăr riscant pentru negru.
-- Săgeţi: Rh8 şi g6 roşii (ale adversarului), O-O şi Tae1 verzi; b4 a ieşit
-- din text, deci şi de pe tablă.
-- ============================================================

do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_i int;
  v_18 text := 'Ataci calul de pe c6 cu pionul, invadând simultan teritoriul adversarului.';
  v_final text := 'După Rh8, care este o mutare forţată, O-O şi Tae1 sunt alte două mutări care ne solidifică poziţia. Negrul are opţiunea de a juca g6 pentru a întrerupe legătura dintre damă şi nebun, astfel ameninţând să captureze nebunul, dar aceasta este o strategie riscantă. De ce? Fiindcă nu ne supărăm să pierdem un nebun dacă întreaga integritate a regelui inamic este compromisă.';
begin
  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line
     and e.v ->> 'nume' = 'Dacă adversarul joacă 9…Ch5';
  if v_i is null then raise exception '170: varianta 9…Ch5 nu s-a găsit'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(jsonb_set(variante,
           array[v_i::text, 'move_explanations', '18'], to_jsonb(v_18)),
           array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'final_arrows'], '[
             {"from": "g8", "to": "h8", "color": "red"},
             {"from": "e1", "to": "g1", "color": "green"},
             {"from": "a1", "to": "e1", "color": "green"},
             {"from": "g7", "to": "g6", "color": "red"}
           ]'::jsonb)
   where id = v_line;
  raise notice '170: 9…Ch5 actualizată (d5 şi finalul).';
end $$;
