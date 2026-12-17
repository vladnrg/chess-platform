-- Partida Italiană, finalurile: lotul 2 (Pianissimo, 3…h6, Ungară, Doi cai, Evans, 3…d6, Blackburne).
-- Finalurile spun concret ce urmează (ameninţarea, furculiţa, materialul câştigat) şi dau
-- 2–3 idei de continuare din liniile Stockfish (adâncime 20), cu săgeţi pentru fiecare mutare
-- numită: verde pentru noi, roşu pentru adversar (cerut pe 2026-12-17).
-- Se scrie doar unde textul vechi e încă acolo (altfel s-a editat între timp).
do $$
declare n int := 0;
begin

  -- Giuoco Pianissimo (vs Nc5, cu d3) · linia principală (middlegame_plans)
  update middlegame_plans set final_text = $t$Poziţia e echilibrată, cu pionii din centru blocaţi pe e4 şi e5. Într-o astfel de poziţie câştigă cine are planul mai bun.

Dacă adversarul schimbă nebunii pe c4 (Nxc4), luăm înapoi cu calul, care ajunge pe c4 şi ţinteşte pionii de pe a5 şi d6. Planul nostru: b4, care deschide jocul pe flancul damei, dama pe c2 şi, la momentul potrivit, d4.$t$, final_arrows = $t$[{"from":"e6","to":"c4","color":"red"},{"from":"e3","to":"c4","color":"green"},{"from":"b2","to":"b4","color":"green"},{"from":"d1","to":"c2","color":"green"},{"from":"d3","to":"d4","color":"green"}]$t$::jsonb
  where opening_line_id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and coalesce(final_text, '') = '';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · linia principală', $t$Giuoco Pianissimo (vs Nc5, cu d3)$t$; end if;
  n := n + 1;

  -- Giuoco Pianissimo (vs Nc5, cu d3) · Dacă adversarul joacă 5…h6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem spaţiu pe flancul damei, cu pionii pe a4 şi b4, iar adversarul n-a făcut încă rocada.

Dacă adversarul porneşte cu pionii pe flancul regelui (g5), răspundem în centru cu d4. Dacă face rocada, scoatem calul pe d2. Dacă vrea să schimbe nebunii cu Ne6, schimbăm noi pe e6 (Nxe6 fxe6), iar dama vine pe b3, cu ochii pe pionul de pe e6.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"g7","to":"g5","color":"red"},{"from":"d3","to":"d4","color":"green"},{"from":"b1","to":"d2","color":"green"},{"from":"c4","to":"e6","color":"green"},{"from":"d1","to":"b3","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and v->>'nume' = $t$Dacă adversarul joacă 5…h6$t$ and coalesce(v->>'final_text', '') = $t$Avem spaţiu pe flancul damei, cu pionii de pe a4 şi b4 împinşi. Planul e cel din varianta principală: Cbd2, Te1 şi calul spre f1 şi g3.$t$) e
  where id = '1c464ece-e18b-4514-891b-ba9911e98bcb';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Pianissimo (vs Nc5, cu d3)$t$, $t$Dacă adversarul joacă 5…h6$t$; end if;
  n := n + 1;

  -- Giuoco Pianissimo (vs Nc5, cu d3) · Dacă adversarul joacă 6…Ng4
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Calul de pe f1 merge pe g3, de unde atacă nebunul de pe h5: adversarul trebuie să-l retragă pe g6 sau să-l schimbe pe f3. Dacă îl schimbă, luăm înapoi cu dama (Dxf3) şi avem perechea de nebuni.

Pe flancul damei împingem a4 şi apoi a5, ca să câştigăm spaţiu. Dacă vrem să grăbim lucrurile, g4 alungă nebunul şi mai repede.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"f1","to":"g3","color":"green"},{"from":"h5","to":"f3","color":"red"},{"from":"d1","to":"f3","color":"green"},{"from":"a2","to":"a4","color":"green"},{"from":"a4","to":"a5","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and v->>'nume' = $t$Dacă adversarul joacă 6…Ng4$t$ and coalesce(v->>'final_text', '') = $t$Urmează Cg3: calul atacă nebunul de pe h5 şi îl obligă să plece sau să se schimbe. Apoi avem mână liberă pe ambele flancuri.$t$) e
  where id = '1c464ece-e18b-4514-891b-ba9911e98bcb';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Pianissimo (vs Nc5, cu d3)$t$, $t$Dacă adversarul joacă 6…Ng4$t$; end if;
  n := n + 1;

  -- Giuoco Pianissimo (vs Nc5, cu d3) · Dacă adversarul joacă 7…Ng4
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Pionul de pe h3 atacă nebunul de pe g4.

Dacă nebunul ia calul (Nxf3), luăm înapoi cu dama şi avem perechea de nebuni. Când pionul adversarului vine pe a4 şi ne atacă nebunul de pe b3, îl retragem pe c2. Dacă adversarul împinge a4 chiar acum, luăm noi nebunul de pe g4 (hxg4), iar după axb3 nebunul de pe c1 vine pe g5 şi leagă calul de pe f6.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"g4","to":"f3","color":"red"},{"from":"d1","to":"f3","color":"green"},{"from":"a5","to":"a4","color":"red"},{"from":"b3","to":"c2","color":"green"},{"from":"h3","to":"g4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and v->>'nume' = $t$Dacă adversarul joacă 7…Ng4$t$ and coalesce(v->>'final_text', '') = $t$Dacă nebunul ia calul, luăm înapoi cu dama şi avem perechea de nebuni. Dacă se retrage, urmează Cg3. La a4, nebunul nostru are retragere pe c2.$t$) e
  where id = '1c464ece-e18b-4514-891b-ba9911e98bcb';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Pianissimo (vs Nc5, cu d3)$t$, $t$Dacă adversarul joacă 7…Ng4$t$; end if;
  n := n + 1;

  -- Când adversarul joacă 3…h6 · linia principală (opening_lines)
  update opening_lines set final_text = $t$Am recuperat piesa, iar regele adversarului stă pe e8, fără pionul de pe f7 în faţă.

Luăm acum şi pionul de pe c3. Dacă adversarul propune schimbul damelor cu De7, îl luăm cu dama (Dxc3). Dacă joacă d6, care ne atacă dama, o mutăm cu şah pe h5 (Dh5+), iar regele lui pierde rocada. Tura vine pe e1, ca să deschidem centrul cât timp regele lui stă acolo.$t$, final_arrows = $t$[{"from":"d8","to":"e7","color":"red"},{"from":"c5","to":"c3","color":"green"},{"from":"d7","to":"d6","color":"red"},{"from":"c5","to":"h5","color":"green"},{"from":"f1","to":"e1","color":"green"}]$t$::jsonb
  where id = '2ca90312-d2db-404a-9601-5bc40173ea57' and coalesce(final_text, '') = $t$Planul: luăm pionul de pe c3 cu calul, aducem o tură pe coloana e sau d şi deschidem centrul cât timp regele lui stă pe e8. Un rege care nu mai poate face rocada rămâne ţinta noastră pentru tot restul partidei.$t$;
  if not found then raise exception 'Finalul s-a schimbat între timp: % · linia principală', $t$Când adversarul joacă 3…h6$t$; end if;
  n := n + 1;

  -- Când adversarul joacă 3…h6 · Dacă adversarul joacă 5…Cf6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Calul de pe e5 e legat de rege de tura de pe e1: nu se poate mişca fără să lase regele în şah. Cu f4 îl atacăm încă o dată.

Cel mai bine adversarul îşi aduce dama pe e7. După f4, calul lui ia nebunul de pe c4, iar noi luăm dama cu tura, cu şah (Txe7+). Am dat tura şi nebunul pentru damă, iar apoi luăm şi pionul de pe d4 cu dama. Dacă adversarul apără calul cu d6, f4 îl atacă oricum şi câştigăm o piesă pentru un pion.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"d8","to":"e7","color":"red"},{"from":"f2","to":"f4","color":"green"},{"from":"e5","to":"c4","color":"red"},{"from":"e1","to":"e7","color":"green"},{"from":"d1","to":"d4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '2ca90312-d2db-404a-9601-5bc40173ea57' and v->>'nume' = $t$Dacă adversarul joacă 5…Cf6$t$ and coalesce(v->>'final_text', '') = $t$Calul de pe e5 nu se poate mişca fără să lase regele în şah. Cu f4 îl atacăm încă o dată şi câştigăm o piesă.$t$) e
  where id = '2ca90312-d2db-404a-9601-5bc40173ea57';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Când adversarul joacă 3…h6$t$, $t$Dacă adversarul joacă 5…Cf6$t$; end if;
  n := n + 1;

  -- Când adversarul joacă 3…h6 · Dacă adversarul joacă 5…d6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Nebunul de pe f7 dă şah. Regele nu-l poate lua, fiindcă atunci dama noastră ia dama de pe d8.

Cel mai bine regele merge pe e7. Dama noastră se retrage pe c4, de unde apără nebunul. Materialul e egal, dar regele adversarului a rămas în centru, fără rocadă, iar noi scoatem calul pe c3 şi aducem tura pe e1.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"e8","to":"e7","color":"red"},{"from":"d4","to":"c4","color":"green"},{"from":"b1","to":"c3","color":"green"},{"from":"f1","to":"e1","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '2ca90312-d2db-404a-9601-5bc40173ea57' and v->>'nume' = $t$Dacă adversarul joacă 5…d6$t$ and coalesce(v->>'final_text', '') = $t$Am câştigat cel puţin un pion, iar regele adversarului a rămas fără rocadă. Dacă adversarul joacă Re7, răspundem cu Dc4.$t$) e
  where id = '2ca90312-d2db-404a-9601-5bc40173ea57';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Când adversarul joacă 3…h6$t$, $t$Dacă adversarul joacă 5…d6$t$; end if;
  n := n + 1;

  -- Când adversarul joacă 3…h6 · Dacă adversarul joacă 8…Rf8
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Materialul e egal, dar regele adversarului a pierdut rocada, iar tura de pe h8 e închisă.

Adversarul îşi aduce de obicei regele pe g8 şi apoi pe h7, ca să elibereze tura. Noi câştigăm spaţiu cu b4, iar nebunul de pe c1 vine pe b2, în spatele damei, pe diagonala lungă. Pionul h3 alungă nebunul de pe g4.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"f8","to":"g8","color":"red"},{"from":"b2","to":"b4","color":"green"},{"from":"c1","to":"b2","color":"green"},{"from":"h2","to":"h3","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '2ca90312-d2db-404a-9601-5bc40173ea57' and v->>'nume' = $t$Dacă adversarul joacă 8…Rf8$t$ and coalesce(v->>'final_text', '') = $t$Materialul e egal, dar regele adversarului a rămas fără rocadă pe f8, iar tura de pe h8 e închisă. Noi avem toate piesele gata de joc. Dacă adversarul joacă Rg8, răspundem cu b4.$t$) e
  where id = '2ca90312-d2db-404a-9601-5bc40173ea57';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Când adversarul joacă 3…h6$t$, $t$Dacă adversarul joacă 8…Rf8$t$; end if;
  n := n + 1;

  -- Apărarea Ungară (vs Ne7) · linia principală (middlegame_plans)
  update middlegame_plans set final_text = $t$Poziţia e echilibrată, cu pionii din centru blocaţi pe e4 şi e5.

Calul de pe d2 vine pe c4, de unde ţinteşte pionii de pe a5 şi e5. Dacă adversarul schimbă pe c3 (bxc3), luăm înapoi cu pionul b şi deschidem coloana b pentru turele noastre. După schimb, nebunul de pe c1 poate veni pe a3, cu ochii pe pionul de pe d6.$t$, final_arrows = $t$[{"from":"d2","to":"c4","color":"green"},{"from":"b4","to":"c3","color":"red"},{"from":"b2","to":"c3","color":"green"},{"from":"c1","to":"a3","color":"green"}]$t$::jsonb
  where opening_line_id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed' and coalesce(final_text, '') = '';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · linia principală', $t$Apărarea Ungară (vs Ne7)$t$; end if;
  n := n + 1;

  -- Apărarea Ungară (vs Ne7) · Dacă adversarul joacă 7…Ng4
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Calul de pe f1 vine pe g3 şi atacă nebunul de pe h5, care se retrage de obicei pe g6. Calul de pe f3 poate sări apoi pe h4, ca să schimbe nebunul acela.

Dacă adversarul vrea să ne schimbe nebunul cu Ca5, îl retragem pe c2. Pionii lui de pe a6 şi b5 pot deveni ţintă: a4 îi atacă.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"f1","to":"g3","color":"green"},{"from":"h5","to":"g6","color":"red"},{"from":"f3","to":"h4","color":"green"},{"from":"c6","to":"a5","color":"red"},{"from":"b3","to":"c2","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed' and v->>'nume' = $t$Dacă adversarul joacă 7…Ng4$t$ and coalesce(v->>'final_text', '') = $t$Urmează Cg3, iar nebunul de pe h5 trebuie să plece. Pionii adversarului de pe a6 şi b5 pot deveni ţintă: a4 îi atacă.$t$) e
  where id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Apărarea Ungară (vs Ne7)$t$, $t$Dacă adversarul joacă 7…Ng4$t$; end if;
  n := n + 1;

  -- Apărarea Ungară (vs Ne7) · Dacă adversarul joacă 7…Ca5
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Calul adversarului a făcut un ocol lung până pe b7, departe de centru, iar nebunul nostru a scăpat de schimb.

Planul: d4, ca să luăm centrul, apoi calul de pe d2 trece prin f1 spre g3, iar a4 loveşte în pionul de pe b5.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"d3","to":"d4","color":"green"},{"from":"d2","to":"f1","color":"green"},{"from":"f1","to":"g3","color":"green"},{"from":"a2","to":"a4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed' and v->>'nume' = $t$Dacă adversarul joacă 7…Ca5$t$ and coalesce(v->>'final_text', '') = $t$Calul adversarului a făcut un ocol lung şi a ajuns pe b7, departe de centru, iar nebunul nostru a scăpat de schimb. Planul obişnuit este Cf1, Cg3 şi d4.$t$) e
  where id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Apărarea Ungară (vs Ne7)$t$, $t$Dacă adversarul joacă 7…Ca5$t$; end if;
  n := n + 1;

  -- Apărarea celor doi cai (varianta liniştită cu d3) · linia principală (middlegame_plans)
  update middlegame_plans set final_text = $t$Poziţia e echilibrată, cu pionii din centru blocaţi pe e4 şi e5.

Schimbăm nebunii pe a7 (Nxa7 Txa7), iar dama vine pe e3. Pregătim apoi d4, ca să deschidem centrul, iar calul de pe f1 poate merge pe g3. Dacă adversarul schimbă el nebunii (Nxe3), luăm înapoi cu dama.$t$, final_arrows = $t$[{"from":"e3","to":"a7","color":"green"},{"from":"a8","to":"a7","color":"red"},{"from":"e2","to":"e3","color":"green"},{"from":"d3","to":"d4","color":"green"},{"from":"f1","to":"g3","color":"green"}]$t$::jsonb
  where opening_line_id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and coalesce(final_text, '') = '';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · linia principală', $t$Apărarea celor doi cai (varianta liniştită cu d3)$t$; end if;
  n := n + 1;

  -- Apărarea celor doi cai (varianta liniştită cu d3) · Dacă adversarul joacă 4…h6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem spaţiu pe flancul damei, cu pionii pe a4 şi b4, iar pionul de pe a4 ameninţă să meargă pe a5 şi să alunge nebunul de pe b6.

De aceea adversarul joacă de obicei a5 sau a6. După a5, împingem b5 şi alungăm calul de pe c6. Apoi scoatem calul pe d2, tura vine pe e1 şi, la momentul potrivit, împingem d4.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"a7","to":"a5","color":"red"},{"from":"b4","to":"b5","color":"green"},{"from":"b1","to":"d2","color":"green"},{"from":"f1","to":"e1","color":"green"},{"from":"d3","to":"d4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and v->>'nume' = $t$Dacă adversarul joacă 4…h6$t$ and coalesce(v->>'final_text', '') = $t$Am ajuns la aceeaşi aşezare ca în Giuoco Pianissimo: spaţiu pe flancul damei, cu pionii împinşi. Continuăm cu Cbd2, Te1 şi calul spre f1 şi g3.$t$) e
  where id = 'ca609b84-f8db-43b8-91b5-6f843563c683';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Apărarea celor doi cai (varianta liniştită cu d3)$t$, $t$Dacă adversarul joacă 4…h6$t$; end if;
  n := n + 1;

  -- Apărarea celor doi cai (varianta liniştită cu d3) · Dacă adversarul joacă 4…d5
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Noi am făcut rocada, adversarul încă nu, iar pionul lui de pe e5 e atacat de calul de pe f3.

Dacă dama adversarului vine pe d6, Nb5 leagă calul de pe c6 de rege, iar după Cbd2 calul nostru sare pe e4 şi atacă dama. Dacă nebunul de pe f8 iese pe e7, g4 alungă nebunul care ne lega calul, apoi luăm pionul de pe e5 (Cxe5 Cxe5 Txe5).$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"d8","to":"d6","color":"red"},{"from":"c4","to":"b5","color":"green"},{"from":"b1","to":"d2","color":"green"},{"from":"d2","to":"e4","color":"green"},{"from":"g2","to":"g4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and v->>'nume' = $t$Dacă adversarul joacă 4…d5$t$ and coalesce(v->>'final_text', '') = $t$Noi am făcut rocada, adversarul încă nu. Pune presiune pe pionul de pe e5 şi ne terminăm dezvoltarea cu Cbd2.$t$) e
  where id = 'ca609b84-f8db-43b8-91b5-6f843563c683';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Apărarea celor doi cai (varianta liniştită cu d3)$t$, $t$Dacă adversarul joacă 4…d5$t$; end if;
  n := n + 1;

  -- Apărarea celor doi cai (varianta liniştită cu d3) · Dacă adversarul joacă 6…Ng4
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Acum noi suntem cei care leagă un cal: nebunul de pe g5 îl leagă pe cel de pe f6 de damă. Regele nostru stă încă în centru, aşa că urmează rocada.

Dacă adversarul atacă nebunul cu h6, îl retragem pe h4 şi păstrăm legătura. Dacă nebunul rămâne pe g5, calul de pe f3 poate sări pe h4 şi apoi pe f5, un câmp bun lângă regele lui.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"h7","to":"h6","color":"red"},{"from":"g5","to":"h4","color":"green"},{"from":"e1","to":"g1","color":"green"},{"from":"f3","to":"h4","color":"green"},{"from":"h4","to":"f5","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and v->>'nume' = $t$Dacă adversarul joacă 6…Ng4$t$ and coalesce(v->>'final_text', '') = $t$Acum noi suntem cei care leagă un cal. Regele nostru stă încă în centru, deci urmează rocada.$t$) e
  where id = 'ca609b84-f8db-43b8-91b5-6f843563c683';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Apărarea celor doi cai (varianta liniştită cu d3)$t$, $t$Dacă adversarul joacă 6…Ng4$t$; end if;
  n := n + 1;

  -- Gambitul Evans (vs Nc5, cu b4) · linia principală (middlegame_plans)
  update middlegame_plans set final_text = $t$Calul de pe e5 atacă dama de pe c6, aşa că adversarul trebuie s-o mute. Regele lui stă încă pe e8.

Dacă dama merge pe a4 şi ne propune schimbul, ne retragem dama pe d3: păstrăm damele pe tablă cât timp regele adversarului n-a făcut rocada. Urmează nebunul pe g5 şi tura pe e1.$t$, final_arrows = $t$[{"from":"c6","to":"a4","color":"red"},{"from":"c2","to":"d3","color":"green"},{"from":"c1","to":"g5","color":"green"},{"from":"f1","to":"e1","color":"green"}]$t$::jsonb
  where opening_line_id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4' and coalesce(final_text, '') = '';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · linia principală', $t$Gambitul Evans (vs Nc5, cu b4)$t$; end if;
  n := n + 1;

  -- Gambitul Evans (vs Nc5, cu b4) · Dacă adversarul joacă 5…Nc5
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Dama de pe d5 dă şah şi atacă în acelaşi timp nebunul de pe c5: e o furculiţă.

După ce regele se mută, luăm nebunul (Dxc5), apoi şi pionul de pe c3. Rămânem cu un pion mai puţin, dar regele adversarului a pierdut rocada, iar noi suntem mult mai dezvoltaţi. Dacă regele merge pe e8, dăm întâi şah de pe h5 (Dh5+) şi abia apoi luăm nebunul. Dacă merge pe e7, nebunul de pe c1 dă şah de pe g5.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"f7","to":"f8","color":"red"},{"from":"d5","to":"c5","color":"green"},{"from":"c5","to":"c3","color":"green"},{"from":"d5","to":"h5","color":"green"},{"from":"c1","to":"g5","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4' and v->>'nume' = $t$Dacă adversarul joacă 5…Nc5$t$ and coalesce(v->>'final_text', '') = $t$După ce luăm nebunul de pe c5, regele adversarului rămâne fără rocadă, iar pionul de pe c3 îl putem lua cu calul. Am dat pioni, dar suntem mult mai dezvoltaţi. Dacă adversarul joacă Re8, răspundem cu Dh5+.$t$) e
  where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Gambitul Evans (vs Nc5, cu b4)$t$, $t$Dacă adversarul joacă 5…Nc5$t$; end if;
  n := n + 1;

  -- Gambitul Evans (vs Nc5, cu b4) · Dacă adversarul joacă 4…Nb6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Pionii noştri de pe a4 şi b4 ne dau spaţiu pe flancul damei, iar pionul de pe a4 poate merge pe a5, ca să alunge nebunul de pe b6.

Scoatem calul pe d2, tura vine pe e1 sau b1, iar h3 opreşte nebunul adversarului să vină pe g4.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"a4","to":"a5","color":"green"},{"from":"b1","to":"d2","color":"green"},{"from":"f1","to":"e1","color":"green"},{"from":"h2","to":"h3","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4' and v->>'nume' = $t$Dacă adversarul joacă 4…Nb6$t$ and coalesce(v->>'final_text', '') = $t$Pionii noştri de pe a4 şi b4 ne dau spaţiu pe flancul damei. Continuăm cu Cbd2, Te1 şi calul spre f1 şi g3, ca în Giuoco Pianissimo.$t$) e
  where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Gambitul Evans (vs Nc5, cu b4)$t$, $t$Dacă adversarul joacă 4…Nb6$t$; end if;
  n := n + 1;

  -- Gambitul Evans (vs Nc5, cu b4) · Dacă adversarul joacă 6…exd4
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem doi pioni mai puţin, dar avem perechea de nebuni şi suntem mult mai dezvoltaţi, iar dama de pe c3 ţinteşte pionul de pe g7.

Dacă adversarul scoate calul pe f6, nebunul de pe c1 vine pe b2, în spatele damei, iar tura pe e1. Pionul de pe e4 împinge apoi pe e5 şi alungă calul.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"g8","to":"f6","color":"red"},{"from":"c1","to":"b2","color":"green"},{"from":"f1","to":"e1","color":"green"},{"from":"e4","to":"e5","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4' and v->>'nume' = $t$Dacă adversarul joacă 6…exd4$t$ and coalesce(v->>'final_text', '') = $t$Avem doi pioni mai puţin, dar avem perechea de nebuni şi suntem mult mai dezvoltaţi. Urmează Na3, care atacă dama de pe e7.$t$) e
  where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Gambitul Evans (vs Nc5, cu b4)$t$, $t$Dacă adversarul joacă 6…exd4$t$; end if;
  n := n + 1;

  -- Când adversarul joacă 3…d6 · linia principală (opening_lines)
  update opening_lines set final_text = $t$Avem un pion în plus. Pe flancul damei avem trei pioni contra doi, iar când se schimbă piesele, majoritatea aceasta devine un pion liber.

Urmează d3, ca să eliberăm nebunul de pe c1, apoi nebunul de pe c4 se retrage pe b3, ca să nu fie atacat de d5. Tura de pe h1 vine pe g1, pe coloana pe care nu mai avem pion.$t$, final_arrows = $t$[{"from":"d2","to":"d3","color":"green"},{"from":"c4","to":"b3","color":"green"},{"from":"h1","to":"g1","color":"green"},{"from":"g8","to":"f6","color":"red"}]$t$::jsonb
  where id = '213294aa-6847-4dd1-bc98-b588fd545427' and coalesce(final_text, '') = $t$Planul: d3, Nb3 şi Ne3, ca să ne terminăm dezvoltarea, apoi ne punem regele la adăpost. Pe flancul damei avem trei pioni contra doi. Pionul pe care l-am câştigat. Când se schimbă piesele, majoritatea asta devine un pion liber.$t$;
  if not found then raise exception 'Finalul s-a schimbat între timp: % · linia principală', $t$Când adversarul joacă 3…d6$t$; end if;
  n := n + 1;

  -- Când adversarul joacă 3…d6 · Dacă adversarul joacă 4…Cf6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Calul de pe f7 atacă dama de pe d8 şi tura de pe h8. Dacă adversarul nu-l ia, calul câştigă dama sau tura.

Cel mai bine regele ia calul (Rxf7). Atunci Df3+ dă şah şi atacă din nou calul de pe d5, legat de rege de nebunul nostru: regele merge de obicei pe e6, ca să-l apere, şi rămâne în mijlocul tablei. Facem rocada, iar dama vine pe e4, de unde ţinteşte calul de pe d5 şi pionul de pe e5.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"e8","to":"f7","color":"red"},{"from":"d1","to":"f3","color":"green"},{"from":"f7","to":"e6","color":"red"},{"from":"e1","to":"g1","color":"green"},{"from":"f3","to":"e4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '213294aa-6847-4dd1-bc98-b588fd545427' and v->>'nume' = $t$Dacă adversarul joacă 4…Cf6$t$ and coalesce(v->>'final_text', '') = $t$După Rxf7 vine Df3+: regele trebuie să se mute, iar calul legat de pe d5 cade.$t$) e
  where id = '213294aa-6847-4dd1-bc98-b588fd545427';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Când adversarul joacă 3…d6$t$, $t$Dacă adversarul joacă 4…Cf6$t$; end if;
  n := n + 1;

  -- Când adversarul joacă 3…d6 · Dacă adversarul joacă 5…Ch6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Dama de pe c6 dă şah. Dama adversarului nu poate acoperi pe d7, fiindcă atunci luăm tura de pe a8 (Dxa8+).

Cel mai bine adversarul acoperă cu nebunul (Nd7), care ne atacă dama. O retragem pe d5, în centru. Avem doi pioni în plus: terminăm dezvoltarea cu d4 şi facem rocada.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"g4","to":"d7","color":"red"},{"from":"c6","to":"d5","color":"green"},{"from":"d2","to":"d4","color":"green"},{"from":"e1","to":"g1","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '213294aa-6847-4dd1-bc98-b588fd545427' and v->>'nume' = $t$Dacă adversarul joacă 5…Ch6$t$ and coalesce(v->>'final_text', '') = $t$Avem doi pioni în plus şi o damă activă. După Nd7, care atacă dama, o retragem pe d5; apoi terminăm dezvoltarea şi facem rocada.$t$) e
  where id = '213294aa-6847-4dd1-bc98-b588fd545427';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Când adversarul joacă 3…d6$t$, $t$Dacă adversarul joacă 5…Ch6$t$; end if;
  n := n + 1;

  -- Când adversarul joacă 3…d6 · Dacă adversarul joacă 7…Nxf3
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem un pion în plus şi perechea de nebuni, iar calul de pe c6 e legat de damă de nebunul de pe b5.

Dacă adversarul alungă nebunul cu a6, schimbăm pe c6 (Nxc6 Txc6). Apoi tura de pe h1 vine pe g1, pe coloana pe care nu mai avem pion, împingem c4 şi scoatem calul pe d2.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"a7","to":"a6","color":"red"},{"from":"b5","to":"c6","color":"green"},{"from":"h1","to":"g1","color":"green"},{"from":"c3","to":"c4","color":"green"},{"from":"b1","to":"d2","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '213294aa-6847-4dd1-bc98-b588fd545427' and v->>'nume' = $t$Dacă adversarul joacă 7…Nxf3$t$ and coalesce(v->>'final_text', '') = $t$Avem un pion în plus şi perechea de nebuni. Continuăm cu Ne3 şi Cd2, apoi facem rocada.$t$) e
  where id = '213294aa-6847-4dd1-bc98-b588fd545427';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Când adversarul joacă 3…d6$t$, $t$Dacă adversarul joacă 7…Nxf3$t$; end if;
  n := n + 1;

  -- Capcana 3…Cd4 (Blackburne Shilling) · linia principală (opening_lines)
  update opening_lines set final_text = $t$Dama de pe b3 şi nebunul de pe c4 ţintesc împreună pionul de pe f7, apărat doar de rege, iar regele adversarului stă încă pe e8.

Dacă adversarul apără f7 cu Ne6, schimbăm pe e6 (Nxe6 fxe6), iar pionul care a luat înapoi rămâne slab: după d4 şi scoaterea nebunului lui, dama noastră îl ia (Dxe6). Dacă apără cu dama (De7), împingem d4 şi deschidem centrul cât timp regele lui stă pe e8.$t$, final_arrows = $t$[{"from":"c8","to":"e6","color":"red"},{"from":"c4","to":"e6","color":"green"},{"from":"f7","to":"e6","color":"red"},{"from":"d2","to":"d4","color":"green"},{"from":"b3","to":"e6","color":"green"}]$t$::jsonb
  where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and coalesce(final_text, '') = $t$Planul: d4 şi e5, ca să alungăm calul de pe f6 şi să deschidem centrul cât regele lui stă pe e8. Dacă apără f7 cu Ne6, schimbăm pe e6, iar pionul care ia înapoi rămâne slab. Avem mai multe piese în joc şi un rege mai sigur. Exact ce ne dă o capcană evitată.$t$;
  if not found then raise exception 'Finalul s-a schimbat între timp: % · linia principală', $t$Capcana 3…Cd4 (Blackburne Shilling)$t$; end if;
  n := n + 1;

  -- Capcana 3…Cd4 (Blackburne Shilling) · Dacă adversarul joacă 5…Nc5
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem doi pioni în plus, iar regele adversarului stă pe f7, fără rocadă.

Dacă adversarul scoate calul pe f6, jucăm d3, iar după c5 dama se retrage pe e3, apoi f3 apără pionul de pe e4. Dacă dama lui vine pe f6 şi ne propune schimbul, nu-l acceptăm: Dc4+ dă şah, iar după Ne6 luăm pionul de pe c7, tot cu şah (Dxc7+).$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"g8","to":"f6","color":"red"},{"from":"d2","to":"d3","color":"green"},{"from":"d4","to":"e3","color":"green"},{"from":"f2","to":"f3","color":"green"},{"from":"d4","to":"c4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and v->>'nume' = $t$Dacă adversarul joacă 5…Nc5$t$ and coalesce(v->>'final_text', '') = $t$Avem doi pioni în plus, iar regele adversarului a rămas pe f7, fără adăpost. Ne scoatem piesele şi adu tura pe coloana f. Dacă adversarul joacă Cf6, răspundem cu d3.$t$) e
  where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Capcana 3…Cd4 (Blackburne Shilling)$t$, $t$Dacă adversarul joacă 5…Nc5$t$; end if;
  n := n + 1;

  -- Capcana 3…Cd4 (Blackburne Shilling) · Dacă adversarul joacă 5…Cf6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem aproape toate piesele în joc, iar adversarul a scos doar calul şi dama. Nebunul de pe c4 ţinteşte pionul de pe f7, sprijinit de dama de pe b3.

Împingem d4, ca să luăm centrul, apoi nebunul de pe c1 vine pe f4. Dacă adversarul ne atacă nebunul cu b5 (după c6), îl retragem pe d3, iar d5 deschide centrul. Tura vine pe e1, pe coloana pe care stă dama lui.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"d3","to":"d4","color":"green"},{"from":"c1","to":"f4","color":"green"},{"from":"b7","to":"b5","color":"red"},{"from":"c4","to":"d3","color":"green"},{"from":"f1","to":"e1","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and v->>'nume' = $t$Dacă adversarul joacă 5…Cf6$t$ and coalesce(v->>'final_text', '') = $t$Avem aproape toate piesele în joc, iar adversarul a scos doar calul şi dama. Continuăm cu Ng5, apoi aducem tura în centru.$t$) e
  where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Capcana 3…Cd4 (Blackburne Shilling)$t$, $t$Dacă adversarul joacă 5…Cf6$t$; end if;
  n := n + 1;

  -- Capcana 3…Cd4 (Blackburne Shilling) · Dacă adversarul joacă 6…c5
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Calul de pe f6 e legat de damă de nebunul de pe g5, iar nebunul de pe c4, sprijinit de dama de pe b3, ţinteşte pionul de pe f7.

Dacă adversarul atacă nebunul cu h6, dăm întâi şah de pe b5 (Nb5+), iar după Nd7 schimbăm pe f6 (Nxf6 gxf6): adversarul rămâne cu doi pioni pe coloana f. Calul de pe b1 iese apoi pe a3 şi de acolo pe c4. Dacă adversarul schimbă nebunii cu Ne6, luăm pe e6, iar calul nostru merge tot pe a3, apoi pe b5.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"h7","to":"h6","color":"red"},{"from":"c4","to":"b5","color":"green"},{"from":"g5","to":"f6","color":"green"},{"from":"b1","to":"a3","color":"green"},{"from":"a3","to":"c4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and v->>'nume' = $t$Dacă adversarul joacă 6…c5$t$ and coalesce(v->>'final_text', '') = $t$Calul de pe f6 e legat de damă, iar adversarul încă nu şi-a scos nebunul de pe f8. Avem mai multe piese în joc: urmează Cd2 şi tura pe coloana c.$t$) e
  where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Capcana 3…Cd4 (Blackburne Shilling)$t$, $t$Dacă adversarul joacă 6…c5$t$; end if;
  n := n + 1;

  if n <> 27 then raise exception 'Aşteptam 27 finaluri, am scris %', n; end if;
end $$;
