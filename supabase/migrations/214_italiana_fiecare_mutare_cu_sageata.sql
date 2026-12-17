-- 214: Partida Italiană, finalurile: fiecare mutare numită în text are săgeata ei, pe pagina ei
-- (cerut pe 2026-12-17: „poţi trasa mai multe săgeţi de la aceeaşi piesă”). Lista vine din
-- scripts/verificari/sageti-de-final.mjs, citită de mână: unde programul luase o mutare a
-- adversarului drept a noastră, săgeata e a adversarului (roşie). Finalurile cu multe săgeţi
-- le primesc pe pagini (move_marks.final.pagini), după propoziţiile în care sunt numite.
-- Giuoco cu 4…d6, linia principală: fără Cd5 (cerut în nota lui).
do $$
begin

  -- Când adversarul joacă 3…h6 / Dacă adversarul joacă 5…Cf6
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{0,final_arrows}', $j$[{"to":"e7","from":"d8","color":"red"},{"to":"f4","from":"f2","color":"green"},{"to":"c4","from":"e5","color":"red"},{"to":"e7","from":"e1","color":"green"},{"to":"d4","from":"d1","color":"green"},{"from":"d7","to":"d6","color":"red"}]$j$::jsonb), '{0,move_marks}', $j${}$j$::jsonb), '{0,final_text}', to_jsonb($j$Calul de pe e5 e legat de rege de tura de pe e1: nu se poate mişca fără să lase regele în şah. Cu f4 îl atacăm încă o dată.

Cel mai bine adversarul îşi aduce dama pe e7. După f4, calul lui ia nebunul de pe c4, iar noi luăm dama cu tura, cu şah (Txe7+). Am dat tura şi nebunul pentru damă, iar apoi luăm şi pionul de pe d4 cu dama. Dacă adversarul apără calul cu d6, f4 îl atacă oricum şi câştigăm o piesă pentru un pion.$j$::text))
   where id = '2ca90312-d2db-404a-9601-5bc40173ea57' and variante->0->>'nume' = $j$Dacă adversarul joacă 5…Cf6$j$ and variante->0->'final_arrows' = $j$[{"to":"e7","from":"d8","color":"red"},{"to":"f4","from":"f2","color":"green"},{"to":"c4","from":"e5","color":"red"},{"to":"e7","from":"e1","color":"green"},{"to":"d4","from":"d1","color":"green"}]$j$::jsonb and variante->0->>'final_text' = $j$Calul de pe e5 e legat de rege de tura de pe e1: nu se poate mişca fără să lase regele în şah. Cu f4 îl atacăm încă o dată.

Cel mai bine adversarul îşi aduce dama pe e7. După f4, calul lui ia nebunul de pe c4, iar noi luăm dama cu tura, cu şah (Txe7+). Am dat tura şi nebunul pentru damă, iar apoi luăm şi pionul de pe d4 cu dama. Dacă adversarul apără calul cu d6, f4 îl atacă oricum şi câştigăm o piesă pentru un pion.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 5…Cf6 · Când adversarul joacă 3…h6$j$; end if;

  -- Capcana 3…Cd4 (Blackburne Shilling) / principală
  update opening_lines set final_arrows = $j$[{"to":"e6","from":"c8","color":"red"},{"to":"e6","from":"c4","color":"green"},{"to":"e6","from":"f7","color":"red"},{"to":"d4","from":"d2","color":"green"},{"to":"e6","from":"b3","color":"green"},{"from":"d8","to":"e7","color":"red"}]$j$::jsonb, move_marks = $j${"4":{"squares":["f7"]},"6":{"arrows":[{"to":"g5","from":"d8","color":"red"}]},"8":{"arrows":[{"to":"c3","from":"c2","color":"green"}]},"14":{"squares":["f7","b7"]},"final":{"squares":["f7"]}}$j$::jsonb, final_text = $j$Dama de pe b3 şi nebunul de pe c4 ţintesc împreună pionul de pe f7, apărat doar de rege, iar regele adversarului stă încă pe e8.

Dacă adversarul apără f7 cu Ne6, schimbăm pe e6 (Nxe6 fxe6), iar pionul care a luat înapoi rămâne slab: după d4 şi scoaterea nebunului lui, dama noastră îl ia (Dxe6). Dacă apără cu dama (De7), împingem d4 şi deschidem centrul cât timp regele lui stă pe e8.$j$
   where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and final_arrows = $j$[{"to":"e6","from":"c8","color":"red"},{"to":"e6","from":"c4","color":"green"},{"to":"e6","from":"f7","color":"red"},{"to":"d4","from":"d2","color":"green"},{"to":"e6","from":"b3","color":"green"}]$j$::jsonb and final_text = $j$Dama de pe b3 şi nebunul de pe c4 ţintesc împreună pionul de pe f7, apărat doar de rege, iar regele adversarului stă încă pe e8.

Dacă adversarul apără f7 cu Ne6, schimbăm pe e6 (Nxe6 fxe6), iar pionul care a luat înapoi rămâne slab: după d4 şi scoaterea nebunului lui, dama noastră îl ia (Dxe6). Dacă apără cu dama (De7), împingem d4 şi deschidem centrul cât timp regele lui stă pe e8.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$principală · Capcana 3…Cd4 (Blackburne Shilling)$j$; end if;

  -- Capcana 3…Cd4 (Blackburne Shilling) / Dacă adversarul joacă 5…Nc5
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{0,final_arrows}', $j$[{"to":"f6","from":"g8","color":"red"},{"to":"d3","from":"d2","color":"green"},{"to":"e3","from":"d4","color":"green"},{"to":"f3","from":"f2","color":"green"},{"to":"c4","from":"d4","color":"green"},{"from":"d8","to":"f6","color":"red"},{"from":"c7","to":"c5","color":"red"},{"from":"c8","to":"e6","color":"red"},{"from":"c4","to":"c7","color":"green"}]$j$::jsonb), '{0,move_marks}', $j${}$j$::jsonb), '{0,final_text}', to_jsonb($j$Avem doi pioni în plus, iar regele adversarului stă pe f7, fără rocadă.

Dacă adversarul scoate calul pe f6, jucăm d3, iar după c5 dama se retrage pe e3, apoi f3 apără pionul de pe e4. Dacă dama lui vine pe f6 şi ne propune schimbul, nu-l acceptăm: Dc4+ dă şah, iar după Ne6 luăm pionul de pe c7, tot cu şah (Dxc7+).$j$::text))
   where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and variante->0->>'nume' = $j$Dacă adversarul joacă 5…Nc5$j$ and variante->0->'final_arrows' = $j$[{"to":"f6","from":"g8","color":"red"},{"to":"d3","from":"d2","color":"green"},{"to":"e3","from":"d4","color":"green"},{"to":"f3","from":"f2","color":"green"},{"to":"c4","from":"d4","color":"green"}]$j$::jsonb and variante->0->>'final_text' = $j$Avem doi pioni în plus, iar regele adversarului stă pe f7, fără rocadă.

Dacă adversarul scoate calul pe f6, jucăm d3, iar după c5 dama se retrage pe e3, apoi f3 apără pionul de pe e4. Dacă dama lui vine pe f6 şi ne propune schimbul, nu-l acceptăm: Dc4+ dă şah, iar după Ne6 luăm pionul de pe c7, tot cu şah (Dxc7+).$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 5…Nc5 · Capcana 3…Cd4 (Blackburne Shilling)$j$; end if;

  -- Capcana 3…Cd4 (Blackburne Shilling) / Dacă adversarul joacă 5…Cf6
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{1,final_arrows}', $j$[{"to":"d4","from":"d3","color":"green"},{"to":"f4","from":"c1","color":"green"},{"to":"b5","from":"b7","color":"red"},{"to":"d3","from":"c4","color":"green"},{"to":"e1","from":"f1","color":"green"},{"from":"c7","to":"c6","color":"red"},{"from":"d4","to":"d5","color":"green"}]$j$::jsonb), '{1,move_marks}', $j${"final":{"squares":["f7"]}}$j$::jsonb), '{1,final_text}', to_jsonb($j$Avem aproape toate piesele în joc, iar adversarul a scos doar calul şi dama. Nebunul de pe c4 ţinteşte pionul de pe f7, sprijinit de dama de pe b3.

Împingem d4, ca să luăm centrul, apoi nebunul de pe c1 vine pe f4. Dacă adversarul ne atacă nebunul cu b5 (după c6), îl retragem pe d3, iar d5 deschide centrul. Tura vine pe e1, pe coloana pe care stă dama lui.$j$::text))
   where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and variante->1->>'nume' = $j$Dacă adversarul joacă 5…Cf6$j$ and variante->1->'final_arrows' = $j$[{"to":"d4","from":"d3","color":"green"},{"to":"f4","from":"c1","color":"green"},{"to":"b5","from":"b7","color":"red"},{"to":"d3","from":"c4","color":"green"},{"to":"e1","from":"f1","color":"green"}]$j$::jsonb and variante->1->>'final_text' = $j$Avem aproape toate piesele în joc, iar adversarul a scos doar calul şi dama. Nebunul de pe c4 ţinteşte pionul de pe f7, sprijinit de dama de pe b3.

Împingem d4, ca să luăm centrul, apoi nebunul de pe c1 vine pe f4. Dacă adversarul ne atacă nebunul cu b5 (după c6), îl retragem pe d3, iar d5 deschide centrul. Tura vine pe e1, pe coloana pe care stă dama lui.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 5…Cf6 · Capcana 3…Cd4 (Blackburne Shilling)$j$; end if;

  -- Capcana 3…Cd4 (Blackburne Shilling) / Dacă adversarul joacă 6…c5
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{2,final_arrows}', $j$[{"from":"h7","to":"h6","color":"red"},{"from":"c4","to":"b5","color":"green"},{"from":"c8","to":"d7","color":"red"},{"from":"g5","to":"f6","color":"green"},{"from":"g7","to":"f6","color":"red"},{"from":"b1","to":"a3","color":"green"},{"from":"a3","to":"c4","color":"green"}]$j$::jsonb), '{2,move_marks}', $j${"final":{"squares":["f7"],"pagini":[{"arrows":[{"from":"h7","to":"h6","color":"red"},{"from":"c4","to":"b5","color":"green"},{"from":"c8","to":"d7","color":"red"},{"from":"g5","to":"f6","color":"green"},{"from":"g7","to":"f6","color":"red"},{"from":"b1","to":"a3","color":"green"},{"from":"a3","to":"c4","color":"green"}],"squares":["f7"]},{"arrows":[{"from":"c8","to":"e6","color":"red"},{"from":"c4","to":"e6","color":"green"},{"from":"b1","to":"a3","color":"green"},{"from":"a3","to":"b5","color":"green"}],"squares":["f7"]}]}}$j$::jsonb), '{2,final_text}', to_jsonb($j$Calul de pe f6 e legat de damă de nebunul de pe g5, iar nebunul de pe c4, sprijinit de dama de pe b3, ţinteşte pionul de pe f7.

Dacă adversarul atacă nebunul cu h6, dăm întâi şah de pe b5 (Nb5+), iar după Nd7 schimbăm pe f6 (Nxf6 gxf6): adversarul rămâne cu doi pioni pe coloana f. Calul de pe b1 iese apoi pe a3 şi de acolo pe c4. Dacă adversarul schimbă nebunii cu Ne6, luăm pe e6, iar calul nostru merge tot pe a3, apoi pe b5.$j$::text))
   where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and variante->2->>'nume' = $j$Dacă adversarul joacă 6…c5$j$ and variante->2->'final_arrows' = $j$[{"to":"h6","from":"h7","color":"red"},{"to":"b5","from":"c4","color":"green"},{"to":"f6","from":"g5","color":"green"},{"to":"a3","from":"b1","color":"green"},{"to":"c4","from":"a3","color":"green"}]$j$::jsonb and variante->2->>'final_text' = $j$Calul de pe f6 e legat de damă de nebunul de pe g5, iar nebunul de pe c4, sprijinit de dama de pe b3, ţinteşte pionul de pe f7.

Dacă adversarul atacă nebunul cu h6, dăm întâi şah de pe b5 (Nb5+), iar după Nd7 schimbăm pe f6 (Nxf6 gxf6): adversarul rămâne cu doi pioni pe coloana f. Calul de pe b1 iese apoi pe a3 şi de acolo pe c4. Dacă adversarul schimbă nebunii cu Ne6, luăm pe e6, iar calul nostru merge tot pe a3, apoi pe b5.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 6…c5 · Capcana 3…Cd4 (Blackburne Shilling)$j$; end if;

  -- Giuoco Piano (vs Nc5) / Dacă adversarul joacă 6…Nb6
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{8,final_arrows}', $j$[{"to":"c4","from":"a5","color":"red"},{"to":"g7","from":"f6","color":"green"}]$j$::jsonb), '{8,move_marks}', $j${"14":{"arrows":[{"to":"g8","from":"f6","color":"red"}]},"16":{"pagini":[{"squares":["c6"]},{"arrows":[{"to":"g8","from":"e8","color":"red"},{"to":"e5","from":"c6","color":"red"}]}],"squares":["c6"]},"18":{"arrows":[{"to":"c4","from":"a5","color":"red"}],"squares":["d8"]},"20":{"arrows":[{"to":"c4","from":"a5","color":"red"}]},"final":{"pagini":[{"arrows":[{"to":"c4","from":"a5","color":"red"},{"to":"g7","from":"f6","color":"green"}],"squares":["d8"]},{"arrows":[{"to":"f6","from":"g7","color":"red"},{"to":"h6","from":"g5","color":"green"},{"to":"c4","from":"a5","color":"red"},{"to":"g1","from":"e1","color":"green"},{"from":"d8","to":"e7","color":"red"}]},{"arrows":[{"to":"f6","from":"g7","color":"red"},{"to":"h6","from":"g5","color":"green"},{"to":"c4","from":"a5","color":"red"},{"to":"g1","from":"e1","color":"green"},{"to":"f7","from":"e8","color":"red"},{"to":"e2","from":"d1","color":"green"},{"to":"c4","from":"e2","color":"green"},{"to":"c3","from":"b1","color":"green"},{"to":"e1","from":"a1","color":"green"}]}],"squares":["d8"]}}$j$::jsonb), '{8,final_text}', to_jsonb($j$Să observăm cum, dacă negrul joacă aici Cxc4, crezând că am uitat complet de nebunul care atârnă, avem lovitura de graţie fxg7, cu care dama de pe d8 nu mai are scăpare şi trebuie să fie cedată.

---

Cel mai bun răspuns al negrului este gxf6. Luăm atunci calul de pe h6 cu nebunul (Nxh6). Dacă negrul ne ia apoi nebunul de pe c4 (Cxc4), facem prima dată rocada (O-O), ca să ne ferim de De7+.

---

Calul de pe c4 rămâne fără apărare, iar dama noastră îl recâştigă. Rămânem cu o piesă în plus, iar dezvoltarea devine simplă: calul de pe b1 vine pe c3, de unde susţine pionul de pe d5, iar turele ocupă coloana e şi coloana d. Regele negru ajunge pe f7 şi nu mai poate face rocada, aşa că fiecare piesă pe care o aducem în joc îl pune şi mai tare în pericol.$j$::text))
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->8->>'nume' = $j$Dacă adversarul joacă 6…Nb6$j$ and variante->8->'final_arrows' = $j$[{"to":"c4","from":"a5","color":"red"},{"to":"g7","from":"f6","color":"green"}]$j$::jsonb and variante->8->>'final_text' = $j$Să observăm cum, dacă negrul joacă aici Cxc4, crezând că am uitat complet de nebunul care atârnă, avem lovitura de graţie fxg7, cu care dama de pe d8 nu mai are scăpare şi trebuie să fie cedată.

---

Cel mai bun răspuns al negrului este gxf6. Luăm atunci calul de pe h6 cu nebunul (Nxh6). Dacă negrul ne ia apoi nebunul de pe c4 (Cxc4), facem prima dată rocada (O-O), ca să ne ferim de De7+.

---

Calul de pe c4 rămâne fără apărare, iar dama noastră îl recâştigă. Rămânem cu o piesă în plus, iar dezvoltarea devine simplă: calul de pe b1 vine pe c3, de unde susţine pionul de pe d5, iar turele ocupă coloana e şi coloana d. Regele negru ajunge pe f7 şi nu mai poate face rocada, aşa că fiecare piesă pe care o aducem în joc îl pune şi mai tare în pericol.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 6…Nb6 · Giuoco Piano (vs Nc5)$j$; end if;

  -- Giuoco Piano cu 4…d6 / principală
  update opening_lines set final_arrows = $j$[{"to":"c3","from":"b4","color":"red"},{"to":"c3","from":"b2","color":"green"},{"to":"e1","from":"f1","color":"green"},{"to":"g5","from":"c1","color":"green"},{"from":"g8","to":"f6","color":"red"}]$j$::jsonb, move_marks = $j${"4":{"squares":["f7"]},"6":{"control":["d4"],"squares":["f2"]},"12":{"arrows":[{"to":"f6","from":"g8","color":"red"},{"to":"e4","from":"f6","color":"red"}]},"final":{"squares":["b7","f7"]}}$j$::jsonb, final_text = $j$Siguranta regelui nostru este superioara.

Dacă negrul joaca Nxc3, suntem gata sa capturam cu pionul. Ca rezultat, centrul nostru devine şi mai solid. 
In caz ca negrul dezvolta in orice moment cu Cf6, Ng5 îl leagă de damă. 

(Te rog sa ilustrezi si mutarile negrului prezentate in textul de mai sus. Nu mai ilustra Cd5 fiindca este o mutare logica oricum.)$j$
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and final_arrows = $j$[{"to":"c3","from":"b4","color":"red"},{"to":"c3","from":"b2","color":"green"},{"to":"e1","from":"f1","color":"green"},{"to":"g5","from":"c1","color":"green"},{"to":"d5","from":"c3","color":"green"}]$j$::jsonb and final_text = $j$Siguranta regelui nostru este superioara.

Dacă negrul joaca Nxc3, suntem gata sa capturam cu pionul. Ca rezultat, centrul nostru devine şi mai solid. 
In caz ca negrul dezvolta in orice moment cu Cf6, Ng5 îl leagă de damă. 

(Te rog sa ilustrezi si mutarile negrului prezentate in textul de mai sus. Nu mai ilustra Cd5 fiindca este o mutare logica oricum.)$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$principală · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…Cf6
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{0,final_arrows}', $j$[{"from":"g4","to":"f3","color":"red"},{"from":"g2","to":"f3","color":"green"}]$j$::jsonb), '{0,move_marks}', $j${"final":{"pagini":[{"arrows":[{"from":"g4","to":"f3","color":"red"},{"from":"g2","to":"f3","color":"green"}]},{"arrows":[{"from":"g7","to":"g5","color":"red"},{"from":"h4","to":"g3","color":"green"}]},{"arrows":[{"from":"b4","to":"c3","color":"red"},{"from":"b2","to":"c3","color":"green"},{"from":"a1","to":"b1","color":"green"},{"from":"b1","to":"b7","color":"green"}]}]}}$j$::jsonb), '{0,final_text}', to_jsonb($j$Prezenta noastra din centru este cea care ne confera un avantaj de +1 conform Stockfish.

Adversarul schimbă de obicei pe f3 (Nxf3), incercand sa ne provoace dama sa recaptureze, ca apoi sa captureze pionul de pe d4.

Acceptam faptul ca pionii din fata regelui ni se vor dubla si capturam cu pionul g, pastrand apararea pe campul d4, ca să apere pionul de pe d4. 

Exista sansa ca negrul sa ne atace din nou nebunul cu g5. Nu ne sfiim sa ne retragem din nou pe g3. Integritatea regelui negru a avut deja de suferit dupa aceste doua impingeri de pioni. 

Daca Nxc3 se intampla in orice moment, vom fi foarte multumiti sa captura cu pionul b si sa deschidem coloana b pentru tura aflata in colt.

(Ilustreaza Txb7 ca mutare ipotetica dupa Nxc3 - pe asta nu ai reprezentat-o)$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->0->>'nume' = $j$Dacă adversarul joacă 7…Cf6$j$ and variante->0->'final_arrows' = $j$[{"to":"f3","from":"g4","color":"red"},{"to":"f3","from":"g2","color":"green"},{"to":"g5","from":"g7","color":"red"},{"to":"g3","from":"h4","color":"green"},{"to":"b1","from":"a1","color":"green"}]$j$::jsonb and variante->0->>'final_text' = $j$Prezenta noastra din centru este cea care ne confera un avantaj de +1 conform Stockfish.

Adversarul schimbă de obicei pe f3 (Nxf3), incercand sa ne provoace dama sa recaptureze, ca apoi sa captureze pionul de pe d4.

Acceptam faptul ca pionii din fata regelui ni se vor dubla si capturam cu pionul g, pastrand apararea pe campul d4, ca să apere pionul de pe d4. 

Exista sansa ca negrul sa ne atace din nou nebunul cu g5. Nu ne sfiim sa ne retragem din nou pe g3. Integritatea regelui negru a avut deja de suferit dupa aceste doua impingeri de pioni. 

Daca Nxc3 se intampla in orice moment, vom fi foarte multumiti sa captura cu pionul b si sa deschidem coloana b pentru tura aflata in colt.

(Ilustreaza Txb7 ca mutare ipotetica dupa Nxc3 - pe asta nu ai reprezentat-o)$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 7…Cf6 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…Nxc3+
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{1,final_arrows}', $j$[{"from":"g4","to":"h5","color":"red"},{"from":"e4","to":"e5","color":"green"},{"from":"d6","to":"e5","color":"red"},{"from":"c1","to":"a3","color":"green"}]$j$::jsonb), '{1,move_marks}', $j${"final":{"squares":["f7"],"pagini":[{"arrows":[{"from":"g4","to":"h5","color":"red"},{"from":"e4","to":"e5","color":"green"},{"from":"d6","to":"e5","color":"red"},{"from":"c1","to":"a3","color":"green"}],"squares":["f7"]},{"arrows":[{"from":"g4","to":"f3","color":"red"},{"from":"d1","to":"f3","color":"green"},{"from":"c1","to":"g5","color":"green"}],"squares":["f7"]}]}}$j$::jsonb), '{1,final_text}', to_jsonb($j$Avem perechea de nebuni şi un centru mare, iar negrul este fortat sa ia o decizie.

Dacă nebunul se retrage pe h5, împingem e5: pionul atacă calul de pe f6 şi deschide centrul. După ce negrul raspunde cu dxe5, aducem nebunul pe a3, de unde controlează diagonala a3-f8, iar regelui negru ii va fi blocata rocada. 
Dacă nebunul ia calul (Nxf3), luăm înapoi cu dama şi continuăm cu Ng5.

(Ilustreaza dxe5 pentru negru si Ng5 pentru nebunul nostru).$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->1->>'nume' = $j$Dacă adversarul joacă 7…Nxc3+$j$ and variante->1->'final_arrows' = $j$[{"to":"h5","from":"g4","color":"red"},{"to":"e5","from":"e4","color":"green"},{"to":"a3","from":"c1","color":"green"},{"to":"f3","from":"g4","color":"red"},{"to":"f3","from":"d1","color":"green"}]$j$::jsonb and variante->1->>'final_text' = $j$Avem perechea de nebuni şi un centru mare, iar negrul este fortat sa ia o decizie.

Dacă nebunul se retrage pe h5, împingem e5: pionul atacă calul de pe f6 şi deschide centrul. După ce negrul raspunde cu dxe5, aducem nebunul pe a3, de unde controlează diagonala a3-f8, iar regelui negru ii va fi blocata rocada. 
Dacă nebunul ia calul (Nxf3), luăm înapoi cu dama şi continuăm cu Ng5.

(Ilustreaza dxe5 pentru negru si Ng5 pentru nebunul nostru).$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 7…Nxc3+ · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 6…Nb6
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{3,final_arrows}', $j$[{"from":"f6","to":"g4","color":"red"},{"from":"h3","to":"g4","color":"green"},{"from":"h5","to":"g4","color":"red"},{"from":"h5","to":"g6","color":"red"}]$j$::jsonb), '{3,move_marks}', $j${"final":{"pagini":[{"arrows":[{"from":"f6","to":"g4","color":"red"},{"from":"h3","to":"g4","color":"green"},{"from":"h5","to":"g4","color":"red"},{"from":"h5","to":"g6","color":"red"}]},{"arrows":[{"from":"e3","to":"g5","color":"green"},{"from":"h7","to":"h6","color":"red"},{"from":"g5","to":"h4","color":"green"},{"from":"f1","to":"e1","color":"green"}]}]}}$j$::jsonb), '{3,final_text}', to_jsonb($j$Pionul de pe g4 alungă nebunul de pe h5. Dacă adversarul îl sacrifică pe calul lui (Cxg4 hxg4 Nxg4), primeşte doar doi pioni pentru o piesă.

Cel mai bine nebunul se retrage pe g6. Atunci Ng5 leagă calul de pe f6 de damă. După h6, nebunul se retrage pe h4 şi păstrează legătura, iar tura vine pe e1, în spatele pionului de pe e4.$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->3->>'nume' = $j$Dacă adversarul joacă 6…Nb6$j$ and variante->3->'final_arrows' = $j$[{"to":"g6","from":"h5","color":"red"},{"to":"g5","from":"e3","color":"green"},{"to":"h6","from":"h7","color":"red"},{"to":"h4","from":"g5","color":"green"},{"to":"e1","from":"f1","color":"green"}]$j$::jsonb and variante->3->>'final_text' = $j$Pionul de pe g4 alungă nebunul de pe h5. Dacă adversarul îl sacrifică pe calul lui (Cxg4 hxg4 Nxg4), primeşte doar doi pioni pentru o piesă.

Cel mai bine nebunul se retrage pe g6. Atunci Ng5 leagă calul de pe f6 de damă. După h6, nebunul se retrage pe h4 şi păstrează legătura, iar tura vine pe e1, în spatele pionului de pe e4.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 6…Nb6 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…h6
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{4,final_arrows}', $j$[{"to":"e4","from":"f6","color":"red"},{"to":"e6","from":"e5","color":"green"},{"to":"e5","from":"d6","color":"red"},{"to":"e5","from":"f3","color":"green"},{"to":"e2","from":"d1","color":"green"},{"from":"e6","to":"f7","color":"green"}]$j$::jsonb), '{4,move_marks}', $j${"14":{"arrows":[{"to":"g5","from":"c1","color":"green"},{"to":"g5","from":"f3","color":"green"}]}}$j$::jsonb), '{4,final_text}', to_jsonb($j$Pionul de pe e5 atacă calul de pe f6, care trebuie să plece.

Cel mai bine calul sare pe e4. Răspundem cu e6: pionul ameninţă să ia pe f7, iar dacă adversarul face rocada, luăm cu şah (exf7+). Dacă adversarul ia pionul de pe e5 (dxe5), luăm înapoi cu calul, care ajunge în centru. Dacă se retrage pe h7, aducem dama pe e2 şi tura pe d1.$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->4->>'nume' = $j$Dacă adversarul joacă 7…h6$j$ and variante->4->'final_arrows' = $j$[{"to":"e4","from":"f6","color":"red"},{"to":"e6","from":"e5","color":"green"},{"to":"e5","from":"d6","color":"red"},{"to":"e5","from":"f3","color":"green"},{"to":"e2","from":"d1","color":"green"}]$j$::jsonb and variante->4->>'final_text' = $j$Pionul de pe e5 atacă calul de pe f6, care trebuie să plece.

Cel mai bine calul sare pe e4. Răspundem cu e6: pionul ameninţă să ia pe f7, iar dacă adversarul face rocada, luăm cu şah (exf7+). Dacă adversarul ia pionul de pe e5 (dxe5), luăm înapoi cu calul, care ajunge în centru. Dacă se retrage pe h7, aducem dama pe e2 şi tura pe d1.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 7…h6 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…Cf6
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{5,final_arrows}', $j$[{"to":"c6","from":"b7","color":"red"},{"to":"f3","from":"f2","color":"green"},{"to":"d4","from":"e3","color":"green"},{"to":"a4","from":"c3","color":"green"},{"to":"c7","from":"c6","color":"green"},{"from":"a8","to":"b8","color":"red"}]$j$::jsonb), '{5,move_marks}', $j${}$j$::jsonb), '{5,final_text}', to_jsonb($j$Am luat pionul de pe c5 în trecere (dxc6). Dacă adversarul nu-l ia înapoi, de exemplu cu Tb8, împingem pionul pe c7, unde atacă în acelaşi timp dama şi tura.

Cel mai bine ia înapoi cu pionul b (bxc6). Urmează f3, care alungă nebunul de pe g4, apoi schimbăm nebunii pe e6 şi pe d4, iar calul vine pe a4, cu ochii pe câmpul c5. Pionii adversarului rămân împrăştiaţi şi greu de apărat.$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->5->>'nume' = $j$Dacă adversarul joacă 7…Cf6$j$ and variante->5->'final_arrows' = $j$[{"to":"c6","from":"b7","color":"red"},{"to":"f3","from":"f2","color":"green"},{"to":"d4","from":"e3","color":"green"},{"to":"a4","from":"c3","color":"green"},{"to":"c7","from":"c6","color":"green"}]$j$::jsonb and variante->5->>'final_text' = $j$Am luat pionul de pe c5 în trecere (dxc6). Dacă adversarul nu-l ia înapoi, de exemplu cu Tb8, împingem pionul pe c7, unde atacă în acelaşi timp dama şi tura.

Cel mai bine ia înapoi cu pionul b (bxc6). Urmează f3, care alungă nebunul de pe g4, apoi schimbăm nebunii pe e6 şi pe d4, iar calul vine pe a4, cu ochii pe câmpul c5. Pionii adversarului rămân împrăştiaţi şi greu de apărat.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 7…Cf6 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…Cge7
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{6,final_arrows}', $j$[{"to":"f7","from":"f8","color":"red"},{"to":"f7","from":"c4","color":"green"},{"to":"e3","from":"c1","color":"green"},{"to":"d8","from":"f7","color":"green"},{"from":"g8","to":"h7","color":"red"},{"from":"d6","to":"d5","color":"red"}]$j$::jsonb), '{6,move_marks}', $j${"14":{"squares":["f7"]},"final":{"squares":["g8"]}}$j$::jsonb), '{6,final_text}', to_jsonb($j$Calul de pe f7 atacă dama de pe d8 şi pionul de pe h6, iar nebunul de pe c4 îl apără.

Cel mai bine adversarul ia calul cu tura (Txf7). Luăm înapoi cu nebunul, cu şah (Nxf7+): am câştigat o calitate şi un pion. După Rh7, aducem nebunul de pe c1 pe e3, iar cel de pe f7 se întoarce pe c4. Dacă adversarul nu ia calul, câştigăm şi mai mult: după d5, de exemplu, luăm dama (Cxd8).$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->6->>'nume' = $j$Dacă adversarul joacă 7…Cge7$j$ and variante->6->'final_arrows' = $j$[{"to":"f7","from":"f8","color":"red"},{"to":"f7","from":"c4","color":"green"},{"to":"e3","from":"c1","color":"green"},{"to":"d8","from":"f7","color":"green"}]$j$::jsonb and variante->6->>'final_text' = $j$Calul de pe f7 atacă dama de pe d8 şi pionul de pe h6, iar nebunul de pe c4 îl apără.

Cel mai bine adversarul ia calul cu tura (Txf7). Luăm înapoi cu nebunul, cu şah (Nxf7+): am câştigat o calitate şi un pion. După Rh7, aducem nebunul de pe c1 pe e3, iar cel de pe f7 se întoarce pe c4. Dacă adversarul nu ia calul, câştigăm şi mai mult: după d5, de exemplu, luăm dama (Cxd8).$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 7…Cge7 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 8…Cge7
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{8,final_arrows}', $j$[{"from":"d8","to":"c8","color":"red"},{"from":"g4","to":"f3","color":"green"},{"from":"f3","to":"f7","color":"green"}]$j$::jsonb), '{8,move_marks}', $j${"final":{"pagini":[{"arrows":[{"from":"d8","to":"c8","color":"red"},{"from":"g4","to":"f3","color":"green"},{"from":"f3","to":"f7","color":"green"}]},{"arrows":[{"from":"c8","to":"f8","color":"red"},{"from":"d4","to":"d5","color":"green"},{"from":"c8","to":"e8","color":"red"},{"from":"f3","to":"e6","color":"green"}]}]}}$j$::jsonb), '{8,final_text}', to_jsonb($j$Am recuperat nebunul şi avem un pion în plus. Regele adversarului stă pe g8, iar tura de pe h8 e închisă şi nu poate intra în joc.

Dacă adversarul propune schimbul damelor cu Dc8, ne retragem dama pe f3: de acolo ameninţă mat pe f7 (Df7#), aşa că adversarul trebuie să apere cu Df8. Împingem atunci d5 şi alungăm calul de pe c6. Dacă dama lui merge pe e8, De6+ dă şah.$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->8->>'nume' = $j$Dacă adversarul joacă 8…Cge7$j$ and variante->8->'final_arrows' = $j$[{"to":"c8","from":"d8","color":"red"},{"to":"f3","from":"g4","color":"green"},{"to":"f7","from":"f3","color":"green"},{"to":"f8","from":"c8","color":"red"},{"to":"d5","from":"d4","color":"green"}]$j$::jsonb and variante->8->>'final_text' = $j$Am recuperat nebunul şi avem un pion în plus. Regele adversarului stă pe g8, iar tura de pe h8 e închisă şi nu poate intra în joc.

Dacă adversarul propune schimbul damelor cu Dc8, ne retragem dama pe f3: de acolo ameninţă mat pe f7 (Df7#), aşa că adversarul trebuie să apere cu Df8. Împingem atunci d5 şi alungăm calul de pe c6. Dacă dama lui merge pe e8, De6+ dă şah.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 8…Cge7 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 8…Nxf3
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{9,final_arrows}', $j$[{"from":"b1","to":"b7","color":"green"},{"from":"a8","to":"c8","color":"red"},{"from":"g8","to":"e7","color":"red"},{"from":"a8","to":"b8","color":"red"},{"from":"e3","to":"a7","color":"green"}]$j$::jsonb), '{9,move_marks}', $j${"16":{"squares":["f7"]},"final":{"pagini":[{"arrows":[{"from":"b1","to":"b7","color":"green"},{"from":"a8","to":"c8","color":"red"},{"from":"g8","to":"e7","color":"red"},{"from":"a8","to":"b8","color":"red"},{"from":"e3","to":"a7","color":"green"}]},{"arrows":[{"from":"h2","to":"h3","color":"green"},{"from":"c4","to":"b5","color":"green"}]}]}}$j$::jsonb), '{9,final_text}', to_jsonb($j$Am dat doi pioni, dar avem perechea de nebuni, iar tura de pe b1 atacă pionul de pe b7.

Adversarul nu-l poate apăra comod: după Tc8 sau Cge7, luăm pionul (Txb7) şi recuperăm unul dintre pioni. Dacă îl apără cu Tb8, luăm în schimb pionul de pe a7 cu nebunul (Nxa7). Urmează h3, ca regele nostru să aibă un câmp de scăpare, şi Nb5, care atacă calul de pe c6.$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->9->>'nume' = $j$Dacă adversarul joacă 8…Nxf3$j$ and variante->9->'final_arrows' = $j$[{"to":"b7","from":"b1","color":"green"},{"to":"c8","from":"a8","color":"red"},{"to":"a7","from":"e3","color":"green"},{"to":"h3","from":"h2","color":"green"},{"to":"b5","from":"c4","color":"green"}]$j$::jsonb and variante->9->>'final_text' = $j$Am dat doi pioni, dar avem perechea de nebuni, iar tura de pe b1 atacă pionul de pe b7.

Adversarul nu-l poate apăra comod: după Tc8 sau Cge7, luăm pionul (Txb7) şi recuperăm unul dintre pioni. Dacă îl apără cu Tb8, luăm în schimb pionul de pe a7 cu nebunul (Nxa7). Urmează h3, ca regele nostru să aibă un câmp de scăpare, şi Nb5, care atacă calul de pe c6.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 8…Nxf3 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 9…De7
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{12,final_arrows}', $j$[{"to":"e4","from":"f6","color":"red"},{"to":"d5","from":"c3","color":"green"},{"to":"e2","from":"d1","color":"green"},{"to":"f4","from":"d5","color":"green"},{"from":"f6","to":"g4","color":"red"},{"from":"h3","to":"g4","color":"green"}]$j$::jsonb), '{12,move_marks}', $j${"18":{"squares":["e4"]}}$j$::jsonb), '{12,final_text}', to_jsonb($j$Pionul de pe e5 atacă calul de pe f6.

Cel mai bine calul sare pe e4. Răspundem cu Cd5: calul nostru atacă dama de pe e7 şi nebunul de pe b6. După ce dama se retrage, aducem dama noastră pe e2 şi calul pe f4. Dacă adversarul sacrifică pe g4 (Cxg4 hxg4), primeşte doar un pion pentru cal.$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->12->>'nume' = $j$Dacă adversarul joacă 9…De7$j$ and variante->12->'final_arrows' = $j$[{"to":"e4","from":"f6","color":"red"},{"to":"d5","from":"c3","color":"green"},{"to":"e2","from":"d1","color":"green"},{"to":"f4","from":"d5","color":"green"}]$j$::jsonb and variante->12->>'final_text' = $j$Pionul de pe e5 atacă calul de pe f6.

Cel mai bine calul sare pe e4. Răspundem cu Cd5: calul nostru atacă dama de pe e7 şi nebunul de pe b6. După ce dama se retrage, aducem dama noastră pe e2 şi calul pe f4. Dacă adversarul sacrifică pe g4 (Cxg4 hxg4), primeşte doar un pion pentru cal.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 9…De7 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 5…Nb6
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{13,final_arrows}', $j$[{"to":"e7","from":"d8","color":"red"},{"to":"d5","from":"f7","color":"green"},{"to":"d2","from":"b1","color":"green"},{"to":"g1","from":"e1","color":"green"},{"from":"c8","to":"g4","color":"red"},{"from":"c1","to":"g5","color":"green"}]$j$::jsonb), '{13,move_marks}', $j${}$j$::jsonb), '{13,final_text}', to_jsonb($j$Avem un pion în plus, damele au dispărut, iar regele adversarului nu mai poate face rocada.

Dacă regele vine pe e7 şi atacă nebunul, îl retragem pe d5, în centru. Apoi scoatem calul de pe b1 pe d2 şi facem rocada. Dacă nebunul adversarului vine pe g4, Ng5+ dă şah. Fără dame, pionul în plus contează mult.$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->13->>'nume' = $j$Dacă adversarul joacă 5…Nb6$j$ and variante->13->'final_arrows' = $j$[{"to":"e7","from":"d8","color":"red"},{"to":"d5","from":"f7","color":"green"},{"to":"d2","from":"b1","color":"green"},{"to":"g1","from":"e1","color":"green"}]$j$::jsonb and variante->13->>'final_text' = $j$Avem un pion în plus, damele au dispărut, iar regele adversarului nu mai poate face rocada.

Dacă regele vine pe e7 şi atacă nebunul, îl retragem pe d5, în centru. Apoi scoatem calul de pe b1 pe d2 şi facem rocada. Dacă nebunul adversarului vine pe g4, Ng5+ dă şah. Fără dame, pionul în plus contează mult.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 5…Nb6 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 6…Cxe5
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{14,final_arrows}', $j$[{"to":"d8","from":"e7","color":"red"},{"to":"a4","from":"a2","color":"green"},{"to":"f3","from":"f2","color":"green"},{"to":"d2","from":"b1","color":"green"},{"to":"h4","from":"h2","color":"green"},{"from":"a4","to":"a5","color":"green"}]$j$::jsonb), '{14,move_marks}', $j${}$j$::jsonb), '{14,final_text}', to_jsonb($j$Am luat dama cu şah. Adversarul trebuie să ia înapoi cu regele (Rxd8); dacă ia nebunul de pe f7, rămânem cu dama în plus.

După Rxd8 avem un pion în plus, iar regele lui nu mai poate face rocada. Împingem a4, care ameninţă a5 şi alungarea nebunului de pe b6, apoi f3, care apără pionul de pe e4. Scoatem calul pe d2 şi câştigăm spaţiu cu h4.$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->14->>'nume' = $j$Dacă adversarul joacă 6…Cxe5$j$ and variante->14->'final_arrows' = $j$[{"to":"d8","from":"e7","color":"red"},{"to":"a4","from":"a2","color":"green"},{"to":"f3","from":"f2","color":"green"},{"to":"d2","from":"b1","color":"green"},{"to":"h4","from":"h2","color":"green"}]$j$::jsonb and variante->14->>'final_text' = $j$Am luat dama cu şah. Adversarul trebuie să ia înapoi cu regele (Rxd8); dacă ia nebunul de pe f7, rămânem cu dama în plus.

După Rxd8 avem un pion în plus, iar regele lui nu mai poate face rocada. Împingem a4, care ameninţă a5 şi alungarea nebunului de pe b6, apoi f3, care apără pionul de pe e4. Scoatem calul pe d2 şi câştigăm spaţiu cu h4.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 6…Cxe5 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 6…Ng4
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{15,final_arrows}', $j$[{"from":"g4","to":"f3","color":"red"},{"from":"e2","to":"f3","color":"green"},{"from":"g8","to":"f6","color":"red"},{"from":"c1","to":"g5","color":"green"},{"from":"f1","to":"d1","color":"green"}]$j$::jsonb), '{15,move_marks}', $j${"final":{"control":["f6"],"pagini":[{"arrows":[{"from":"g4","to":"f3","color":"red"},{"from":"e2","to":"f3","color":"green"},{"from":"g8","to":"f6","color":"red"},{"from":"c1","to":"g5","color":"green"},{"from":"f1","to":"d1","color":"green"}],"control":["f6"]},{"arrows":[{"from":"g4","to":"e6","color":"red"},{"from":"e2","to":"b5","color":"green"}],"control":["f6"]}]}}$j$::jsonb), '{15,final_text}', to_jsonb($j$Pionul de pe d6 al adversarului a rămas singur: niciun pion nu-l mai poate apăra.

Dacă adversarul schimbă pe f3, luăm înapoi cu nebunul (Nxf3). După Cf6, nebunul de pe c1 vine pe g5 şi pune presiune pe calul de pe f6, iar tura de pe f1 trece pe d1, în faţa pionului slab. Dacă nebunul adversarului se retrage pe e6, Nb5+ dă şah.$j$::text))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->15->>'nume' = $j$Dacă adversarul joacă 6…Ng4$j$ and variante->15->'final_arrows' = $j$[{"to":"f3","from":"g4","color":"red"},{"to":"f3","from":"e2","color":"green"},{"to":"g5","from":"c1","color":"green"},{"to":"d1","from":"f1","color":"green"}]$j$::jsonb and variante->15->>'final_text' = $j$Pionul de pe d6 al adversarului a rămas singur: niciun pion nu-l mai poate apăra.

Dacă adversarul schimbă pe f3, luăm înapoi cu nebunul (Nxf3). După Cf6, nebunul de pe c1 vine pe g5 şi pune presiune pe calul de pe f6, iar tura de pe f1 trece pe d1, în faţa pionului slab. Dacă nebunul adversarului se retrage pe e6, Nb5+ dă şah.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 6…Ng4 · Giuoco Piano cu 4…d6$j$; end if;

  -- Giuoco Pianissimo (vs Nc5, cu d3) / Dacă adversarul joacă 6…Ng4
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{1,final_arrows}', $j$[{"to":"g3","from":"f1","color":"green"},{"to":"f3","from":"h5","color":"red"},{"to":"f3","from":"d1","color":"green"},{"to":"a4","from":"a2","color":"green"},{"to":"a5","from":"a4","color":"green"},{"from":"g2","to":"g4","color":"green"}]$j$::jsonb), '{1,move_marks}', $j${}$j$::jsonb), '{1,final_text}', to_jsonb($j$Calul de pe f1 merge pe g3, de unde atacă nebunul de pe h5: adversarul trebuie să-l retragă pe g6 sau să-l schimbe pe f3. Dacă îl schimbă, luăm înapoi cu dama (Dxf3) şi avem perechea de nebuni.

Pe flancul damei împingem a4 şi apoi a5, ca să câştigăm spaţiu. Dacă vrem să grăbim lucrurile, g4 alungă nebunul şi mai repede.$j$::text))
   where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and variante->1->>'nume' = $j$Dacă adversarul joacă 6…Ng4$j$ and variante->1->'final_arrows' = $j$[{"to":"g3","from":"f1","color":"green"},{"to":"f3","from":"h5","color":"red"},{"to":"f3","from":"d1","color":"green"},{"to":"a4","from":"a2","color":"green"},{"to":"a5","from":"a4","color":"green"}]$j$::jsonb and variante->1->>'final_text' = $j$Calul de pe f1 merge pe g3, de unde atacă nebunul de pe h5: adversarul trebuie să-l retragă pe g6 sau să-l schimbe pe f3. Dacă îl schimbă, luăm înapoi cu dama (Dxf3) şi avem perechea de nebuni.

Pe flancul damei împingem a4 şi apoi a5, ca să câştigăm spaţiu. Dacă vrem să grăbim lucrurile, g4 alungă nebunul şi mai repede.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 6…Ng4 · Giuoco Pianissimo (vs Nc5, cu d3)$j$; end if;

  -- Giuoco Pianissimo (vs Nc5, cu d3) / Dacă adversarul joacă 7…Ng4
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{2,final_arrows}', $j$[{"from":"g4","to":"f3","color":"red"},{"from":"d1","to":"f3","color":"green"},{"from":"a5","to":"a4","color":"red"},{"from":"b3","to":"c2","color":"green"}]$j$::jsonb), '{2,move_marks}', $j${"20":{"arrows":[{"to":"a4","from":"a5","color":"red"}]},"final":{"pagini":[{"arrows":[{"from":"g4","to":"f3","color":"red"},{"from":"d1","to":"f3","color":"green"},{"from":"a5","to":"a4","color":"red"},{"from":"b3","to":"c2","color":"green"}]},{"arrows":[{"from":"a5","to":"a4","color":"red"},{"from":"h3","to":"g4","color":"green"},{"from":"a4","to":"b3","color":"red"},{"from":"c1","to":"g5","color":"green"}]}]}}$j$::jsonb), '{2,final_text}', to_jsonb($j$Pionul de pe h3 atacă nebunul de pe g4.

Dacă nebunul ia calul (Nxf3), luăm înapoi cu dama şi avem perechea de nebuni. Când pionul adversarului vine pe a4 şi ne atacă nebunul de pe b3, îl retragem pe c2. Dacă adversarul împinge a4 chiar acum, luăm noi nebunul de pe g4 (hxg4), iar după axb3 nebunul de pe c1 vine pe g5 şi leagă calul de pe f6.$j$::text))
   where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and variante->2->>'nume' = $j$Dacă adversarul joacă 7…Ng4$j$ and variante->2->'final_arrows' = $j$[{"to":"f3","from":"g4","color":"red"},{"to":"f3","from":"d1","color":"green"},{"to":"a4","from":"a5","color":"red"},{"to":"c2","from":"b3","color":"green"},{"to":"g4","from":"h3","color":"green"}]$j$::jsonb and variante->2->>'final_text' = $j$Pionul de pe h3 atacă nebunul de pe g4.

Dacă nebunul ia calul (Nxf3), luăm înapoi cu dama şi avem perechea de nebuni. Când pionul adversarului vine pe a4 şi ne atacă nebunul de pe b3, îl retragem pe c2. Dacă adversarul împinge a4 chiar acum, luăm noi nebunul de pe g4 (hxg4), iar după axb3 nebunul de pe c1 vine pe g5 şi leagă calul de pe f6.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 7…Ng4 · Giuoco Pianissimo (vs Nc5, cu d3)$j$; end if;

  -- Apărarea Ungară (vs Ne7) / Dacă adversarul joacă 7…Ng4
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{0,final_arrows}', $j$[{"to":"g3","from":"f1","color":"green"},{"to":"g6","from":"h5","color":"red"},{"to":"h4","from":"f3","color":"green"},{"to":"a5","from":"c6","color":"red"},{"to":"c2","from":"b3","color":"green"},{"from":"a2","to":"a4","color":"green"}]$j$::jsonb), '{0,move_marks}', $j${"18":{"arrows":[{"to":"b5","from":"b7","color":"red"}]}}$j$::jsonb), '{0,final_text}', to_jsonb($j$Calul de pe f1 vine pe g3 şi atacă nebunul de pe h5, care se retrage de obicei pe g6. Calul de pe f3 poate sări apoi pe h4, ca să schimbe nebunul acela.

Dacă adversarul vrea să ne schimbe nebunul cu Ca5, îl retragem pe c2. Pionii lui de pe a6 şi b5 pot deveni ţintă: a4 îi atacă.$j$::text))
   where id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed' and variante->0->>'nume' = $j$Dacă adversarul joacă 7…Ng4$j$ and variante->0->'final_arrows' = $j$[{"to":"g3","from":"f1","color":"green"},{"to":"g6","from":"h5","color":"red"},{"to":"h4","from":"f3","color":"green"},{"to":"a5","from":"c6","color":"red"},{"to":"c2","from":"b3","color":"green"}]$j$::jsonb and variante->0->>'final_text' = $j$Calul de pe f1 vine pe g3 şi atacă nebunul de pe h5, care se retrage de obicei pe g6. Calul de pe f3 poate sări apoi pe h4, ca să schimbe nebunul acela.

Dacă adversarul vrea să ne schimbe nebunul cu Ca5, îl retragem pe c2. Pionii lui de pe a6 şi b5 pot deveni ţintă: a4 îi atacă.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 7…Ng4 · Apărarea Ungară (vs Ne7)$j$; end if;

  -- Apărarea celor doi cai (varianta liniştită cu d3) / principală
  update middlegame_plans set final_arrows = $j$[{"to":"a7","from":"e3","color":"green"},{"to":"a7","from":"a8","color":"red"},{"to":"e3","from":"e2","color":"green"},{"to":"d4","from":"d3","color":"green"},{"to":"g3","from":"f1","color":"green"},{"from":"a7","to":"e3","color":"red"}]$j$::jsonb, move_marks = $j${}$j$::jsonb, final_text = $j$Poziţia e echilibrată, cu pionii din centru blocaţi pe e4 şi e5.

Schimbăm nebunii pe a7 (Nxa7 Txa7), iar dama vine pe e3. Pregătim apoi d4, ca să deschidem centrul, iar calul de pe f1 poate merge pe g3. Dacă adversarul schimbă el nebunii (Nxe3), luăm înapoi cu dama.$j$
   where id = 'fc1594f9-4e18-4436-88fe-a9a0d2b2e2f4' and final_arrows = $j$[{"to":"a7","from":"e3","color":"green"},{"to":"a7","from":"a8","color":"red"},{"to":"e3","from":"e2","color":"green"},{"to":"d4","from":"d3","color":"green"},{"to":"g3","from":"f1","color":"green"}]$j$::jsonb and final_text = $j$Poziţia e echilibrată, cu pionii din centru blocaţi pe e4 şi e5.

Schimbăm nebunii pe a7 (Nxa7 Txa7), iar dama vine pe e3. Pregătim apoi d4, ca să deschidem centrul, iar calul de pe f1 poate merge pe g3. Dacă adversarul schimbă el nebunii (Nxe3), luăm înapoi cu dama.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$principală · Apărarea celor doi cai (varianta liniştită cu d3)$j$; end if;

  -- Apărarea celor doi cai (varianta liniştită cu d3) / Dacă adversarul joacă 4…h6
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{0,final_arrows}', $j$[{"from":"a4","to":"a5","color":"green"},{"from":"a7","to":"a5","color":"red"},{"from":"a7","to":"a6","color":"red"},{"from":"b4","to":"b5","color":"green"}]$j$::jsonb), '{0,move_marks}', $j${"8":{"arrows":[{"to":"g5","from":"f3","color":"green"},{"to":"g5","from":"c1","color":"green"}]},"final":{"pagini":[{"arrows":[{"from":"a4","to":"a5","color":"green"},{"from":"a7","to":"a5","color":"red"},{"from":"a7","to":"a6","color":"red"},{"from":"b4","to":"b5","color":"green"}]},{"arrows":[{"from":"b1","to":"d2","color":"green"},{"from":"f1","to":"e1","color":"green"},{"from":"d3","to":"d4","color":"green"}]}]}}$j$::jsonb), '{0,final_text}', to_jsonb($j$Avem spaţiu pe flancul damei, cu pionii pe a4 şi b4, iar pionul de pe a4 ameninţă să meargă pe a5 şi să alunge nebunul de pe b6.

De aceea adversarul joacă de obicei a5 sau a6. După a5, împingem b5 şi alungăm calul de pe c6. Apoi scoatem calul pe d2, tura vine pe e1 şi, la momentul potrivit, împingem d4.$j$::text))
   where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and variante->0->>'nume' = $j$Dacă adversarul joacă 4…h6$j$ and variante->0->'final_arrows' = $j$[{"to":"a5","from":"a7","color":"red"},{"to":"b5","from":"b4","color":"green"},{"to":"d2","from":"b1","color":"green"},{"to":"e1","from":"f1","color":"green"},{"to":"d4","from":"d3","color":"green"}]$j$::jsonb and variante->0->>'final_text' = $j$Avem spaţiu pe flancul damei, cu pionii pe a4 şi b4, iar pionul de pe a4 ameninţă să meargă pe a5 şi să alunge nebunul de pe b6.

De aceea adversarul joacă de obicei a5 sau a6. După a5, împingem b5 şi alungăm calul de pe c6. Apoi scoatem calul pe d2, tura vine pe e1 şi, la momentul potrivit, împingem d4.$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 4…h6 · Apărarea celor doi cai (varianta liniştită cu d3)$j$; end if;

  -- Apărarea celor doi cai (varianta liniştită cu d3) / Dacă adversarul joacă 4…d5
  update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(variante, '{1,final_arrows}', $j$[{"from":"d8","to":"d6","color":"red"},{"from":"c4","to":"b5","color":"green"},{"from":"b1","to":"d2","color":"green"},{"from":"d2","to":"e4","color":"green"}]$j$::jsonb), '{1,move_marks}', $j${"final":{"squares":["e5"],"pagini":[{"arrows":[{"from":"d8","to":"d6","color":"red"},{"from":"c4","to":"b5","color":"green"},{"from":"b1","to":"d2","color":"green"},{"from":"d2","to":"e4","color":"green"}],"squares":["e5"]},{"arrows":[{"from":"f8","to":"e7","color":"red"},{"from":"g2","to":"g4","color":"green"},{"from":"f3","to":"e5","color":"green"},{"from":"c6","to":"e5","color":"red"},{"from":"e1","to":"e5","color":"green"}],"squares":["e5"]}]}}$j$::jsonb), '{1,final_text}', to_jsonb($j$Noi am făcut rocada, adversarul încă nu, iar pionul lui de pe e5 e atacat de calul de pe f3.

Dacă dama adversarului vine pe d6, Nb5 leagă calul de pe c6 de rege, iar după Cbd2 calul nostru sare pe e4 şi atacă dama.

---

Dacă nebunul de pe f8 iese pe e7, g4 alungă nebunul care ne lega calul, apoi luăm pionul de pe e5 (Cxe5 Cxe5 Txe5).$j$::text))
   where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and variante->1->>'nume' = $j$Dacă adversarul joacă 4…d5$j$ and variante->1->'final_arrows' = $j$[{"to":"d6","from":"d8","color":"red"},{"to":"b5","from":"c4","color":"green"},{"to":"d2","from":"b1","color":"green"},{"to":"e4","from":"d2","color":"green"},{"to":"g4","from":"g2","color":"green"}]$j$::jsonb and variante->1->>'final_text' = $j$Noi am făcut rocada, adversarul încă nu, iar pionul lui de pe e5 e atacat de calul de pe f3.

Dacă dama adversarului vine pe d6, Nb5 leagă calul de pe c6 de rege, iar după Cbd2 calul nostru sare pe e4 şi atacă dama. Dacă nebunul de pe f8 iese pe e7, g4 alungă nebunul care ne lega calul, apoi luăm pionul de pe e5 (Cxe5 Cxe5 Txe5).$j$;
  if not found then raise exception '214: s-a schimbat între timp: %', $j$Dacă adversarul joacă 4…d5 · Apărarea celor doi cai (varianta liniştită cu d3)$j$; end if;
end $$;
