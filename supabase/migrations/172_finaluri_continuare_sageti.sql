-- ============================================================
-- 172 · Finalurile fără săgeţi, în toate cursurile (64): continuarea logică
--       desenată pe tablă (cerut pe 2026-12-15)
--
-- Unde textul descria deja planul („Urmează rocada şi f4”, „Dacă adversarul
-- ia pe e4, iei înapoi cu pionul”), săgeţile urmează textul: verzi ale tale,
-- roşii ale adversarului. Mutările tale au fost trecute prin motor; patru
-- texte spuneau ceva ce pierdea şi au fost rescrise:
--   • Giuoco 4…d6 / 7…h6: Dxb4 pierdea (mat pe g2) → Nxg8 şi gxf3;
--   • Giuoco Nc5 / 12…a5: Cg5+ pierdea → doar Ce5+;
--   • Italiana / 5…Ch6: rocada imediată pierdea dama → Dd5 întâi;
--   • Viena g3 / 3…Cf6: g4 după retragere pierdea → Nxe2 Cxe2, c3 şi d4.
-- Unde textul nu numea mutări, se adaugă „Dacă adversarul joacă X, răspunzi
-- cu Y.”, cu prima linie a motorului (adâncime 18).
-- Fiecare actualizare cere textul vechi, ca să nu calce peste o editare.
-- ============================================================

do $$
declare
  n int := 0;
  k int;
begin
-- 0 · english-opening · Setup Hedgehog (b6, Nb7) / Dacă adversarul joacă 3…g6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('Dacă adversarul schimbă pe d4, iei cu calul şi piesele tale ocupă centrul. Nebunul de pe g2 ţinteşte pe diagonala lungă calul de pe c6.'::text)), '{0,final_arrows}', '[{"from":"c5","to":"d4","color":"red"},{"from":"f3","to":"d4","color":"green"}]'::jsonb)
  where id = '160cbeb7-5e1d-4618-8c5c-1bf98460a7dd' and variante->0->>'nume' = 'Dacă adversarul joacă 3…g6' and variante->0->>'final_text' = 'Dacă adversarul schimbă pe d4, iei cu calul şi piesele tale ocupă centrul. Nebunul de pe g2 ţinteşte pe diagonala lungă calul de pe c6.'; get diagnostics k = row_count; n := n + k;

-- 1 · kings-indian-attack · vs Caro-Kann (d5, c6) / Dacă adversarul joacă 4…e6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Centrul se deschide. Dacă adversarul ia pe e4, iei înapoi cu pionul, iar nebunul de pe h5 rămâne departe de joc.'::text)), '{2,final_arrows}', '[{"from":"d5","to":"e4","color":"red"},{"from":"d3","to":"e4","color":"green"}]'::jsonb)
  where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0' and variante->2->>'nume' = 'Dacă adversarul joacă 4…e6' and variante->2->>'final_text' = 'Centrul se deschide. Dacă adversarul ia pe e4, iei înapoi cu pionul, iar nebunul de pe h5 rămâne departe de joc.'; get diagnostics k = row_count; n := n + k;

-- 2 · vienna-game · Viena Clasică: Cc3, Nc4 / Dacă adversarul joacă 3…Nc5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('Dama ta e în tabăra adversarului, iar calul de pe d5 ameninţă c7. Adversarul e obligat să se apere, iar dama lui de pe f2 rămâne singură.'::text)), '{0,final_arrows}', '[{"from":"d5","to":"c7","color":"green"}]'::jsonb)
  where id = '7097c1e5-0444-4545-94b7-8771dc21ab8b' and variante->0->>'nume' = 'Dacă adversarul joacă 3…Nc5' and variante->0->>'final_text' = 'Dama ta e în tabăra adversarului, iar calul de pe d5 ameninţă c7. Adversarul e obligat să se apere, iar dama lui de pe f2 rămâne singură.'; get diagnostics k = row_count; n := n + k;

-- 3 · vienna-game · Viena Clasică: Cc3, Nc4 / Dacă adversarul joacă 4…Nc5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Pionii adversarului de pe e6 şi e5 sunt dublaţi, iar nebunul lui de pe c5 va dispărea. Urmează rocada şi f4, ca să loveşti în centru. Dacă adversarul joacă Nb6, răspunzi cu Cg3.'::text)), '{1,final_arrows}', '[{"from":"a4","to":"c5","color":"green"},{"from":"e1","to":"g1","color":"green"},{"from":"f2","to":"f4","color":"green"}]'::jsonb)
  where id = '7097c1e5-0444-4545-94b7-8771dc21ab8b' and variante->1->>'nume' = 'Dacă adversarul joacă 4…Nc5' and variante->1->>'final_text' = 'Pionii adversarului de pe e6 şi e5 sunt dublaţi, iar nebunul lui de pe c5 va dispărea. Urmează rocada şi f4, ca să loveşti în centru.'; get diagnostics k = row_count; n := n + k;

-- 4 · vienna-game · Viena Clasică: Cc3, Nc4 / Dacă adversarul joacă 4…h6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Nebunul de pe g4 trebuie să se hotărască: dacă ia calul, rămâi cu doi nebuni; dacă se retrage, urmează g4 şi atacul pe flancul regelui.'::text)), '{2,final_arrows}', '[{"from":"g4","to":"f3","color":"red"},{"from":"g4","to":"h5","color":"red"},{"from":"g2","to":"g4","color":"green"}]'::jsonb)
  where id = '7097c1e5-0444-4545-94b7-8771dc21ab8b' and variante->2->>'nume' = 'Dacă adversarul joacă 4…h6' and variante->2->>'final_text' = 'Nebunul de pe g4 trebuie să se hotărască: dacă ia calul, rămâi cu doi nebuni; dacă se retrage, urmează g4 şi atacul pe flancul regelui.'; get diagnostics k = row_count; n := n + k;

-- 5 · scandinavian-defense · Gambitul islandez: 3.c4 e6 / Dacă adversarul joacă 5.Cf3
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('Ai recuperat pionul dat la început, iar piesele tale ies uşor. Urmează rocada mare şi turele pe coloana d.'::text)), '{0,final_arrows}', '[{"from":"e8","to":"c8","color":"green"}]'::jsonb)
  where id = '54d6fcce-ab12-44b2-a8f4-3c88d5a8b461' and variante->0->>'nume' = 'Dacă adversarul joacă 5.Cf3' and variante->0->>'final_text' = 'Ai recuperat pionul dat la început, iar piesele tale ies uşor. Urmează rocada mare şi turele pe coloana d.'; get diagnostics k = row_count; n := n + k;

-- 6 · scandinavian-defense · Gambitul islandez: 3.c4 e6 / Dacă adversarul joacă 5.b3
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Regele adversarului e prins în centru, pe aceeaşi coloană cu dama ta. Ai un atac puternic: caută şahurile şi capturile care îi deschid regele. Dacă adversarul joacă Dd3, răspunzi cu Cg3+.'::text)), '{1,final_arrows}', '[{"from":"d1","to":"d3","color":"red"},{"from":"e4","to":"g3","color":"green"}]'::jsonb)
  where id = '54d6fcce-ab12-44b2-a8f4-3c88d5a8b461' and variante->1->>'nume' = 'Dacă adversarul joacă 5.b3' and variante->1->>'final_text' = 'Regele adversarului e prins în centru, pe aceeaşi coloană cu dama ta. Ai un atac puternic: caută şahurile şi capturile care îi deschid regele.'; get diagnostics k = row_count; n := n + k;

-- 7 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…Nxc3+
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Ai doi nebuni şi un centru mare. Dacă nebunul de pe g4 ia calul, iei înapoi cu dama, care ţinteşte şi pionul de pe f7.'::text)), '{1,final_arrows}', '[{"from":"g4","to":"f3","color":"red"},{"from":"d1","to":"f3","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->1->>'nume' = 'Dacă adversarul joacă 7…Nxc3+' and variante->1->>'final_text' = 'Ai doi nebuni şi un centru mare. Dacă nebunul de pe g4 ia calul, iei înapoi cu dama, care ţinteşte şi pionul de pe f7.'; get diagnostics k = row_count; n := n + k;

-- 8 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…h6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Regele adversarului trebuie să se mute. După Rf8, iei calul cu Nxg8, iar după Txg8 iei nebunul de pe f3 cu gxf3. Câştigi material.'::text)), '{2,final_arrows}', '[{"from":"e8","to":"f8","color":"red"},{"from":"f7","to":"g8","color":"green"},{"from":"h8","to":"g8","color":"red"},{"from":"g2","to":"f3","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->2->>'nume' = 'Dacă adversarul joacă 7…h6' and variante->2->>'final_text' = 'Regele adversarului trebuie să se mute, iar apoi dama ta ia nebunul de pe b4. Câştigi material.'; get diagnostics k = row_count; n := n + k;

-- 9 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 6…Nb6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{3,final_text}', to_jsonb('Nebunul de pe h5 e alungat, iar tu ai un centru mare, cu pionii pe d4 şi e4. Pionii de pe g4 şi h3 îţi slăbesc puţin regele, dar îţi dau spaţiu pe flancul regelui. Dacă adversarul joacă Ng6, răspunzi cu Ng5.'::text)), '{3,final_arrows}', '[{"from":"h5","to":"g6","color":"red"},{"from":"e3","to":"g5","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->3->>'nume' = 'Dacă adversarul joacă 6…Nb6' and variante->3->>'final_text' = 'Nebunul de pe h5 e alungat, iar tu ai un centru mare, cu pionii pe d4 şi e4. Pionii de pe g4 şi h3 îţi slăbesc puţin regele, dar îţi dau spaţiu pe flancul regelui.'; get diagnostics k = row_count; n := n + k;

-- 10 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…h6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{4,final_text}', to_jsonb('Calul de pe f6 trebuie să plece, iar pionii tăi din centru împing piesele adversarului înapoi. Ai mult spaţiu. Dacă adversarul joacă Ce4, răspunzi cu e6.'::text)), '{4,final_arrows}', '[{"from":"f6","to":"e4","color":"red"},{"from":"e5","to":"e6","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->4->>'nume' = 'Dacă adversarul joacă 7…h6' and variante->4->>'final_text' = 'Calul de pe f6 trebuie să plece, iar pionii tăi din centru împing piesele adversarului înapoi. Ai mult spaţiu; du-ţi regele la adăpost înainte să deschizi jocul.'; get diagnostics k = row_count; n := n + k;

-- 11 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…Cf6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{5,final_text}', to_jsonb('Nebunul adversarului de pe d4 a rămas fără pionul care îl sprijinea. Ai avantajul: schimbă pe d4 şi caută pionii slabi rămaşi în tabăra lui.'::text)), '{5,final_arrows}', '[{"from":"b7","to":"c6","color":"red"},{"from":"e3","to":"d4","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->5->>'nume' = 'Dacă adversarul joacă 7…Cf6' and variante->5->>'final_text' = 'Nebunul adversarului de pe d4 a rămas fără pionul care îl sprijinea. Ai avantajul: schimbă pe d4 şi caută pionii slabi rămaşi în tabăra lui.'; get diagnostics k = row_count; n := n + k;

-- 12 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…Cge7
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{6,final_text}', to_jsonb('Calul de pe f7 atacă dama, iar nebunul de pe c4 îl sprijină şi ţinteşte regele de pe g8. Câştigi material. Dacă adversarul joacă Txf7, răspunzi cu Nxf7+.'::text)), '{6,final_arrows}', '[{"from":"f8","to":"f7","color":"red"},{"from":"c4","to":"f7","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->6->>'nume' = 'Dacă adversarul joacă 7…Cge7' and variante->6->>'final_text' = 'Calul de pe f7 atacă dama, iar nebunul de pe c4 îl sprijină şi ţinteşte regele de pe g8. Câştigi material.'; get diagnostics k = row_count; n := n + k;

-- 13 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 8…Df6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{7,final_text}', to_jsonb('Ai o piesă în plus pentru un pion. Ai grijă la pionul de pe f2, pe care îl ţinteşte dama adversarului, şi termină scoaterea pieselor. Dacă adversarul joacă Ce7, răspunzi cu Tfe1.'::text)), '{7,final_arrows}', '[{"from":"g8","to":"e7","color":"red"},{"from":"f1","to":"e1","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->7->>'nume' = 'Dacă adversarul joacă 8…Df6' and variante->7->>'final_text' = 'Ai o piesă în plus pentru un pion. Ai grijă la pionul de pe f2, pe care îl ţinteşte dama adversarului, şi termină scoaterea pieselor.'; get diagnostics k = row_count; n := n + k;

-- 14 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 9…Nxf3
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{11,final_text}', to_jsonb('Ai doi nebuni şi un centru mare, iar tura de pe g1 ţinteşte regele adversarului pe coloana deschisă. Adu şi dama spre flancul regelui. Dacă adversarul joacă Cf6, răspunzi cu f4.'::text)), '{11,final_arrows}', '[{"from":"h5","to":"f6","color":"red"},{"from":"f3","to":"f4","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->11->>'nume' = 'Dacă adversarul joacă 9…Nxf3' and variante->11->>'final_text' = 'Ai doi nebuni şi un centru mare, iar tura de pe g1 ţinteşte regele adversarului pe coloana deschisă. Adu şi dama spre flancul regelui.'; get diagnostics k = row_count; n := n + k;

-- 15 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 5…Nb6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{13,final_text}', to_jsonb('Ai un pion în plus, iar regele adversarului nu mai poate face rocada. Fără dame pe tablă, pionul în plus contează mult: scoate restul pieselor şi du regele spre centru. Dacă adversarul joacă Cf6, răspunzi cu Cbd2.'::text)), '{13,final_arrows}', '[{"from":"g8","to":"f6","color":"red"},{"from":"b1","to":"d2","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->13->>'nume' = 'Dacă adversarul joacă 5…Nb6' and variante->13->>'final_text' = 'Ai un pion în plus, iar regele adversarului nu mai poate face rocada. Fără dame pe tablă, pionul în plus contează mult: scoate restul pieselor şi du regele spre centru.'; get diagnostics k = row_count; n := n + k;

-- 16 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 6…Cxe5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{14,final_text}', to_jsonb('Ai un pion în plus, damele dispar, iar regele adversarului a rămas în centru. Retrage-ţi nebunul de pe f7 şi scoate restul pieselor. Dacă adversarul joacă Rxd8, răspunzi cu Cd2.'::text)), '{14,final_arrows}', '[{"from":"e7","to":"d8","color":"red"},{"from":"b1","to":"d2","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->14->>'nume' = 'Dacă adversarul joacă 6…Cxe5' and variante->14->>'final_text' = 'Ai un pion în plus, damele dispar, iar regele adversarului a rămas în centru. Retrage-ţi nebunul de pe f7 şi scoate restul pieselor.'; get diagnostics k = row_count; n := n + k;

-- 17 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 6…Ng4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{15,final_text}', to_jsonb('Pionul de pe d6 al adversarului e singur şi slab. Schimbă caii când poţi, apoi ţinteşte pionul cu turele. Dacă adversarul joacă Nxf3, răspunzi cu Nxf3.'::text)), '{15,final_arrows}', '[{"from":"g4","to":"f3","color":"red"},{"from":"e2","to":"f3","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->15->>'nume' = 'Dacă adversarul joacă 6…Ng4' and variante->15->>'final_text' = 'Pionul de pe d6 al adversarului e singur şi slab. Schimbă caii când poţi, apoi ţinteşte pionul cu turele.'; get diagnostics k = row_count; n := n + k;

-- 18 · italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…Cxd8
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{16,final_text}', to_jsonb('Ai un pion în plus, iar damele au dispărut de pe tablă. Scoate calul de pe b1 şi nebunul de pe c1, apoi du regele spre centru. Dacă adversarul joacă Cd7, răspunzi cu Cc4.'::text)), '{16,final_arrows}', '[{"from":"f6","to":"d7","color":"red"},{"from":"e5","to":"c4","color":"green"}]'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->16->>'nume' = 'Dacă adversarul joacă 7…Cxd8' and variante->16->>'final_text' = 'Ai un pion în plus, iar damele au dispărut de pe tablă. Scoate calul de pe b1 şi nebunul de pe c1, apoi du regele spre centru.'; get diagnostics k = row_count; n := n + k;

-- 19 · catalan-opening · Catalană Închisă: Ne7, rocadă / Dacă adversarul joacă 6…c6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('Toate piesele tale sunt în joc, iar nebunii de pe b2 şi g2 controlează diagonalele lungi. Urmează dama pe c2 şi e4, ca să loveşti în centru.'::text)), '{0,final_arrows}', '[{"from":"d1","to":"c2","color":"green"},{"from":"e2","to":"e4","color":"green"}]'::jsonb)
  where id = '037d8d29-b31a-4d10-8a20-269255ae6f02' and variante->0->>'nume' = 'Dacă adversarul joacă 6…c6' and variante->0->>'final_text' = 'Toate piesele tale sunt în joc, iar nebunii de pe b2 şi g2 controlează diagonalele lungi. Urmează dama pe c2 şi e4, ca să loveşti în centru.'; get diagnostics k = row_count; n := n + k;

-- 20 · catalan-opening · Catalană Închisă: Ne7, rocadă / Dacă adversarul joacă 6…dxc4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Tura de pe a8 e atacată de nebunul de pe g2. Dacă adversarul o apără, îi rămâne pionul slab de pe c4, pe care îl iei cu dama. Dacă adversarul joacă h6, răspunzi cu Cxf7.'::text)), '{1,final_arrows}', '[{"from":"h7","to":"h6","color":"red"},{"from":"g5","to":"f7","color":"green"}]'::jsonb)
  where id = '037d8d29-b31a-4d10-8a20-269255ae6f02' and variante->1->>'nume' = 'Dacă adversarul joacă 6…dxc4' and variante->1->>'final_text' = 'Tura de pe a8 e atacată de nebunul de pe g2. Dacă adversarul o apără, îi rămâne pionul slab de pe c4, pe care îl iei cu dama.'; get diagnostics k = row_count; n := n + k;

-- 21 · kings-gambit · Gambitul Regelui Acceptat: Bishop's Gambit / Dacă adversarul joacă 4…Nb4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Calul de pe e4 e atacat şi îi rămân puţine câmpuri, iar pionul de pe f7 e şi el ţintă. Adversarul trebuie să se apere; tu urmează să iei pionul de pe f4 cu nebunul de pe c1 şi să faci rocada.'::text)), '{2,final_arrows}', '[{"from":"c1","to":"f4","color":"green"},{"from":"e1","to":"g1","color":"green"}]'::jsonb)
  where id = '8ea3598d-4f6d-4d99-b1ba-d14543dacb18' and variante->2->>'nume' = 'Dacă adversarul joacă 4…Nb4' and variante->2->>'final_text' = 'Calul de pe e4 e atacat şi îi rămân puţine câmpuri, iar pionul de pe f7 e şi el ţintă. Adversarul trebuie să se apere; tu urmează să iei pionul de pe f4 cu nebunul de pe c1 şi să faci rocada.'; get diagnostics k = row_count; n := n + k;

-- 22 · italian-game · Gambitul Evans (vs Nc5, cu b4) / Dacă adversarul joacă 5…Nc5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('După ce iei nebunul de pe c5, regele adversarului rămâne fără rocadă, iar pionul de pe c3 îl poţi lua cu calul. Ai dat pioni, dar eşti mult mai dezvoltat. Dacă adversarul joacă Re8, răspunzi cu Dh5+.'::text)), '{0,final_arrows}', '[{"from":"f7","to":"e8","color":"red"},{"from":"d5","to":"h5","color":"green"}]'::jsonb)
  where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4' and variante->0->>'nume' = 'Dacă adversarul joacă 5…Nc5' and variante->0->>'final_text' = 'După ce iei nebunul de pe c5, regele adversarului rămâne fără rocadă, iar pionul de pe c3 îl poţi lua cu calul. Ai dat pioni, dar eşti mult mai dezvoltat.'; get diagnostics k = row_count; n := n + k;

-- 23 · italian-game · Apărarea celor doi cai (varianta liniştită cu d3) / Dacă adversarul joacă 6…Ng4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Acum tu eşti cel care leagă un cal. Regele tău stă încă în centru, deci urmează rocada.'::text)), '{2,final_arrows}', '[{"from":"e1","to":"g1","color":"green"}]'::jsonb)
  where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and variante->2->>'nume' = 'Dacă adversarul joacă 6…Ng4' and variante->2->>'final_text' = 'Acum tu eşti cel care leagă un cal. Regele tău stă încă în centru, deci urmează rocada.'; get diagnostics k = row_count; n := n + k;

-- 24 · italian-game · Când adversarul joacă 3…h6
update public.opening_lines set final_text = 'Planul: iei pionul de pe c3 cu calul, aduci o tură pe coloana e sau d şi deschizi centrul cât timp regele lui stă pe e8. Un rege care nu mai poate face rocada rămâne ţinta ta pentru tot restul partidei.', final_arrows = '[{"from":"g8","to":"f6","color":"red"},{"from":"b1","to":"c3","color":"green"}]'::jsonb
  where id = '2ca90312-d2db-404a-9601-5bc40173ea57' and final_text = 'Planul: iei pionul de pe c3 cu calul, aduci o tură pe coloana e sau d şi deschizi centrul cât timp regele lui stă pe e8. Un rege care nu mai poate face rocada rămâne ţinta ta pentru tot restul partidei.'; get diagnostics k = row_count; n := n + k;

-- 25 · italian-game · Când adversarul joacă 3…h6 / Dacă adversarul joacă 5…d6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Ai câştigat cel puţin un pion, iar regele adversarului a rămas fără rocadă. Dacă adversarul joacă Re7, răspunzi cu Dc4.'::text)), '{1,final_arrows}', '[{"from":"e8","to":"e7","color":"red"},{"from":"d4","to":"c4","color":"green"}]'::jsonb)
  where id = '2ca90312-d2db-404a-9601-5bc40173ea57' and variante->1->>'nume' = 'Dacă adversarul joacă 5…d6' and variante->1->>'final_text' = 'Ai câştigat cel puţin un pion, iar regele adversarului a rămas fără rocadă.'; get diagnostics k = row_count; n := n + k;

-- 26 · italian-game · Când adversarul joacă 3…h6 / Dacă adversarul joacă 8…Rf8
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Materialul e egal, dar regele adversarului a rămas fără rocadă pe f8, iar tura de pe h8 e închisă. Tu ai toate piesele gata de joc. Dacă adversarul joacă Rg8, răspunzi cu b4.'::text)), '{2,final_arrows}', '[{"from":"f8","to":"g8","color":"red"},{"from":"b2","to":"b4","color":"green"}]'::jsonb)
  where id = '2ca90312-d2db-404a-9601-5bc40173ea57' and variante->2->>'nume' = 'Dacă adversarul joacă 8…Rf8' and variante->2->>'final_text' = 'Materialul e egal, dar regele adversarului a rămas fără rocadă pe f8, iar tura de pe h8 e închisă. Tu ai toate piesele gata de joc.'; get diagnostics k = row_count; n := n + k;

-- 27 · ruy-lopez · Varianta Berlin: Finalul Berlin / Dacă adversarul joacă 5…exd4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('După ce adversarul ia înapoi, calul de pe e4 rămâne atacat de pionul de pe f3 şi de tura de pe e1. Adversarul nu-şi poate salva ambii cai.'::text)), '{2,final_arrows}', '[{"from":"e8","to":"d7","color":"red"},{"from":"f3","to":"e4","color":"green"}]'::jsonb)
  where id = 'bb9e81a3-ffae-46a5-ae3e-7bab12174d9e' and variante->2->>'nume' = 'Dacă adversarul joacă 5…exd4' and variante->2->>'final_text' = 'După ce adversarul ia înapoi, calul de pe e4 rămâne atacat de pionul de pe f3 şi de tura de pe e1. Adversarul nu-şi poate salva ambii cai.'; get diagnostics k = row_count; n := n + k;

-- 28 · london-system · Linia Clasică (vs d5, Cf6) / Dacă adversarul joacă 2…e6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Nebunii de câmpuri negre s-au schimbat, iar coloana h îi rămâne turei tale. Scoate nebunul pe d3 şi calul pe d2; rocada o poţi lăsa pentru mai târziu. Dacă adversarul joacă c5, răspunzi cu dxc5.'::text)), '{1,final_arrows}', '[{"from":"f1","to":"d3","color":"green"},{"from":"b1","to":"d2","color":"green"}]'::jsonb)
  where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and variante->1->>'nume' = 'Dacă adversarul joacă 2…e6' and variante->1->>'final_text' = 'Nebunii de câmpuri negre s-au schimbat, iar coloana h îi rămâne turei tale. Scoate nebunul pe d3 şi calul pe d2; rocada o poţi lăsa pentru mai târziu.'; get diagnostics k = row_count; n := n + k;

-- 29 · dutch-defense · Varianta Stonewall: d5, e6, f5 / Dacă adversarul joacă 4.c4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('Ai aşezarea Stonewall: un zid de pioni pe c6, d5, e6 şi f5. Calul tău merge pe e4, iar nebunul de pe c8 iese prin d7 şi e8, spre h5.'::text)), '{0,final_arrows}', '[{"from":"f6","to":"e4","color":"green"},{"from":"c8","to":"d7","color":"green"}]'::jsonb)
  where id = '2f936ee8-e9b8-42ba-8583-2809aab2f268' and variante->0->>'nume' = 'Dacă adversarul joacă 4.c4' and variante->0->>'final_text' = 'Ai aşezarea Stonewall: un zid de pioni pe c6, d5, e6 şi f5. Calul tău merge pe e4, iar nebunul de pe c8 iese prin d7 şi e8, spre h5.'; get diagnostics k = row_count; n := n + k;

-- 30 · dutch-defense · Varianta Leningrad: g6, Ng7 / Dacă adversarul joacă 8.Te1
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Ai deschis centrul cu e5, iar nebunul de pe g7 controlează diagonala lungă. Calul de pe e4 îţi dă control în centru. Dacă adversarul joacă Tc1, răspunzi cu Cxc3.'::text)), '{2,final_arrows}', '[{"from":"a1","to":"c1","color":"red"},{"from":"e4","to":"c3","color":"green"}]'::jsonb)
  where id = '4bdfb2a3-83e3-4f7b-9cd7-0dc83ea8baee' and variante->2->>'nume' = 'Dacă adversarul joacă 8.Te1' and variante->2->>'final_text' = 'Ai deschis centrul cu e5, iar nebunul de pe g7 controlează diagonala lungă. Calul de pe e4 îţi dă control în centru.'; get diagnostics k = row_count; n := n + k;

-- 31 · kings-indian-defense · Atacul cu Patru Pioni (f4) / Dacă adversarul joacă 6.e5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('Pionul de pe d4 atacă două piese deodată: calul de pe c3 şi nebunul de pe e3. Adversarul o pierde pe una. Dacă adversarul joacă Cxd4, răspunzi cu Cxe5.'::text)), '{0,final_arrows}', '[{"from":"f3","to":"d4","color":"red"},{"from":"d7","to":"e5","color":"green"}]'::jsonb)
  where id = 'b985052e-248e-4d10-ab41-d697fc7c7c48' and variante->0->>'nume' = 'Dacă adversarul joacă 6.e5' and variante->0->>'final_text' = 'Pionul de pe d4 atacă două piese deodată: calul de pe c3 şi nebunul de pe e3. Adversarul o pierde pe una.'; get diagnostics k = row_count; n := n + k;

-- 32 · kings-indian-defense · Atacul cu Patru Pioni (f4) / Dacă adversarul joacă 8.Nd3
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('După ce calul pleacă, pionul de pe e4 rămâne mai slab, iar pionii tăi de pe b4 şi c4 îţi dau spaţiu pe flancul damei. Dacă adversarul joacă Ca4, răspunzi cu Te8.'::text)), '{1,final_arrows}', '[{"from":"c3","to":"a4","color":"red"},{"from":"f8","to":"e8","color":"green"}]'::jsonb)
  where id = 'b985052e-248e-4d10-ab41-d697fc7c7c48' and variante->1->>'nume' = 'Dacă adversarul joacă 8.Nd3' and variante->1->>'final_text' = 'După ce calul pleacă, pionul de pe e4 rămâne mai slab, iar pionii tăi de pe b4 şi c4 îţi dau spaţiu pe flancul damei.'; get diagnostics k = row_count; n := n + k;

-- 33 · queens-gambit · Gambitul Damei Acceptat (dxc4) / Dacă adversarul joacă 5…Nb4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Ai scos toate piesele şi ai făcut rocada, iar pionul de pe d4 îţi dă mai mult spaţiu în centru. Urmează dama pe e2 şi turele pe coloanele c şi d.'::text)), '{1,final_arrows}', '[{"from":"d1","to":"e2","color":"green"},{"from":"a1","to":"c1","color":"green"}]'::jsonb)
  where id = '50eb2fb8-dd83-4d80-8404-ce62e62d6329' and variante->1->>'nume' = 'Dacă adversarul joacă 5…Nb4' and variante->1->>'final_text' = 'Ai scos toate piesele şi ai făcut rocada, iar pionul de pe d4 îţi dă mai mult spaţiu în centru. Urmează dama pe e2 şi turele pe coloanele c şi d.'; get diagnostics k = row_count; n := n + k;

-- 34 · queens-gambit · Gambitul Damei Acceptat (dxc4) / Dacă adversarul joacă 3…Ng4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Calul de pe g6 atacă tura de pe h8, iar adversarul nu poate lua calul fără să piardă tura. Câştigi material în orice caz.'::text)), '{2,final_arrows}', '[{"from":"h7","to":"g6","color":"red"},{"from":"h5","to":"h8","color":"green"}]'::jsonb)
  where id = '50eb2fb8-dd83-4d80-8404-ce62e62d6329' and variante->2->>'nume' = 'Dacă adversarul joacă 3…Ng4' and variante->2->>'final_text' = 'Calul de pe g6 atacă tura de pe h8, iar adversarul nu poate lua calul fără să piardă tura. Câştigi material în orice caz.'; get diagnostics k = row_count; n := n + k;

-- 35 · catalan-opening · Catalană Deschisă: dxc4 / Dacă adversarul joacă 5…Cc6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('Pionul de pe e5 atacă două piese deodată: nebunul de pe d6 şi calul de pe f6. Adversarul o pierde pe una dintre ele.'::text)), '{0,final_arrows}', '[{"from":"f6","to":"d5","color":"red"},{"from":"e5","to":"d6","color":"green"}]'::jsonb)
  where id = '53cb0cea-aa46-4f83-acb3-8303e8c9ecdb' and variante->0->>'nume' = 'Dacă adversarul joacă 5…Cc6' and variante->0->>'final_text' = 'Pionul de pe e5 atacă două piese deodată: nebunul de pe d6 şi calul de pe f6. Adversarul o pierde pe una dintre ele.'; get diagnostics k = row_count; n := n + k;

-- 36 · catalan-opening · Catalană Deschisă: dxc4 / Dacă adversarul joacă 5…Nb4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Ai recuperat pionul, ai făcut rocada, iar nebunul de pe g2 controlează diagonala lungă. Urmează tura pe c1 şi dama pe c2 sau a4.'::text)), '{1,final_arrows}', '[{"from":"a1","to":"c1","color":"green"},{"from":"d1","to":"c2","color":"green"}]'::jsonb)
  where id = '53cb0cea-aa46-4f83-acb3-8303e8c9ecdb' and variante->1->>'nume' = 'Dacă adversarul joacă 5…Nb4' and variante->1->>'final_text' = 'Ai recuperat pionul, ai făcut rocada, iar nebunul de pe g2 controlează diagonala lungă. Urmează tura pe c1 şi dama pe c2 sau a4.'; get diagnostics k = row_count; n := n + k;

-- 37 · catalan-opening · Catalană Deschisă: dxc4 / Dacă adversarul joacă 6…b5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Materialul e egal, dar pionul adversarului de pe c4 rămâne slab, iar coloana a se deschide pentru tura ta. Dacă adversarul joacă Dd5+, răspunzi cu e4.'::text)), '{2,final_arrows}', '[{"from":"d8","to":"d5","color":"red"},{"from":"e2","to":"e4","color":"green"}]'::jsonb)
  where id = '53cb0cea-aa46-4f83-acb3-8303e8c9ecdb' and variante->2->>'nume' = 'Dacă adversarul joacă 6…b5' and variante->2->>'final_text' = 'Materialul e egal, dar pionul adversarului de pe c4 rămâne slab, iar coloana a se deschide pentru tura ta.'; get diagnostics k = row_count; n := n + k;

-- 38 · french-defense · Winawer (Nb4) / Dacă adversarul joacă 4.Nd2
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Ai doi pioni în plus, dar dama ta e departe, iar piesele adversarului ies repede. Scoate calul de pe g8 şi fă rocada cât mai curând. Dacă adversarul joacă Td1, răspunzi cu Cc6.'::text)), '{1,final_arrows}', '[{"from":"a1","to":"d1","color":"red"},{"from":"b8","to":"c6","color":"green"}]'::jsonb)
  where id = '18d5cbda-3b68-4b37-9212-a7c7cbd5ba0b' and variante->1->>'nume' = 'Dacă adversarul joacă 4.Nd2' and variante->1->>'final_text' = 'Ai doi pioni în plus, dar dama ta e departe, iar piesele adversarului ies repede. Scoate calul de pe g8 şi fă rocada cât mai curând.'; get diagnostics k = row_count; n := n + k;

-- 39 · italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 10…De7+
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{6,final_text}', to_jsonb('Pe coloana e, dama şi regele adversarului stau unul în spatele celuilalt, iar tura de pe e1 şi dama de pe b3 ţintesc acolo. Adversarul pierde material oricum ar lua înapoi. Dacă adversarul face rocada, răspunzi cu Nf5.'::text)), '{6,final_arrows}', '[{"from":"e8","to":"g8","color":"red"},{"from":"e6","to":"f5","color":"green"}]'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->6->>'nume' = 'Dacă adversarul joacă 10…De7+' and variante->6->>'final_text' = 'Pe coloana e, dama şi regele adversarului stau unul în spatele celuilalt, iar tura de pe e1 şi dama de pe b3 ţintesc acolo. Adversarul pierde material oricum ar lua înapoi.'; get diagnostics k = row_count; n := n + k;

-- 40 · italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 6…Nb6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{9,final_text}', to_jsonb('Caii adversarului sunt alungaţi: unul stă pe marginea tablei, pe h6, celălalt e atacat de pionul de pe d5. Ai un avantaj mare: după ce pleacă calul de pe c6, scoate-ţi piesele şi fă rocada.'::text)), '{9,final_arrows}', '[{"from":"c6","to":"a5","color":"red"},{"from":"e1","to":"g1","color":"green"}]'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->9->>'nume' = 'Dacă adversarul joacă 6…Nb6' and variante->9->>'final_text' = 'Caii adversarului sunt alungaţi: unul stă pe marginea tablei, pe h6, celălalt e atacat de pionul de pe d5. Ai un avantaj mare: după ce pleacă calul de pe c6, scoate-ţi piesele şi fă rocada.'; get diagnostics k = row_count; n := n + k;

-- 41 · italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 7…Cg8
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{11,final_text}', to_jsonb('Calul de pe a5 e prins: câmpurile b3, c4 şi c6 sunt ale tale, iar pe b7 stă propriul lui pion. Câştigi o piesă. Dacă adversarul joacă dxe5, faci rocada.'::text)), '{11,final_arrows}', '[{"from":"d6","to":"e5","color":"red"},{"from":"e1","to":"g1","color":"green"}]'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->11->>'nume' = 'Dacă adversarul joacă 7…Cg8' and variante->11->>'final_text' = 'Calul de pe a5 e prins: câmpurile b3, c4 şi c6 sunt ale tale, iar pe b7 stă propriul lui pion. Câştigi o piesă.'; get diagnostics k = row_count; n := n + k;

-- 42 · italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 7…d5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{13,final_text}', to_jsonb('Dama dă şah şi atacă şi calul de pe b4. Adversarul se apără greu de amândouă, iar pionul tău de pe f6 stă adânc în tabăra lui. Dacă adversarul joacă c6, faci rocada.'::text)), '{13,final_arrows}', '[{"from":"c7","to":"c6","color":"red"},{"from":"e1","to":"g1","color":"green"}]'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->13->>'nume' = 'Dacă adversarul joacă 7…d5' and variante->13->>'final_text' = 'Dama dă şah şi atacă şi calul de pe b4. Adversarul se apără greu de amândouă, iar pionul tău de pe f6 stă adânc în tabăra lui.'; get diagnostics k = row_count; n := n + k;

-- 43 · italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 8…d5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{15,final_text}', to_jsonb('Pionul tău de pe c7 atacă dama şi ameninţă să ajungă pe c8. Ai doi pioni în plus, iar regele adversarului nu mai poate face rocada. Dacă adversarul joacă Dxc7, răspunzi cu Ne3.'::text)), '{15,final_arrows}', '[{"from":"d8","to":"c7","color":"red"},{"from":"c1","to":"e3","color":"green"}]'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->15->>'nume' = 'Dacă adversarul joacă 8…d5' and variante->15->>'final_text' = 'Pionul tău de pe c7 atacă dama şi ameninţă să ajungă pe c8. Ai doi pioni în plus, iar regele adversarului nu mai poate face rocada.'; get diagnostics k = row_count; n := n + k;

-- 44 · italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 11…Tf8
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{20,final_text}', to_jsonb('După ce adversarul ia înapoi cu pionul, pionul de pe e4 rămâne slab, iar calul tău de pe f3 poate sări pe e5. Jocul e echilibrat, dar tu ai planul mai clar.'::text)), '{20,final_arrows}', '[{"from":"d5","to":"e4","color":"red"},{"from":"f3","to":"e5","color":"green"}]'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->20->>'nume' = 'Dacă adversarul joacă 11…Tf8' and variante->20->>'final_text' = 'După ce adversarul ia înapoi cu pionul, pionul de pe e4 rămâne slab, iar calul tău de pe f3 poate sări pe e5. Jocul e echilibrat, dar tu ai planul mai clar.'; get diagnostics k = row_count; n := n + k;

-- 45 · italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 11…Ng4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{21,final_text}', to_jsonb('Regele adversarului stă în mijlocul tablei, pe e6, unde piesele tale îl pot ataca uşor. Ai avantaj mare: adu turele pe coloana e şi dama spre regele lui.'::text)), '{21,final_arrows}', '[{"from":"h8","to":"f8","color":"red"},{"from":"b4","to":"e1","color":"green"}]'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->21->>'nume' = 'Dacă adversarul joacă 11…Ng4' and variante->21->>'final_text' = 'Regele adversarului stă în mijlocul tablei, pe e6, unde piesele tale îl pot ataca uşor. Ai avantaj mare: adu turele pe coloana e şi dama spre regele lui.'; get diagnostics k = row_count; n := n + k;

-- 46 · italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 12…Ng4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{22,final_text}', to_jsonb('Ai tura în plus pentru un cal. Pionul de pe f4 alungă dama, iar regele tău e la adăpost; adu turele în centru. Dacă adversarul joacă Dg6, răspunzi cu Dxb7.'::text)), '{22,final_arrows}', '[{"from":"g5","to":"g6","color":"red"},{"from":"b4","to":"b7","color":"green"}]'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->22->>'nume' = 'Dacă adversarul joacă 12…Ng4' and variante->22->>'final_text' = 'Ai tura în plus pentru un cal. Pionul de pe f4 alungă dama, iar regele tău e la adăpost; adu turele în centru.'; get diagnostics k = row_count; n := n + k;

-- 47 · italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 12…a5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{24,final_text}', to_jsonb('Adversarul a împins pionii de pe flancul damei şi i-a slăbit. După ce ia înapoi pe e4, calul tău de pe f3 sare pe e5, cu şah.'::text)), '{24,final_arrows}', '[{"from":"e8","to":"e4","color":"red"},{"from":"f3","to":"e5","color":"green"}]'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->24->>'nume' = 'Dacă adversarul joacă 12…a5' and variante->24->>'final_text' = 'Adversarul a împins pionii de pe flancul damei şi i-a slăbit. După ce ia înapoi pe e4, calul tău de pe f3 merge pe e5 sau g5.'; get diagnostics k = row_count; n := n + k;

-- 48 · italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 13…Cxc3
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{25,final_text}', to_jsonb('Calul de pe e5 stă foarte bine, iar regele adversarului e departe de piesele lui. Adu turele pe coloana e şi pe coloana b.'::text)), '{25,final_arrows}', '[{"from":"d8","to":"d6","color":"red"},{"from":"f1","to":"e1","color":"green"},{"from":"a1","to":"b1","color":"green"}]'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->25->>'nume' = 'Dacă adversarul joacă 13…Cxc3' and variante->25->>'final_text' = 'Calul de pe e5 stă foarte bine, iar regele adversarului e departe de piesele lui. Adu turele pe coloana e şi pe coloana b.'; get diagnostics k = row_count; n := n + k;

-- 49 · kings-indian-defense · Varianta Clasică: Ce1, Cd3 / Dacă adversarul joacă 7.d5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Calul de pe c5 stă bine şi pune presiune pe e4. Urmează Cd7 şi f5, atacul tipic din Indiana Regelui.'::text)), '{2,final_arrows}', '[{"from":"f6","to":"d7","color":"green"},{"from":"f7","to":"f5","color":"green"}]'::jsonb)
  where id = '0b1ab8a9-3ffb-4927-b8c7-8c9b787acd61' and variante->2->>'nume' = 'Dacă adversarul joacă 7.d5' and variante->2->>'final_text' = 'Calul de pe c5 stă bine şi pune presiune pe e4. Urmează Cd7 şi f5, atacul tipic din Indiana Regelui.'; get diagnostics k = row_count; n := n + k;

-- 50 · queens-gambit · Gambitul Damei Respins: Ortodox (e6) / Dacă adversarul joacă 3…c6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Ai scos toate piesele uşoare. Faci rocada, apoi aduci tura pe c1, unde va ţinti coloana c.'::text)), '{1,final_arrows}', '[{"from":"e1","to":"g1","color":"green"},{"from":"a1","to":"c1","color":"green"}]'::jsonb)
  where id = '92e3e10b-5468-4574-ab6a-b542afdc7b85' and variante->1->>'nume' = 'Dacă adversarul joacă 3…c6' and variante->1->>'final_text' = 'Ai scos toate piesele uşoare. Faci rocada, apoi aduci tura pe c1, unde va ţinti coloana c.'; get diagnostics k = row_count; n := n + k;

-- 51 · queens-gambit · Apărarea Slavă (c6, dxc4) / Dacă adversarul joacă 3…Nf5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Nebunii de câmpuri negre s-au schimbat, iar centrul e echilibrat. Urmează nebunul pe d3 sau e2, rocada şi tura pe c1.'::text)), '{2,final_arrows}', '[{"from":"f1","to":"d3","color":"green"},{"from":"e1","to":"g1","color":"green"},{"from":"a1","to":"c1","color":"green"}]'::jsonb)
  where id = '853448dc-5676-46f5-b5f8-9e42cba32b53' and variante->2->>'nume' = 'Dacă adversarul joacă 3…Nf5' and variante->2->>'final_text' = 'Nebunii de câmpuri negre s-au schimbat, iar centrul e echilibrat. Urmează nebunul pe d3 sau e2, rocada şi tura pe c1.'; get diagnostics k = row_count; n := n + k;

-- 52 · catalan-opening · Catalană vs c5: gambit de centru / Dacă adversarul joacă 8…Cxd4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Ai un pion în plus, iar calul de pe d5 e apărat de damă, de tură şi de nebunul de pe g2. Dacă adversarul joacă Cxd5, răspunzi cu Nxd5.'::text)), '{1,final_arrows}', '[{"from":"f6","to":"d5","color":"red"},{"from":"g2","to":"d5","color":"green"}]'::jsonb)
  where id = 'de99d9bc-3d82-4c81-a727-04d119179599' and variante->1->>'nume' = 'Dacă adversarul joacă 8…Cxd4' and variante->1->>'final_text' = 'Ai un pion în plus, iar calul de pe d5 e apărat de damă, de tură şi de nebunul de pe g2.'; get diagnostics k = row_count; n := n + k;

-- 53 · catalan-opening · Catalană vs c5: gambit de centru / Dacă adversarul joacă 8…Ne7
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Calul de pe d4 stă în faţa pionului singur de pe d5, iar turele tale se pregătesc să apese pe el. Planul: schimbi piesele care îl apără, apoi îl iei. Dacă adversarul joacă Nf8, răspunzi cu Dd3.'::text)), '{2,final_arrows}', '[{"from":"e7","to":"f8","color":"red"},{"from":"d1","to":"d3","color":"green"}]'::jsonb)
  where id = 'de99d9bc-3d82-4c81-a727-04d119179599' and variante->2->>'nume' = 'Dacă adversarul joacă 8…Ne7' and variante->2->>'final_text' = 'Calul de pe d4 stă în faţa pionului singur de pe d5, iar turele tale se pregătesc să apese pe el. Planul: schimbi piesele care îl apără, apoi îl iei.'; get diagnostics k = row_count; n := n + k;

-- 54 · italian-game · Când adversarul joacă 3…d6 / Dacă adversarul joacă 5…Ch6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Ai doi pioni în plus şi o damă activă. După Nd7, care atacă dama, o retragi pe d5; apoi termini dezvoltarea şi faci rocada.'::text)), '{1,final_arrows}', '[{"from":"g4","to":"d7","color":"red"},{"from":"c6","to":"d5","color":"green"},{"from":"e1","to":"g1","color":"green"}]'::jsonb)
  where id = '213294aa-6847-4dd1-bc98-b588fd545427' and variante->1->>'nume' = 'Dacă adversarul joacă 5…Ch6' and variante->1->>'final_text' = 'Ai doi pioni în plus şi o damă activă. Termină-ţi dezvoltarea şi fă rocada înainte de orice altceva.'; get diagnostics k = row_count; n := n + k;

-- 55 · italian-game · Capcana 3…Cd4 (Blackburne Shilling) / Dacă adversarul joacă 5…Nc5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('Ai doi pioni în plus, iar regele adversarului a rămas pe f7, fără adăpost. Scoate-ţi piesele şi adu tura pe coloana f. Dacă adversarul joacă Cf6, răspunzi cu d3.'::text)), '{0,final_arrows}', '[{"from":"g8","to":"f6","color":"red"},{"from":"d2","to":"d3","color":"green"}]'::jsonb)
  where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and variante->0->>'nume' = 'Dacă adversarul joacă 5…Nc5' and variante->0->>'final_text' = 'Ai doi pioni în plus, iar regele adversarului a rămas pe f7, fără adăpost. Scoate-ţi piesele şi adu tura pe coloana f.'; get diagnostics k = row_count; n := n + k;

-- 56 · vienna-game · Viena cu f4: Gambitul Vienez / Dacă adversarul joacă 5…Ng4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Ai o piesă în plus. Dama adversarului trebuie să plece: dacă ia tura de pe h1, nebunul de pe f3 o ia pe ea.'::text)), '{2,final_arrows}', '[{"from":"h4","to":"h1","color":"red"},{"from":"f3","to":"h1","color":"green"}]'::jsonb)
  where id = '5e83ae4c-700e-43d1-b155-660f7c0f46be' and variante->2->>'nume' = 'Dacă adversarul joacă 5…Ng4' and variante->2->>'final_text' = 'Ai o piesă în plus. Dama adversarului trebuie să plece: dacă ia tura de pe h1, nebunul de pe f3 o ia pe ea.'; get diagnostics k = row_count; n := n + k;

-- 57 · ruy-lopez · Varianta Deschisă: exd4, d5 / Dacă adversarul joacă 6…exd4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('Calul de pe e4 e legat: dacă pleacă, tura ta de pe e1 ajunge la regele adversarului. Adversarul pierde o piesă. Dacă adversarul joacă Nc5, răspunzi cu fxe4.'::text)), '{0,final_arrows}', '[{"from":"f8","to":"c5","color":"red"},{"from":"f3","to":"e4","color":"green"}]'::jsonb)
  where id = 'c3aa691e-0e4b-4338-9605-10bb4648637f' and variante->0->>'nume' = 'Dacă adversarul joacă 6…exd4' and variante->0->>'final_text' = 'Calul de pe e4 e legat: dacă pleacă, tura ta de pe e1 ajunge la regele adversarului. Adversarul pierde o piesă.'; get diagnostics k = row_count; n := n + k;

-- 58 · pirc-defense · Atacul Austrian: f4, Cf3 / Dacă adversarul joacă 6.Nc4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Dacă adversarul ia calul de pe g4, iei şi tu calul de pe c3. Joacă atent: poziţia e deschisă, iar regele adversarului stă încă în centru.'::text)), '{2,final_arrows}', '[{"from":"h3","to":"g4","color":"red"},{"from":"d4","to":"c3","color":"green"}]'::jsonb)
  where id = '51608007-6b6c-4849-b29d-0daad96c56b5' and variante->2->>'nume' = 'Dacă adversarul joacă 6.Nc4' and variante->2->>'final_text' = 'Dacă adversarul ia calul de pe g4, iei şi tu calul de pe c3. Joacă atent: poziţia e deschisă, iar regele adversarului stă încă în centru.'; get diagnostics k = row_count; n := n + k;

-- 59 · alekhine-defense · Varianta Modernă: d4, Cf3 / Dacă adversarul joacă 6.c4
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Pionul de pe e5 e ţinta pieselor tale. Dacă adversarul schimbă pe d6, iei cu pionul c şi centrul tău devine solid.'::text)), '{2,final_arrows}', '[{"from":"e5","to":"d6","color":"red"},{"from":"c7","to":"d6","color":"green"}]'::jsonb)
  where id = '33368253-af12-4e48-a7d6-4b0d729883ee' and variante->2->>'nume' = 'Dacă adversarul joacă 6.c4' and variante->2->>'final_text' = 'Pionul de pe e5 e ţinta pieselor tale. Dacă adversarul schimbă pe d6, iei cu pionul c şi centrul tău devine solid.'; get diagnostics k = row_count; n := n + k;

-- 60 · vienna-game · Viena cu fianchetto: g3 / Dacă adversarul joacă 3…Cf6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{0,final_text}', to_jsonb('Nebunul de pe g4 e atacat de pionul de pe h3. Dacă adversarul îl schimbă cu Nxe2, iei înapoi cu Cxe2, apoi urmează c3 şi d4, ca să loveşti în centru.'::text)), '{0,final_arrows}', '[{"from":"g4","to":"e2","color":"red"},{"from":"c3","to":"e2","color":"green"},{"from":"c2","to":"c3","color":"green"},{"from":"d2","to":"d4","color":"green"}]'::jsonb)
  where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0' and variante->0->>'nume' = 'Dacă adversarul joacă 3…Cf6' and variante->0->>'final_text' = 'Dacă nebunul se retrage, poţi împinge g4 şi f4, cu atac pe flancul regelui. Calul de pe e2 merge apoi pe g3.'; get diagnostics k = row_count; n := n + k;

-- 61 · alekhine-defense · Varianta Schimb: exd6 / Dacă adversarul joacă 7.d5
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Calul de pe e5 stă bine în centru, iar legarea calului de pe f3 te ajută să-l păstrezi acolo. Urmează rocada şi Te8.'::text)), '{2,final_arrows}', '[{"from":"e8","to":"g8","color":"green"},{"from":"f8","to":"e8","color":"green"}]'::jsonb)
  where id = '890193ea-a5d2-4729-9f0f-fb7533572b17' and variante->2->>'nume' = 'Dacă adversarul joacă 7.d5' and variante->2->>'final_text' = 'Calul de pe e5 stă bine în centru, iar legarea calului de pe f3 te ajută să-l păstrezi acolo. Urmează rocada şi Te8.'; get diagnostics k = row_count; n := n + k;

-- 62 · london-system · Varianta Fianchetto (vs g6) / Dacă adversarul joacă 3…e6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{1,final_text}', to_jsonb('Ai un centru mare, cu pionii pe d4 şi e4, iar după schimbul nebunilor regele adversarului rămâne slăbit. Urmează rocada mare şi atacul cu pionul h.'::text)), '{1,final_arrows}', '[{"from":"e1","to":"c1","color":"green"},{"from":"h2","to":"h4","color":"green"}]'::jsonb)
  where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a' and variante->1->>'nume' = 'Dacă adversarul joacă 3…e6' and variante->1->>'final_text' = 'Ai un centru mare, cu pionii pe d4 şi e4, iar după schimbul nebunilor regele adversarului rămâne slăbit. Urmează rocada mare şi atacul cu pionul h.'; get diagnostics k = row_count; n := n + k;

-- 63 · kings-gambit · Gambitul Regelui Acceptat: clasica cu 3...g5 / Dacă adversarul joacă 4…f6
update public.opening_lines set variante = jsonb_set(jsonb_set(variante, '{2,final_text}', to_jsonb('Regele adversarului e prins în centru, fără adăpost. Ai dat calul pe doi pioni, dar atacul tău valorează mai mult: scoate repede restul pieselor şi dă şah doar când câştigi ceva. Dacă adversarul joacă Re7, răspunzi cu De5+.'::text)), '{2,final_arrows}', '[{"from":"e8","to":"e7","color":"red"},{"from":"h5","to":"e5","color":"green"}]'::jsonb)
  where id = '23dc09de-9621-4448-b407-c112249bf892' and variante->2->>'nume' = 'Dacă adversarul joacă 4…f6' and variante->2->>'final_text' = 'Regele adversarului e prins în centru, fără adăpost. Ai dat calul pe doi pioni, dar atacul tău valorează mai mult: scoate repede restul pieselor şi dă şah doar când câştigi ceva.'; get diagnostics k = row_count; n := n + k;

  if n <> 64 then raise exception '172: s-au actualizat % finaluri din 64', n; end if;
  raise notice '172: 64 de finaluri cu săgeţi.';
end $$;
