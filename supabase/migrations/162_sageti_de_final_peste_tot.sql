-- ============================================================
-- 162 · Săgeţile de final în toate cursurile
--
-- Cerut pe 2026-12-14: mutările numite în textul de final (ideile de după
-- deschidere) se văd ca săgeţi, ca să dea idei de plan. Verde pentru ale tale,
-- roşu pentru răspunsul aşteptat al adversarului. 166 texte, găsite automat:
-- notaţia („Cc3”, „Nxf4”) şi formulările de tipul „calul de pe d2 vine spre
-- e4”; câmpurile pomenite ca loc sau ţintă („pe d4”, „ţinteşte e4”) nu
-- primesc săgeţi. Planurile în mai mulţi paşi („Cf1, Cg3 şi d4”) se citesc pe
-- rând, fiecare mutare după cea dinainte.
--
-- Fiecare actualizare cere şi textul de final exact, ca să nu pună săgeţi pe
-- un text schimbat între timp.
--
-- Plus: Giuoco Piano, varianta „Dacă adversarul face rocada la mutarea 8”, textul nou al
-- utilizatorului şi săgeţile Ce4 şi h4 (Stockfish, adâncime 22: Ce4 apare în
-- liniile principale, iar h4–h5 e împingerea spre regele negrului).
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_text text := 'Dacă adversarul ne permite, vom avansa calul de pe d2 pe e4 şi vom iniţia atacul pe flancul regelui.';
  v_sageti jsonb := '[{"from":"d2","to":"e4"},{"from":"h2","to":"h4"}]'::jsonb;
  v_n int;
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul face rocada la mutarea 8';
  if v_line is null then
    raise exception '162: varianta „Dacă adversarul face rocada la mutarea 8" nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(variante, array[v_i::text, 'final_text'], to_jsonb(v_text)),
                              array[v_i::text, 'final_arrows'], v_sageti)
   where id = v_line;

  -- italian-game · Giuoco Piano cu 4…d6
  update public.opening_lines set final_arrows = '[{"from":"c1","to":"e3"},{"from":"d1","to":"b3"}]'::jsonb where id = '36abf5fd-28be-447d-a930-a18376a3111e' and final_text = 'Ai doi pioni în centru, pe d4 şi e4, şi piesele uşoare aproape gata. Urmează Ne3 sau Db3, care ţinteşte pionii de pe b7 şi f7.';
  -- italian-game · Dacă adversarul joacă 7…Cf6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c3","to":"d5"},{"from":"e4","to":"e5"}]'::jsonb) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante -> 0 ->> 'final_text' = 'Centrul tău, cu pionii pe d4 şi e4, e mai mare decât al adversarului. Urmează Cd5 sau e5, cu joc activ.';
  -- italian-game · Dacă adversarul joacă 8…Cge7
  update public.opening_lines set variante = jsonb_set(variante, array['8', 'final_arrows'], '[{"from":"b1","to":"c3"}]'::jsonb) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante -> 8 ->> 'final_text' = 'Ai recuperat nebunul şi ai un pion în plus, iar regele adversarului stă pe g8 cu tura închisă pe h8. Urmează Cc3 şi atacul pe flancul regelui.';
  -- italian-game · Dacă adversarul joacă 8…Nxf3
  update public.opening_lines set variante = jsonb_set(variante, array['9', 'final_arrows'], '[{"from":"b1","to":"b7"},{"from":"d1","to":"b3"}]'::jsonb) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante -> 9 ->> 'final_text' = 'Ai dat doi pioni, dar ai doi nebuni, iar piesele adversarului încă n-au ieşit. Turele tale stau pe coloane deschise; urmează Txb7 sau Db3, cu atac.';
  -- italian-game · Dacă adversarul joacă 8…h6
  update public.opening_lines set variante = jsonb_set(variante, array['10', 'final_arrows'], '[{"from":"a1","to":"d1"},{"from":"f1","to":"e1"},{"from":"d4","to":"d5"},{"from":"e4","to":"e5"}]'::jsonb) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante -> 10 ->> 'final_text' = 'Ai doi nebuni şi un centru solid, cu pionii pe d4 şi e4. Urmează Tad1 sau Tfe1, iar la momentul potrivit d5 sau e5.';
  -- italian-game · Dacă adversarul joacă 9…De7
  update public.opening_lines set variante = jsonb_set(variante, array['12', 'final_arrows'], '[{"from":"c3","to":"d5"}]'::jsonb) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante -> 12 ->> 'final_text' = 'Calul de pe f6 trebuie să plece, iar pionii tăi din centru câştigă spaţiu. Urmează Cd5, care loveşte în dama de pe e7.';
  -- italian-game · Giuoco Piano (vs Nc5)
  update public.middlegame_plans set final_arrows = '[{"from":"e4","to":"c5"},{"from":"e4","to":"g5"}]'::jsonb where id = '9ceb23a9-1feb-49ba-8334-9609d1125087' and final_text = 'Ai toate piesele în joc: calul de pe e4 şi nebunul de pe d3 ţintesc flancul regelui, iar tura ocupă coloana e. Pionul tău de pe d4 e singur, dar îţi dă spaţiu; caută atacul cu Cc5 sau Ceg5.';
  -- italian-game · Dacă adversarul joacă 9…Te8
  update public.opening_lines set variante = jsonb_set(variante, array['3', 'final_arrows'], '[{"from":"d2","to":"e4"},{"from":"c4","to":"d3"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 3 ->> 'final_text' = 'Calul de pe h6 stă prost, pe marginea tablei, iar pionul tău de pe e5 îţi dă spaţiu. Urmează Ce4 şi nebunul de pe c4 pe d3, cu ochii pe regele adversarului.';
  -- italian-game · Dacă adversarul joacă 10…Ca5
  update public.opening_lines set variante = jsonb_set(variante, array['7', 'final_arrows'], '[{"from":"d2","to":"e4"},{"from":"a1","to":"c1"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 7 ->> 'final_text' = 'Calul adversarului de pe a5 stă pe margine, departe de joc. Turele tale sunt gata să ocupe coloanele deschise; urmează Ce4 sau Tac1, iar pionul de pe d4 îţi dă spaţiu.';
  -- italian-game · Dacă adversarul joacă 11…c6
  update public.opening_lines set variante = jsonb_set(variante, array['8', 'final_arrows'], '[{"from":"e4","to":"c5"},{"from":"e4","to":"g5"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 8 ->> 'final_text' = 'Ai ajuns în aceeaşi poziţie ca în linia principală, doar pe alt drum: piesele tale ţintesc flancul regelui. Caută Cc5 sau Ceg5.';
  -- italian-game · Dacă adversarul joacă 7…Ce4
  update public.opening_lines set variante = jsonb_set(variante, array['10', 'final_arrows'], '[{"from":"b1","to":"c3"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 10 ->> 'final_text' = 'Ai o piesă în plus pentru un pion. Regele tău a ieşit puţin din adăpost, aşa că scoate repede restul pieselor: Cc3, apoi turele în joc.';
  -- italian-game · Dacă adversarul joacă 7…De7
  update public.opening_lines set variante = jsonb_set(variante, array['12', 'final_arrows'], '[{"from":"c3","to":"d5"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 12 ->> 'final_text' = 'Calul adversarului trebuie să se retragă pe margine, pe h6, iar tu ai mai mult spaţiu şi piesele gata de atac. Urmează Cd5, care loveşte în dama de pe e7.';
  -- italian-game · Dacă adversarul joacă 8…Cxf2
  update public.opening_lines set variante = jsonb_set(variante, array['14', 'final_arrows'], '[{"from":"b1","to":"c3"},{"from":"f2","to":"g1"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 14 ->> 'final_text' = 'Ai o piesă în plus pentru un pion. Regele tău stă pe f2, aşa că termină scoaterea pieselor şi du-l la adăpost: Cc3, apoi Rg1.';
  -- italian-game · Dacă adversarul joacă 7…Cxe4
  update public.opening_lines set variante = jsonb_set(variante, array['16', 'final_arrows'], '[{"from":"c3","to":"e4"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 16 ->> 'final_text' = 'Materialul e egal şi jocul e echilibrat, dar tura adversarului de pe h8 iese greu, cu regele pe g8. Joacă simplu: Cxe4 şi turele pe coloana e.';
  -- italian-game · Dacă adversarul joacă 9…Rf8
  update public.opening_lines set variante = jsonb_set(variante, array['17', 'final_arrows'], '[{"from":"a2","to":"a3"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 17 ->> 'final_text' = 'Materialul e egal, dar regele adversarului stă pe f8, fără rocadă, iar calul lui de pe b4 e fără sprijin. Urmează a3 şi presiune pe calul de pe e4.';
  -- italian-game · Dacă adversarul joacă 10…Re8
  update public.opening_lines set variante = jsonb_set(variante, array['18', 'final_arrows'], '[{"from":"b1","to":"d2"},{"from":"b1","to":"c3"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 18 ->> 'final_text' = 'Damele au dispărut, iar materialul e egal. Calul de pe e4 e legat de regele de pe e7; urmează Cbd2 sau Cc3, ca să-l mai ataci o dată.';
  -- italian-game · Dacă adversarul joacă 10…Rf8
  update public.opening_lines set variante = jsonb_set(variante, array['19', 'final_arrows'], '[{"from":"b1","to":"d2"},{"from":"b1","to":"c3"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 19 ->> 'final_text' = 'Ai ajuns în aceeaşi poziţie ca după 10…Re8: damele s-au schimbat, iar calul de pe e4 e legat de rege. Urmează Cbd2 sau Cc3.';
  -- italian-game · Dacă adversarul joacă 12…c6
  update public.opening_lines set variante = jsonb_set(variante, array['23', 'final_arrows'], '[{"from":"c3","to":"e4"},{"from":"f3","to":"e5"}]'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante -> 23 ->> 'final_text' = 'Calul de pe e4 e atacat de două ori, iar regele adversarului stă pe g8, cu tura închisă pe h8. Jocul e echilibrat; urmează Cxe4 şi Ce5.';
  -- sicilian-defense · Dacă adversarul joacă 6.Ng5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b7","to":"b5"},{"from":"b5","to":"b4"}]'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and variante -> 0 ->> 'final_text' = 'Regele adversarului stă pe c1. Planul tău: b5 şi b4, cu atac spre el; rocada o poţi face mai târziu.';
  -- sicilian-defense · Dacă adversarul joacă 6.Nc4
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b8","to":"d7"},{"from":"b7","to":"b5"}]'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and variante -> 1 ->> 'final_text' = 'Ai o Siciliană solidă: pionii de pe d6 şi e6 închid diagonala nebunului de pe b3. Urmează Cbd7 şi b5.';
  -- sicilian-defense · Dacă adversarul joacă 7.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"b8","to":"c6"},{"from":"b8","to":"d7"}]'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and variante -> 2 ->> 'final_text' = 'Pionii de pe e6 şi d6 controlează centrul, iar tura de pe f8 stă pe coloana deschisă. Urmează Cc6 sau Cbd7 şi dama pe b6.';
  -- italian-game · Dacă adversarul joacă 7…Ng4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f1","to":"g3"},{"from":"a2","to":"a4"}]'::jsonb) where id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed' and variante -> 0 ->> 'final_text' = 'Urmează Cg3, iar nebunul de pe h5 trebuie să plece. Pionii adversarului de pe a6 şi b5 pot deveni ţintă: a4 îi atacă.';
  -- italian-game · Dacă adversarul joacă 7…Ca5
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"d2","to":"f1"},{"from":"f1","to":"g3"},{"from":"d3","to":"d4"}]'::jsonb) where id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed' and variante -> 1 ->> 'final_text' = 'Calul adversarului a făcut un ocol lung şi a ajuns pe b7, departe de centru, iar nebunul tău a scăpat de schimb. Planul obişnuit: Cf1, Cg3 şi d4.';
  -- london-system · Dacă adversarul joacă 2…cxd4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e2","to":"e3"}]'::jsonb) where id = '25633cb3-0436-4dba-b525-ec3fc960d31b' and variante -> 0 ->> 'final_text' = 'Coloana c e deschisă, iar centrul e simetric. Urmează e3, apoi nebunul pe d3 sau e2 şi rocada.';
  -- london-system · Dacă adversarul joacă 5…Cc6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f2","to":"f4"}]'::jsonb) where id = '25633cb3-0436-4dba-b525-ec3fc960d31b' and variante -> 1 ->> 'final_text' = 'Calul de pe e5 şi nebunii de pe d3 şi g3 ţintesc spre flancul regelui. Urmează f4, ca să sprijini calul, apoi rocada.';
  -- london-system · Dacă adversarul joacă 2…e6
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"f1","to":"d3"}]'::jsonb) where id = '25633cb3-0436-4dba-b525-ec3fc960d31b' and variante -> 2 ->> 'final_text' = 'Ai doi pioni în centru, pe d4 şi e4. Scoate nebunul de pe f1 pe d3 şi fă rocada: după ea, legarea calului de pe c3 dispare.';
  -- sicilian-defense · Dacă adversarul joacă 6.Ng5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c8","to":"e6"},{"from":"a8","to":"c8"}]'::jsonb) where id = '94b36630-0118-428f-a5fe-eb1db9102b77' and variante -> 0 ->> 'final_text' = 'Nebunii de câmpuri negre s-au schimbat, iar regele tău stă acum pe g7. Urmează Ne6 şi Tc8, cu joc pe coloana c.';
  -- sicilian-defense · Dacă adversarul joacă 6.Nc4
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"a8","to":"b8"},{"from":"d8","to":"a5"}]'::jsonb) where id = '94b36630-0118-428f-a5fe-eb1db9102b77' and variante -> 1 ->> 'final_text' = 'Pionii de pe c6 şi d6 ţin centrul, iar coloana b e a ta. Urmează Tb8 şi Da5.';
  -- sicilian-defense · Dacă adversarul joacă 7.f3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"d8","to":"a5"},{"from":"a8","to":"b8"}]'::jsonb) where id = '94b36630-0118-428f-a5fe-eb1db9102b77' and variante -> 2 ->> 'final_text' = 'Pionul de pe d5 e sprijinit, iar coloana b s-a deschis spre regele adversarului de pe c1. Urmează Da5 şi Tb8.';
  -- english-opening · Dacă adversarul joacă 4…d6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b2","to":"b4"},{"from":"b4","to":"b5"}]'::jsonb) where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450' and variante -> 0 ->> 'final_text' = 'Planul tău e pe flancul damei: b4 şi b5, ca să alungi calul de pe c6 şi să deschizi coloana b. Adversarul va căuta atac pe flancul regelui cu f5.';
  -- english-opening · Dacă adversarul joacă 4…c6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f2","to":"f4"}]'::jsonb) where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450' and variante -> 1 ->> 'final_text' = 'Ai mai mult spaţiu în centru, cu pionii pe c4 şi e4. Urmează nebunul pe e3 şi h3, apoi f4.';
  -- english-opening · Dacă adversarul joacă 3…d6
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"a1","to":"b1"},{"from":"b2","to":"b4"}]'::jsonb) where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450' and variante -> 2 ->> 'final_text' = 'Ai scos piesele şi ai făcut rocada. Planul obişnuit: Tb1 şi b4, atac pe flancul damei.';
  -- kings-indian-attack · Dacă adversarul joacă 4…e5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"a2","to":"a4"},{"from":"f3","to":"e1"},{"from":"f2","to":"f4"}]'::jsonb) where id = '255b2643-bbd3-4d0b-a894-7fc7f68ca847' and variante -> 0 ->> 'final_text' = 'Centrul e închis, aşa că jocul se mută pe flancuri. Planul tău: a4, ca să ţii calul pe c4, apoi Ce1 şi f4, ca să loveşti în pionul de pe e5.';
  -- kings-indian-attack · Dacă adversarul joacă 3…Cf6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c2","to":"c4"},{"from":"c1","to":"g5"}]'::jsonb) where id = '255b2643-bbd3-4d0b-a894-7fc7f68ca847' and variante -> 1 ->> 'final_text' = 'După ce adversarul ia înapoi cu pionul b, pionii lui de pe c6, d5 şi e5 arată puternic, dar sunt şi ţinte. Planul: c4, ca să loveşti în d5, şi nebunul de pe c1 pe g5.';
  -- kings-indian-attack · Dacă adversarul joacă 4…Cf6
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"b1","to":"c3"}]'::jsonb) where id = '255b2643-bbd3-4d0b-a894-7fc7f68ca847' and variante -> 2 ->> 'final_text' = 'Pionii adversarului din centru sunt mari, dar devin ţinte: nebunul de pe g2 şi pionul de pe c4 ţintesc d5. Urmează Cc3 şi nebunul pe g5.';
  -- colle-system · Dacă adversarul joacă 5…c4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f1","to":"e1"},{"from":"e4","to":"e5"}]'::jsonb) where id = '7f3c6a1b-0d00-4a52-9ded-a19341f06c49' and variante -> 0 ->> 'final_text' = 'Dacă adversarul ia pe e4, iei înapoi cu calul şi piesele tale se îndreaptă spre regele lui. Urmează Te1 şi e5.';
  -- colle-system · Dacă adversarul joacă 5…cxd4
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f1","to":"e1"},{"from":"f3","to":"e5"}]'::jsonb) where id = '7f3c6a1b-0d00-4a52-9ded-a19341f06c49' and variante -> 1 ->> 'final_text' = 'Ai toate piesele în joc, iar nebunii de pe d3 şi g5 ţintesc spre regele adversarului. Urmează Te1 şi Ce5.';
  -- colle-system · Dacă adversarul joacă 6…Ne7
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"e4","to":"e5"}]'::jsonb) where id = '7f3c6a1b-0d00-4a52-9ded-a19341f06c49' and variante -> 2 ->> 'final_text' = 'Centrul se deschide, iar adversarul a împins pionii pe flancul damei. Urmează e5, care alungă calul de pe f6 de lângă regele lui.';
  -- italian-game · Dacă adversarul joacă 5…h6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b1","to":"d2"},{"from":"f1","to":"e1"}]'::jsonb) where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and variante -> 0 ->> 'final_text' = 'Ai spaţiu pe flancul damei, cu pionii de pe a4 şi b4 împinşi. Planul e cel din varianta principală: Cbd2, Te1 şi calul spre f1 şi g3.';
  -- italian-game · Dacă adversarul joacă 6…Ng4
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f1","to":"g3"}]'::jsonb) where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and variante -> 1 ->> 'final_text' = 'Urmează Cg3: calul atacă nebunul de pe h5 şi îl obligă să plece sau să se schimbe. Apoi ai mână liberă pe ambele flancuri.';
  -- italian-game · Dacă adversarul joacă 7…Ng4
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"f1","to":"g3"},{"from":"a5","to":"a4","color":"red"}]'::jsonb) where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and variante -> 2 ->> 'final_text' = 'Dacă nebunul ia calul, iei înapoi cu dama şi ai perechea de nebuni. Dacă se retrage, urmează Cg3. La a4, nebunul tău are retragere pe c2.';
  -- queens-gambit · Dacă adversarul joacă 3…Nb4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f1","to":"d3"},{"from":"f1","to":"e2"},{"from":"b4","to":"c3","color":"red"}]'::jsonb) where id = '92e3e10b-5468-4574-ab6a-b542afdc7b85' and variante -> 0 ->> 'final_text' = 'Adversarul are doi nebuni, dar tu ai un centru solid şi piesele gata de rocadă. Urmează Nd3 sau Ne2 şi rocada; dacă nebunul de pe b4 ia pe c3, iei cu pionul b şi întăreşti centrul.';
  -- queens-gambit · Dacă adversarul joacă 4…Nb4
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"f1","to":"d3"},{"from":"h2","to":"h4"}]'::jsonb) where id = '92e3e10b-5468-4574-ab6a-b542afdc7b85' and variante -> 2 ->> 'final_text' = 'Calul de pe e4 e atacat de două ori, iar pionii de pe g5 şi h6 i-au slăbit regele adversarului. Urmează Nd3; la momentul potrivit, h4 deschide jocul pe flancul regelui.';
  -- queens-gambit · Dacă adversarul joacă 4…e6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e3","to":"e4"}]'::jsonb) where id = '853448dc-5676-46f5-b5f8-9e42cba32b53' and variante -> 0 ->> 'final_text' = 'Ai o poziţie clasică de Gambitul Damei: toate piesele sunt scoase, iar regele e la adăpost. Urmează tura pe c1 sau dama pe e2, ca să pregăteşti e4.';
  -- queens-gambit · Dacă adversarul joacă 4…Nf5
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f1","to":"b5"},{"from":"b3","to":"a4"}]'::jsonb) where id = '853448dc-5676-46f5-b5f8-9e42cba32b53' and variante -> 1 ->> 'final_text' = 'Pionul adversarului de pe e4 e slab, iar câmpul c6 a rămas fără apărare. Nb5+ sau Da4+ îţi aduc imediat încă o piesă în atac.';
  -- catalan-opening · Dacă adversarul joacă 8…Te8
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"c1","to":"f4"}]'::jsonb) where id = '037d8d29-b31a-4d10-8a20-269255ae6f02' and variante -> 2 ->> 'final_text' = 'Ai mai mult spaţiu în centru, cu pionii pe c4 şi d4. Urmează nebunul de pe c1 pe f4 şi turele în centru.';
  -- kings-gambit · Dacă adversarul joacă 3…Dh4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b1","to":"c3"},{"from":"c1","to":"f4"}]'::jsonb) where id = '8ea3598d-4f6d-4d99-b1ba-d14543dacb18' and variante -> 0 ->> 'final_text' = 'Dama adversarului a fost alungată de două ori, iar tu ai un centru mare. Ai dat un pion, dar piesele tale vin mai repede: urmează Cc3, iar nebunul de pe c1 ia pionul de pe f4.';
  -- kings-gambit · Dacă adversarul joacă 3…d6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c1","to":"f4"}]'::jsonb) where id = '8ea3598d-4f6d-4d99-b1ba-d14543dacb18' and variante -> 1 ->> 'final_text' = 'Dama adversarului trebuie să plece, iar pionul de pe f4 e atacat de dama ta şi de pionul de pe g3. Ai doi pioni în centru şi doi nebuni; urmează Nxf4 şi rocada.';
  -- nimzo-indian-defense · Dacă adversarul joacă 5.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"d8","to":"a5"},{"from":"b7","to":"b6"}]'::jsonb) where id = '9b342dbf-a480-4b73-9c4a-3e8651f94971' and variante -> 0 ->> 'final_text' = 'Adversarul are doi nebuni, dar pionii lui de pe c3 şi c4 sunt ţinte. Urmează Da5 sau b6, ca să apeşi pe ei.';
  -- nimzo-indian-defense · Dacă adversarul joacă 5.e4
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b8","to":"c6"},{"from":"c5","to":"d4"}]'::jsonb) where id = '9b342dbf-a480-4b73-9c4a-3e8651f94971' and variante -> 1 ->> 'final_text' = 'Pionul de pe e4 îi strânge jocul adversarului, iar nebunul tău de pe b4 leagă calul de pe c3. Urmează Cc6 şi cxd4, cu presiune pe centru.';
  -- nimzo-indian-defense · Dacă adversarul joacă 6.bxc3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"b8","to":"c6"},{"from":"d8","to":"a5"}]'::jsonb) where id = '9b342dbf-a480-4b73-9c4a-3e8651f94971' and variante -> 2 ->> 'final_text' = 'Adversarul are doi nebuni, dar pionii lui de pe c3 şi a3 sunt slabi. Urmează Cc6 şi Da5, ca să apeşi pe ei.';
  -- catalan-opening · Dacă adversarul joacă 7…Cxd5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e2","to":"e4"}]'::jsonb) where id = 'de99d9bc-3d82-4c81-a727-04d119179599' and variante -> 0 ->> 'final_text' = 'Ai un pion în plus, iar regele adversarului nu mai poate face rocada mică. Urmează e4, care alungă calul de pe d5, şi tura pe d1.';
  -- ruy-lopez · Dacă adversarul face rocada la mutarea 7
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c7","to":"c6","color":"red"},{"from":"e7","to":"d6","color":"red"},{"from":"d2","to":"d4"}]'::jsonb) where id = '5c021c8c-7aa5-4302-9d8b-d4305d623581' and variante -> 0 ->> 'final_text' = 'Ai un pion în plus, dar adversarul l-a dat pentru atac: urmează c6 sau Nd6, apoi piesele lui vin spre regele tău. Scoate repede d4, nebunul de pe c1 şi calul de pe b1.';
  -- ruy-lopez · Dacă adversarul joacă 9…Nb7
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b1","to":"c3"}]'::jsonb) where id = '5c021c8c-7aa5-4302-9d8b-d4305d623581' and variante -> 1 ->> 'final_text' = 'Calul adversarului trebuie să plece de pe c4, iar tu ai doi pioni în centru, pe d4 şi e4. Urmează Cc3 şi nebunul de pe c1 în joc.';
  -- ruy-lopez · Dacă adversarul joacă 8…Ng4
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"d2","to":"f1"},{"from":"d3","to":"d4"}]'::jsonb) where id = '5c021c8c-7aa5-4302-9d8b-d4305d623581' and variante -> 2 ->> 'final_text' = 'Ai o poziţie solidă, tipică pentru Spaniola închisă. Planul: calul de pe d2 merge pe f1 şi g3, ca să alunge nebunul de pe h5, apoi pregăteşti d4.';
  -- kings-gambit · Dacă adversarul joacă 3…Dxd5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"g1","to":"f3"}]'::jsonb) where id = '591d8d80-04c7-4a9c-a74f-2b4ec279f423' and variante -> 0 ->> 'final_text' = 'Dama adversarului trebuie să plece, iar tu rămâi cu un pion în centru, el cu niciunul. Urmează Cf3 şi rocada.';
  -- kings-gambit · Dacă adversarul joacă 3…exf4
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"d2","to":"d4"}]'::jsonb) where id = '591d8d80-04c7-4a9c-a74f-2b4ec279f423' and variante -> 1 ->> 'final_text' = 'Ai un pion mai puţin, dar piesele tale sunt mai bine aşezate. Planul: d4, apoi nebunul de pe c1 sau tura iau pionul de pe f4.';
  -- kings-gambit · Dacă adversarul joacă 4…Dxd5
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"d3","to":"e4"}]'::jsonb) where id = '591d8d80-04c7-4a9c-a74f-2b4ec279f423' and variante -> 2 ->> 'final_text' = 'Adversarul ia înapoi pe f6 şi îşi strică pionii din faţa regelui. Urmează dxe4, care loveşte şi în damă.';
  -- english-opening · Dacă adversarul joacă 3…g6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c5","to":"d4","color":"red"}]'::jsonb) where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6' and variante -> 0 ->> 'final_text' = 'Simetria s-a rupt: pionul de pe d4 îţi deschide piesele. După cxd4, iei cu calul, iar nebunul de pe g2 controlează diagonala lungă.';
  -- english-opening · Dacă adversarul joacă 3…e6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c1","to":"g5"}]'::jsonb) where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6' and variante -> 1 ->> 'final_text' = 'Pionul de pe d5 al adversarului e ţinta pieselor tale, iar dacă schimbă pe d4, îi rămâne singur în centru. Urmează rocada şi nebunul de pe c1 pe g5 sau e3.';
  -- english-opening · Dacă adversarul joacă 4…g6
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"e2","to":"e4"},{"from":"c1","to":"e3"}]'::jsonb) where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6' and variante -> 2 ->> 'final_text' = 'Ai mai mult spaţiu: pionul de pe c4 şi calul de pe d4 controlează centrul. Urmează e4 sau nebunul de pe c1 pe e3.';
  -- italian-game · Dacă adversarul joacă 4…Nb6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b1","to":"d2"},{"from":"f1","to":"e1"}]'::jsonb) where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4' and variante -> 1 ->> 'final_text' = 'Pionii tăi de pe a4 şi b4 îţi dau spaţiu pe flancul damei. Planul: Cbd2, Te1 şi calul spre f1 şi g3, ca în Giuoco Pianissimo.';
  -- italian-game · Dacă adversarul joacă 6…exd4
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"c1","to":"a3"}]'::jsonb) where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4' and variante -> 2 ->> 'final_text' = 'Ai doi pioni mai puţin, dar ai perechea de nebuni şi eşti mult mai dezvoltat. Urmează Na3, care atacă dama de pe e7.';
  -- italian-game · Dacă adversarul joacă 4…h6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b1","to":"d2"},{"from":"f1","to":"e1"}]'::jsonb) where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and variante -> 0 ->> 'final_text' = 'Ai ajuns la aceeaşi aşezare ca în Giuoco Pianissimo: spaţiu pe flancul damei, cu pionii împinşi. Planul: Cbd2, Te1 şi calul spre f1 şi g3.';
  -- italian-game · Dacă adversarul joacă 4…d5
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b1","to":"d2"}]'::jsonb) where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and variante -> 1 ->> 'final_text' = 'Tu ai făcut rocada, adversarul încă nu. Pune presiune pe pionul de pe e5 şi termină-ţi dezvoltarea cu Cbd2.';
  -- english-opening · Dacă adversarul joacă 3…Cc6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c5","to":"d4","color":"red"}]'::jsonb) where id = '160cbeb7-5e1d-4618-8c5c-1bf98460a7dd' and variante -> 1 ->> 'final_text' = 'Ai scos toate piesele şi treci primul în centru. După cxd4, iei cu calul şi ai mai mult spaţiu.';
  -- english-opening · Dacă adversarul joacă 6…d5
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"e2","to":"e4"}]'::jsonb) where id = '160cbeb7-5e1d-4618-8c5c-1bf98460a7dd' and variante -> 2 ->> 'final_text' = 'Ai un pion în centru, iar adversarul niciunul. Coloanele b şi c sunt deschise pentru turele tale; urmează e4 şi nebunul pe a3 sau b2.';
  -- italian-game · Dacă adversarul joacă 5…Cf6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f2","to":"f4"}]'::jsonb) where id = '2ca90312-d2db-404a-9601-5bc40173ea57' and variante -> 0 ->> 'final_text' = 'Calul de pe e5 nu se poate mişca fără să lase regele în şah. Cu f4 îl ataci încă o dată şi câştigi o piesă.';
  -- italian-game · Când adversarul joacă 3…d6
  update public.opening_lines set final_arrows = '[{"from":"d2","to":"d3"},{"from":"c4","to":"b3"},{"from":"c1","to":"e3"}]'::jsonb where id = '213294aa-6847-4dd1-bc98-b588fd545427' and final_text = 'Planul: d3, Nb3 şi Ne3, ca să-ţi termini dezvoltarea, apoi îţi pui regele la adăpost. Pe flancul damei ai trei pioni contra doi. Pionul pe care l-ai câştigat. Când se schimbă piesele, majoritatea asta devine un pion liber.';
  -- italian-game · Dacă adversarul joacă 4…Cf6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e8","to":"f7","color":"red"},{"from":"d1","to":"f3"}]'::jsonb) where id = '213294aa-6847-4dd1-bc98-b588fd545427' and variante -> 0 ->> 'final_text' = 'După Rxf7 vine Df3+: regele trebuie să se mute, iar calul legat de pe d5 cade.';
  -- italian-game · Dacă adversarul joacă 7…Nxf3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"c1","to":"e3"},{"from":"b1","to":"d2"}]'::jsonb) where id = '213294aa-6847-4dd1-bc98-b588fd545427' and variante -> 2 ->> 'final_text' = 'Ai un pion în plus şi perechea de nebuni. Planul: Ne3 şi Cd2, apoi rocada.';
  -- italian-game · Capcana 3…Cd4 (Blackburne Shilling)
  update public.opening_lines set final_arrows = '[{"from":"d2","to":"d4"},{"from":"e4","to":"e5"},{"from":"c8","to":"e6","color":"red"}]'::jsonb where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and final_text = 'Planul: d4 şi e5, ca să alungi calul de pe f6 şi să deschizi centrul cât regele lui stă pe e8. Dacă apără f7 cu Ne6, schimbi pe e6, iar pionul care ia înapoi rămâne slab. Ai mai multe piese în joc şi un rege mai sigur. Exact ce îţi dă o capcană evitată.';
  -- italian-game · Dacă adversarul joacă 5…Cf6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c1","to":"g5"}]'::jsonb) where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and variante -> 1 ->> 'final_text' = 'Ai aproape toate piesele în joc, iar adversarul a scos doar calul şi dama. Planul: Ng5, apoi tura în centru.';
  -- italian-game · Dacă adversarul joacă 6…c5
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"b1","to":"d2"}]'::jsonb) where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and variante -> 2 ->> 'final_text' = 'Calul de pe f6 e legat de damă, iar adversarul încă nu şi-a scos nebunul de pe f8. Ai mai multe piese în joc: urmează Cd2 şi tura pe coloana c.';
  -- colle-system · Dacă adversarul joacă 2…e6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e2","to":"e3"},{"from":"d1","to":"b3"},{"from":"d1","to":"a4"}]'::jsonb) where id = 'cb9a5ea6-d2c3-4dc8-acaa-4e2b7b9c9ef9' and variante -> 0 ->> 'final_text' = 'Adversarul ia înapoi cu dama şi rămâne cu doi nebuni, dar tu ai un centru solid. Urmează e3 şi Db3 sau Da4, ca să apeşi pe nebunul de pe b4.';
  -- colle-system · Dacă adversarul joacă 4…d6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b1","to":"d2"},{"from":"f1","to":"e1"}]'::jsonb) where id = 'cb9a5ea6-d2c3-4dc8-acaa-4e2b7b9c9ef9' and variante -> 1 ->> 'final_text' = 'Ai pionii pe c3, d4 şi e4 şi toate piesele scoase. Urmează Cbd2 şi Te1; centrul tău e mai mare decât al adversarului.';
  -- colle-system · Dacă adversarul joacă 5…d5
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"c1","to":"b2"},{"from":"c2","to":"c4"},{"from":"f3","to":"e5"}]'::jsonb) where id = 'cb9a5ea6-d2c3-4dc8-acaa-4e2b7b9c9ef9' and variante -> 2 ->> 'final_text' = 'Ai doi nebuni şi o poziţie solidă. Urmează Nb2, c4 şi Ce5, ca în sistemul Colle-Zukertort.';
  -- vienna-game · Dacă adversarul joacă 3…exf4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e2","to":"e5"},{"from":"c1","to":"f4"}]'::jsonb) where id = '5e83ae4c-700e-43d1-b155-660f7c0f46be' and variante -> 0 ->> 'final_text' = 'Ai dat doi pioni, dar piesele tale ies repede: urmează Dxe5+, apoi nebunul de pe c1 ia pionul de pe f4 şi faci rocada mare.';
  -- vienna-game · Dacă adversarul joacă 3…d6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f4","to":"e5"}]'::jsonb) where id = '5e83ae4c-700e-43d1-b155-660f7c0f46be' and variante -> 1 ->> 'final_text' = 'După ce adversarul ia înapoi, pionul de pe e5 rămâne cu un apărător mai puţin. Urmează fxe5, care deschide coloana f pentru tura ta.';
  -- ruy-lopez · Dacă adversarul joacă 4…Nc5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b1","to":"c3"}]'::jsonb) where id = 'bb9e81a3-ffae-46a5-ae3e-7bab12174d9e' and variante -> 0 ->> 'final_text' = 'Pionii tăi de pe d4 şi e5 împing piesele adversarului înapoi. După ce pleacă calul, scoate calul de pe b1 pe c3 şi nebunul pe g5.';
  -- ruy-lopez · Dacă adversarul joacă 4…d6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b1","to":"c3"},{"from":"h2","to":"h3"}]'::jsonb) where id = 'bb9e81a3-ffae-46a5-ae3e-7bab12174d9e' and variante -> 1 ->> 'final_text' = 'Pionii de pe d4 şi e4 îţi dau mai mult spaţiu, iar tura de pe e1 îi sprijină. Urmează Cc3 şi h3, ca să nu-ţi lege nebunul adversarului calul de pe f3.';
  -- ruy-lopez · Dacă adversarul joacă 9…Nc5
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c5","to":"f2","color":"red"}]'::jsonb) where id = 'c3aa691e-0e4b-4338-9605-10bb4648637f' and variante -> 1 ->> 'final_text' = 'Ai o piesă în plus pentru moment, dar adversarul are atac pe coloana f. Joacă atent: regele tău e expus, iar materialul se echilibrează după ce nebunul de pe c5 ia pe f2.';
  -- london-system · Dacă adversarul joacă 2…Cc6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c2","to":"c3"},{"from":"f3","to":"e5"}]'::jsonb) where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and variante -> 0 ->> 'final_text' = 'Ai scos aproape toate piesele, iar pionii de pe d4 şi e3 ţin centrul. Urmează rocada, apoi c3 sau Ce5.';
  -- london-system · Dacă adversarul joacă 4…Nd6
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"f3","to":"e5"}]'::jsonb) where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and variante -> 2 ->> 'final_text' = 'Ai scos toate piesele uşoare, iar centrul e sprijinit de pionii de pe c3, d4 şi e3. Urmează rocada; planul obişnuit e Ce5, cu ochii pe regele adversarului.';
  -- kings-indian-attack · Dacă adversarul joacă 2…e6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e2","to":"e4"},{"from":"f1","to":"e1"}]'::jsonb) where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b' and variante -> 0 ->> 'final_text' = 'Ai aşezarea clasică a Atacului Indian al Regelui. Urmează e4 şi Te1; pionul de pe e4 îţi va da spaţiu pe flancul regelui.';
  -- kings-indian-attack · Dacă adversarul joacă 2…d6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c2","to":"c4"},{"from":"b1","to":"c3"}]'::jsonb) where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b' and variante -> 1 ->> 'final_text' = 'Ai mai mult spaţiu, iar nebunul de pe g2 controlează diagonala lungă. Urmează c4 şi Cc3.';
  -- kings-indian-attack · Dacă adversarul joacă 3…g6
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"d3","to":"d4"},{"from":"f1","to":"e1"},{"from":"b1","to":"d2"}]'::jsonb) where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b' and variante -> 2 ->> 'final_text' = 'Ai pionii pe c3, d3 şi e4, gata pentru d4. Urmează Te1 şi Cbd2.';
  -- dutch-defense · Dacă adversarul joacă 7.Cc3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"e8","to":"h5"},{"from":"f6","to":"e4"},{"from":"h7","to":"h6"}]'::jsonb) where id = '2f936ee8-e9b8-42ba-8583-2809aab2f268' and variante -> 1 ->> 'final_text' = 'Dama ta pregăteşte Dh5, cu atac pe flancul regelui. Urmează Ce4 sau h6, ca să alungi nebunul de pe g5.';
  -- dutch-defense · Dacă adversarul joacă 6.Ng5
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"f6","to":"e4"},{"from":"e6","to":"e5"}]'::jsonb) where id = '2f936ee8-e9b8-42ba-8583-2809aab2f268' and variante -> 2 ->> 'final_text' = 'Ai zidul de pioni pe c6, d5, e6 şi f5. Urmează Ce4, care schimbă sau alungă piesele adversarului, şi e5 la momentul potrivit.';
  -- french-defense · Dacă adversarul joacă 4.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e7","to":"g6"},{"from":"e7","to":"f5"}]'::jsonb) where id = 'f058053d-1f18-4f16-937b-68c50d006d41' and variante -> 0 ->> 'final_text' = 'Pionii de pe c6 şi d5 îţi ţin centrul. Urmează Cg6 sau Cf5, ca să loveşti în pionul de pe e5, şi c5.';
  -- french-defense · Dacă adversarul joacă 5.Nb5
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"g8","to":"e7"},{"from":"e7","to":"f5"}]'::jsonb) where id = 'f058053d-1f18-4f16-937b-68c50d006d41' and variante -> 1 ->> 'final_text' = 'Ai doi nebuni, iar pionul de pe d4 nu mai e sprijinit de un pion. Urmează Ce7 şi Cf5, cu presiune pe d4.';
  -- french-defense · Dacă adversarul joacă 6.Ne2
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"f8","to":"e7"}]'::jsonb) where id = 'f058053d-1f18-4f16-937b-68c50d006d41' and variante -> 2 ->> 'final_text' = 'Ai un pion în plus, iar caii tăi stau în centru. Urmează Ne7 şi rocada; schimbul cailor pe d4 te ajută să simplifici.';
  -- caro-kann-defense · Dacă adversarul joacă 4.Nd3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"d8","to":"b6"},{"from":"g8","to":"e7"}]'::jsonb) where id = '0ad89339-545b-4c60-bf91-b377f2ef47f1' and variante -> 0 ->> 'final_text' = 'Loveşti în baza lanţului de pioni al adversarului, pe d4. Urmează Db6 şi Cge7, cu presiune pe d4.';
  -- caro-kann-defense · Dacă adversarul joacă 5.Nd3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"g8","to":"e7"},{"from":"e7","to":"f5"},{"from":"d8","to":"b6"}]'::jsonb) where id = '0ad89339-545b-4c60-bf91-b377f2ef47f1' and variante -> 1 ->> 'final_text' = 'După ce adversarul ia înapoi, pionul de pe d4 rămâne ţinta pieselor tale. Urmează Cge7, Cf5 şi Db6.';
  -- caro-kann-defense · Dacă adversarul joacă 5.Cc3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"c5","to":"d4"},{"from":"g8","to":"e7"}]'::jsonb) where id = '0ad89339-545b-4c60-bf91-b377f2ef47f1' and variante -> 2 ->> 'final_text' = 'După ce adversarul ia înapoi cu dama, pionul de pe d4 pierde un apărător. Urmează cxd4 şi Cge7.';
  -- caro-kann-defense · Dacă adversarul joacă 4.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"g8","to":"f6"},{"from":"f8","to":"d6"}]'::jsonb) where id = '7d590267-22ca-49ce-b3c6-d667ff34a620' and variante -> 0 ->> 'final_text' = 'Ai dat nebunul pe cal, dar ai un centru solid. Urmează Cf6, Nd6 şi rocada.';
  -- caro-kann-defense · Dacă adversarul joacă 4.Cc3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f8","to":"d6"}]'::jsonb) where id = '7d590267-22ca-49ce-b3c6-d667ff34a620' and variante -> 1 ->> 'final_text' = 'Piesele tale uşoare sunt aproape gata. Urmează Nd6 şi rocada; centrul e echilibrat.';
  -- caro-kann-defense · Dacă adversarul joacă 5.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"d5","to":"c4"}]'::jsonb) where id = '7d590267-22ca-49ce-b3c6-d667ff34a620' and variante -> 2 ->> 'final_text' = 'Urmează rocada şi dxc4, cu joc împotriva pionului de pe d4.';
  -- dutch-defense · Dacă adversarul joacă 4.c4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e7","to":"e5"},{"from":"d8","to":"a5"},{"from":"d8","to":"c7"}]'::jsonb) where id = '4bdfb2a3-83e3-4f7b-9cd7-0dc83ea8baee' and variante -> 0 ->> 'final_text' = 'Ai aşezarea Leningrad: nebunul de pe g7 controlează diagonala lungă, iar pionii pregătesc e5. Urmează Da5 sau Dc7, apoi e5.';
  -- dutch-defense · Dacă adversarul joacă 6.c3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f6","to":"e4"}]'::jsonb) where id = '4bdfb2a3-83e3-4f7b-9cd7-0dc83ea8baee' and variante -> 1 ->> 'final_text' = 'Pionii de pe c6, d5 şi f5 opresc e4, iar dacă adversarul schimbă pe d7, piesele tale rămân bine aşezate. Urmează Ce4.';
  -- french-defense · Dacă adversarul joacă 5.Nd3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f7","to":"f6"}]'::jsonb) where id = '07bb5d3e-c78d-4766-81ba-e05f3d0229a1' and variante -> 0 ->> 'final_text' = 'După ce adversarul ia înapoi, presiunea ta pe d4 rămâne. Urmează f6, ca să loveşti şi în pionul de pe e5.';
  -- french-defense · Dacă adversarul joacă 5.Cgf3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f7","to":"f6"}]'::jsonb) where id = '07bb5d3e-c78d-4766-81ba-e05f3d0229a1' and variante -> 1 ->> 'final_text' = 'După ce adversarul ia înapoi, dama, calul şi pionii tăi ţintesc d4. Urmează f6, ca să loveşti şi în pionul de pe e5.';
  -- french-defense · Dacă adversarul joacă 4.Nd3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"f8","to":"b4"},{"from":"f8","to":"e7"},{"from":"b8","to":"c6"}]'::jsonb) where id = '07bb5d3e-c78d-4766-81ba-e05f3d0229a1' and variante -> 2 ->> 'final_text' = 'După ce adversarul ia înapoi cu nebunul, pionul de pe d4 rămâne singur în centru. Urmează Nb4+ sau Ne7, rocada şi calul de pe b8 spre c6.';
  -- kings-indian-defense · Dacă adversarul joacă 7.e5
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"c3","to":"b2"}]'::jsonb) where id = 'b985052e-248e-4d10-ab41-d697fc7c7c48' and variante -> 2 ->> 'final_text' = 'Materialul e egal, plus un pion pentru tine, iar pionul de pe c3 ameninţă să ia pe b2. Adversarul are regele în centru şi multe slăbiciuni.';
  -- kings-indian-defense · Dacă adversarul joacă 6.Nd3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f6","to":"h5"},{"from":"c7","to":"c5"}]'::jsonb) where id = 'e9aa4ada-d437-4d60-a738-5be7d95f0738' and variante -> 0 ->> 'final_text' = 'Calul de pe c3 trebuie să plece, iar pionul tău de pe d4 stă înfipt în tabăra adversarului. Urmează Ch5 sau c5, ca să-l sprijini.';
  -- kings-indian-defense · Dacă adversarul joacă 7.Cge2
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f7","to":"f5"},{"from":"b7","to":"b5"}]'::jsonb) where id = 'e9aa4ada-d437-4d60-a738-5be7d95f0738' and variante -> 1 ->> 'final_text' = 'Nebunul de pe g7 ţinteşte pe diagonala lungă calul de pe c3, pe care îl atacă şi dama de pe a5. Urmează f5 sau b5.';
  -- kings-indian-defense · Dacă adversarul joacă 7.dxc5
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"f6","to":"d7"},{"from":"c8","to":"e6"}]'::jsonb) where id = 'e9aa4ada-d437-4d60-a738-5be7d95f0738' and variante -> 2 ->> 'final_text' = 'Adversarul ia înapoi cu regele sau cu calul. Ai un pion mai puţin, dar piesele tale sunt mai active; urmează Cd7 sau Ne6.';
  -- nimzo-indian-defense · Dacă adversarul joacă 5.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b7","to":"b6"},{"from":"c8","to":"b7"}]'::jsonb) where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3' and variante -> 0 ->> 'final_text' = 'După ce adversarul ia înapoi, pionul de pe d4 rămâne singur în centru. Urmează b6 şi Nb7, apoi piesele tale ţintesc d4.';
  -- nimzo-indian-defense · Dacă adversarul joacă 6.Ce2
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b4","to":"d6"},{"from":"b7","to":"b6"},{"from":"c8","to":"b7"}]'::jsonb) where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3' and variante -> 1 ->> 'final_text' = 'Pionul de pe d4 a rămas singur, iar piesele tale îl vor ataca. Urmează Nd6, b6 şi Nb7.';
  -- nimzo-indian-defense · Dacă adversarul joacă 6.cxd5
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"b8","to":"d7"}]'::jsonb) where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3' and variante -> 2 ->> 'final_text' = 'Ai o poziţie solidă, cu pionii pe c6 şi d5. Urmează Cbd7, apoi calul spre f8 şi g6, cu joc pe flancul regelui.';
  -- nimzo-indian-defense · Dacă adversarul joacă 6.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"d8","to":"a5"},{"from":"b7","to":"b6"}]'::jsonb) where id = '239609fd-3254-4094-9d21-0de5eaf9a40a' and variante -> 0 ->> 'final_text' = 'Pionii adversarului de pe c3 şi c4 sunt ţinte. Urmează Da5 şi b6, cu presiune pe flancul damei.';
  -- nimzo-indian-defense · Dacă adversarul joacă 6.e3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b8","to":"d7"},{"from":"d8","to":"c7"}]'::jsonb) where id = '239609fd-3254-4094-9d21-0de5eaf9a40a' and variante -> 1 ->> 'final_text' = 'Nebunul de pe b7 ţinteşte e4, iar pionii dublaţi ai adversarului pe coloana c sunt ţinte. Urmează Cbd7 şi Dc7.';
  -- slav-defense · Dacă adversarul joacă 5.e4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f8","to":"e7"}]'::jsonb) where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa' and variante -> 0 ->> 'final_text' = 'Ai un pion în plus, iar calul adversarului de pe a2 stă prost. Urmează Ne7 şi rocada.';
  -- slav-defense · Dacă adversarul joacă 5.e3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c8","to":"b7"},{"from":"b8","to":"d7"},{"from":"c6","to":"c5"}]'::jsonb) where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa' and variante -> 1 ->> 'final_text' = 'Calul adversarului de pe a2 e închis de pionul tău de pe b4. Urmează Nb7, Cbd7 şi c5.';
  -- slav-defense · Dacă adversarul joacă 6.Ng5
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"d8","to":"a5"},{"from":"d8","to":"c7"}]'::jsonb) where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa' and variante -> 2 ->> 'final_text' = 'Ai scos toate piesele uşoare, iar nebunul de pe f5 stă în afara lanţului de pioni. Urmează rocada şi Da5 sau Dc7.';
  -- slav-defense · Dacă adversarul joacă 4.Ng5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e7","to":"e6"},{"from":"c8","to":"b7"}]'::jsonb) where id = '1c6d1336-e912-47c0-a711-99990fd2f9d5' and variante -> 0 ->> 'final_text' = 'Ai doi pioni în plus, iar nebunul de pe g5 e atacat. Scoate repede restul pieselor: e6, Nb7 şi rocada.';
  -- slav-defense · Dacă adversarul joacă 4.e3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f8","to":"e7"},{"from":"f8","to":"d6"}]'::jsonb) where id = '1c6d1336-e912-47c0-a711-99990fd2f9d5' and variante -> 1 ->> 'final_text' = 'Nebunii de câmpuri albe s-au schimbat, iar poziţia ta e solidă. Urmează Ne7 sau Nd6 şi rocada.';
  -- slav-defense · Dacă adversarul joacă 5.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"a8","to":"c8"}]'::jsonb) where id = '1c6d1336-e912-47c0-a711-99990fd2f9d5' and variante -> 2 ->> 'final_text' = 'Poziţia e simetrică şi liniştită. După rocadă, legarea dispare; urmează Tc8, pe coloana deschisă.';
  -- slav-defense · Dacă adversarul joacă 5.Ng5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"d5","to":"c4"},{"from":"b7","to":"b5"},{"from":"e6","to":"e5"}]'::jsonb) where id = '39397fab-0d28-42d2-adc8-68b3202195c9' and variante -> 0 ->> 'final_text' = 'Ai o poziţie solidă, fără slăbiciuni. Urmează dxc4 şi b5, sau e5, ca să-ţi eliberezi nebunul de pe c8.';
  -- slav-defense · Dacă adversarul joacă 6.Nd3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c8","to":"b7"},{"from":"f8","to":"e7"}]'::jsonb) where id = '39397fab-0d28-42d2-adc8-68b3202195c9' and variante -> 1 ->> 'final_text' = 'Asta e varianta Meran: ai spaţiu pe flancul damei, iar nebunul de pe c8 iese pe b7. Urmează Nb7 şi Ne7.';
  -- slav-defense · Dacă adversarul joacă 6.Ne2
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"e6","to":"e5"}]'::jsonb) where id = '39397fab-0d28-42d2-adc8-68b3202195c9' and variante -> 2 ->> 'final_text' = 'După ce adversarul ia înapoi cu nebunul, loveşti în centru cu e5. Tura de pe e8 sprijină împingerea.';
  -- pirc-defense · Dacă adversarul joacă 5.e5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b8","to":"c6"},{"from":"c8","to":"g4"}]'::jsonb) where id = '51608007-6b6c-4849-b29d-0daad96c56b5' and variante -> 0 ->> 'final_text' = 'După ce adversarul ia înapoi, centrul lui va fi ţinta pieselor tale. Urmează Cc6 şi Ng4, cu presiune pe d4 şi e5.';
  -- pirc-defense · Dacă adversarul joacă 6.Nd3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b7","to":"b5"},{"from":"f8","to":"e8"}]'::jsonb) where id = '51608007-6b6c-4849-b29d-0daad96c56b5' and variante -> 1 ->> 'final_text' = 'Coloana e e deschisă, iar nebunul de pe g7 controlează diagonala lungă. Urmează b5 şi Te8.';
  -- pirc-defense · Dacă adversarul joacă 5.f3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c7","to":"c6"},{"from":"a7","to":"a6"},{"from":"b7","to":"b5"}]'::jsonb) where id = '3f3424a5-2bcf-44d7-98d1-88c8f304a558' and variante -> 0 ->> 'final_text' = 'Regii stau pe flancuri opuse. Atacul tău vine pe flancul damei: c6 sau a6 şi b5, spre regele adversarului de pe c1.';
  -- pirc-defense · Dacă adversarul joacă 5.Nd3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"e7","to":"e5"}]'::jsonb) where id = '3f3424a5-2bcf-44d7-98d1-88c8f304a558' and variante -> 1 ->> 'final_text' = 'După ce adversarul ia înapoi, ai doi nebuni, iar cel de pe g7 pune presiune pe d4. Urmează e5.';
  -- pirc-defense · Dacă adversarul face rocada mare la mutarea 6
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"b6","to":"c4"},{"from":"b5","to":"b4"}]'::jsonb) where id = '3f3424a5-2bcf-44d7-98d1-88c8f304a558' and variante -> 2 ->> 'final_text' = 'Regele tău stă încă în centru, aşa că atacul tău trebuie să vină repede: Cc4, b4 şi dama spre regele adversarului.';
  -- alekhine-defense · Dacă adversarul joacă 6.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c7","to":"c5"},{"from":"b8","to":"c6"}]'::jsonb) where id = '1c4b08da-030d-4239-b4c3-7cc5f1acad00' and variante -> 0 ->> 'final_text' = 'Adversarul are un centru mare, cu patru pioni, dar trebuie să-l apere. Urmează c5 sau Cc6, ca să loveşti în d4.';
  -- alekhine-defense · Dacă adversarul joacă 6.Cc3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c7","to":"c5"},{"from":"b8","to":"c6"}]'::jsonb) where id = '1c4b08da-030d-4239-b4c3-7cc5f1acad00' and variante -> 1 ->> 'final_text' = 'Adversarul are un centru mare, cu patru pioni, dar trebuie să-l apere. Urmează c5 sau Cc6, ca să loveşti în d4.';
  -- alekhine-defense · Dacă adversarul joacă 5.Nc4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c7","to":"c5"},{"from":"b8","to":"c6"}]'::jsonb) where id = '33368253-af12-4e48-a7d6-4b0d729883ee' and variante -> 0 ->> 'final_text' = 'Adversarul a împins pionii de pe flancul regelui şi şi-a slăbit regele. Ai doi nebuni; urmează c5 şi Cc6, ca să loveşti în centru.';
  -- alekhine-defense · Dacă adversarul joacă 5.h3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"d8","to":"h4"},{"from":"f8","to":"c5"}]'::jsonb) where id = '33368253-af12-4e48-a7d6-4b0d729883ee' and variante -> 1 ->> 'final_text' = 'Pionul de pe e5 a rămas fără sprijin şi e ţinta calului de pe c6. Urmează Dh4 sau Nc5, apoi rocada mare.';
  -- queens-gambit · Dacă adversarul joacă 3…e6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c1","to":"a3"}]'::jsonb) where id = '50eb2fb8-dd83-4d80-8404-ce62e62d6329' and variante -> 0 ->> 'final_text' = 'Dacă pionul de pe b5 cade, şi cel de pe c4 rămâne fără apărare. Ai un centru mare, cu pionii pe c3, d4 şi e4, iar nebunul de pe c1 poate ieşi pe a3.';
  -- colle-system · Dacă adversarul joacă 5…cxd4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f3","to":"e5"},{"from":"f2","to":"f4"}]'::jsonb) where id = '24755074-e07c-438e-a60f-e91f89c38e62' and variante -> 0 ->> 'final_text' = 'Ai aşezarea Colle-Zukertort: nebunii de pe b2 şi d3 ţintesc spre regele adversarului. Urmează Ce5 şi f4.';
  -- colle-system · Dacă adversarul joacă 6…cxd4
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b1","to":"d2"},{"from":"f2","to":"f4"}]'::jsonb) where id = '24755074-e07c-438e-a60f-e91f89c38e62' and variante -> 1 ->> 'final_text' = 'Calul de pe e5 şi nebunul de pe d3 ţintesc spre regele adversarului. Urmează Cd2 şi f4, ca să sprijini calul.';
  -- colle-system · Dacă adversarul joacă 6…Ne7
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"d1","to":"g4"},{"from":"d1","to":"h5"}]'::jsonb) where id = '24755074-e07c-438e-a60f-e91f89c38e62' and variante -> 2 ->> 'final_text' = 'Calul de pe f6 trebuie să plece, iar pionul de pe e5 îţi dă spaţiu pe flancul regelui. Urmează Dg4 sau Dh5, cu nebunul de pe d3 în atac.';
  -- vienna-game · Dacă adversarul joacă 4…Cf6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"g3","to":"g4"},{"from":"e2","to":"g3"}]'::jsonb) where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0' and variante -> 1 ->> 'final_text' = 'Urmează g4, care alungă nebunul de pe h5, apoi Cg3 şi f4. Planul tău e un atac cu pionii pe flancul regelui.';
  -- vienna-game · Dacă adversarul joacă 5…Ng4
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"c1","to":"e3"},{"from":"d1","to":"d2"}]'::jsonb) where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0' and variante -> 2 ->> 'final_text' = 'Calul de pe g3 poate sări pe f5, iar pionii de pe g4 şi h3 îţi dau spaţiu pe flancul regelui. Urmează Ne3 şi Dd2.';
  -- caro-kann-defense · Dacă adversarul joacă 6.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f8","to":"e7"},{"from":"c6","to":"c5"}]'::jsonb) where id = '70abe751-e636-4b73-8388-c6400978633d' and variante -> 0 ->> 'final_text' = 'Ai o poziţie Caro-Kann solidă, fără slăbiciuni. Urmează Ne7 şi rocada, apoi c5, ca să loveşti în centru.';
  -- caro-kann-defense · Dacă adversarul joacă 5.Cg5
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"g8","to":"f6"},{"from":"f8","to":"d6"}]'::jsonb) where id = '70abe751-e636-4b73-8388-c6400978633d' and variante -> 1 ->> 'final_text' = 'Ai o piesă în plus pentru doi pioni. Regele tău stă pe f7, dar e în siguranţă: urmează Cgf6, Nd6 şi, când poţi, regele pe g8.';
  -- caro-kann-defense · Dacă adversarul joacă 7.h5
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"g8","to":"f6"},{"from":"d8","to":"c7"}]'::jsonb) where id = '70abe751-e636-4b73-8388-c6400978633d' and variante -> 2 ->> 'final_text' = 'Pionul de pe h5 îi dă adversarului spaţiu, dar poate deveni şi ţintă. Urmează Cgf6, Dc7 şi rocada mare.';
  -- kings-indian-defense · Dacă adversarul joacă 6.Nd3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f6","to":"h7"},{"from":"f6","to":"d7"},{"from":"f7","to":"f5"}]'::jsonb) where id = '0b1ab8a9-3ffb-4927-b8c7-8c9b787acd61' and variante -> 0 ->> 'final_text' = 'Centrul e închis, aşa că atacul tău vine pe flancul regelui: Ch7 sau Cd7, apoi f5.';
  -- kings-indian-defense · Dacă adversarul joacă 6.Ng5
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"h5","to":"g3"},{"from":"f7","to":"f5"}]'::jsonb) where id = '0b1ab8a9-3ffb-4927-b8c7-8c9b787acd61' and variante -> 1 ->> 'final_text' = 'Ai împins doi pioni pe flancul regelui ca să alungi nebunul; acum calul de pe h5 îl poate schimba. Urmează Cxg3 şi f5.';
  -- alekhine-defense · Dacă adversarul joacă 6.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b8","to":"c6"},{"from":"e7","to":"f6"}]'::jsonb) where id = '890193ea-a5d2-4729-9f0f-fb7533572b17' and variante -> 0 ->> 'final_text' = 'Calul de pe f3 e legat, aşa că pionul de pe d4 are un apărător mai slab. Urmează Cc6 şi Nf6, cu presiune pe d4.';
  -- alekhine-defense · Dacă adversarul joacă 7.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"f8","to":"e8"},{"from":"d6","to":"d5"}]'::jsonb) where id = '890193ea-a5d2-4729-9f0f-fb7533572b17' and variante -> 1 ->> 'final_text' = 'Nebunii de pe f6 şi g4 ţintesc amândoi d4, iar calul de pe c6 îi ajută. Urmează Te8 şi d5, ca să loveşti în centru.';
  -- kings-indian-attack · Dacă adversarul joacă 3…Cf6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e2","to":"e4"},{"from":"d1","to":"e1"},{"from":"f1","to":"e1"}]'::jsonb) where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0' and variante -> 0 ->> 'final_text' = 'Urmează e4, cu care deschizi centrul, apoi De1 sau Te1, ca să sprijini pionul.';
  -- kings-indian-attack · Dacă adversarul joacă 3…Nf5
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"e2","to":"e4"}]'::jsonb) where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0' and variante -> 1 ->> 'final_text' = 'Urmează e4, care loveşte în nebunul de pe f5 şi în pionul de pe d5. Adversarul trebuie să decidă ce face cu centrul.';
  -- dutch-defense · Dacă adversarul joacă 3.e3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"f6","to":"e4"}]'::jsonb) where id = '6b730897-0f0b-4dce-b616-16ffdba8a9e6' and variante -> 0 ->> 'final_text' = 'Nebunul de pe b7 şi pionul de pe f5 controlează câmpul e4, unde adversarul ar vrea să împingă. Urmează rocada şi Ce4.';
  -- dutch-defense · Dacă adversarul joacă 3.Nf4
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c8","to":"b7"},{"from":"f6","to":"e4"}]'::jsonb) where id = '6b730897-0f0b-4dce-b616-16ffdba8a9e6' and variante -> 1 ->> 'final_text' = 'Ai o poziţie solidă: regele e la adăpost, iar câmpul e4 e sub controlul pionului de pe f5. Urmează Nb7 şi Ce4.';
  -- dutch-defense · Dacă adversarul joacă 5.c4
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"b8","to":"c6"},{"from":"e6","to":"e5"}]'::jsonb) where id = '6b730897-0f0b-4dce-b616-16ffdba8a9e6' and variante -> 2 ->> 'final_text' = 'După ce adversarul ia înapoi, ai mai puţine piese de apărat. Urmează Cc6 şi e5, ca să loveşti în centru.';
  -- french-defense · Dacă adversarul joacă 4.exd5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c8","to":"g4"},{"from":"c8","to":"f5"},{"from":"b8","to":"c6"}]'::jsonb) where id = '18d5cbda-3b68-4b37-9212-a7c7cbd5ba0b' and variante -> 0 ->> 'final_text' = 'Poziţia e simetrică şi liniştită. Planul: Ng4 sau Nf5, apoi calul de pe b8 pe c6 sau d7.';
  -- french-defense · Dacă adversarul joacă 5.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"e7","to":"f5"}]'::jsonb) where id = '18d5cbda-3b68-4b37-9212-a7c7cbd5ba0b' and variante -> 2 ->> 'final_text' = 'Ai doi nebuni şi presiune pe d4. Urmează rocada şi Cf5, care ţinteşte încă o dată d4.';
  -- pirc-defense · Dacă adversarul joacă 5.Nc4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b8","to":"c6"},{"from":"c8","to":"g4"}]'::jsonb) where id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567' and variante -> 0 ->> 'final_text' = 'Materialul e egal, iar nebunul de pe g7 pune presiune pe pionul de pe d4. Dama ta stă în centru; urmează Cc6 sau Ng4.';
  -- pirc-defense · Dacă adversarul joacă 5.Nd3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"e7","to":"e5"}]'::jsonb) where id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567' and variante -> 1 ->> 'final_text' = 'După ce adversarul ia înapoi, ai doi nebuni, iar cel de pe g7 ţinteşte d4. Urmează e5, ca să loveşti în centru.';
  -- pirc-defense · Dacă adversarul joacă 7.h3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"f8","to":"d8"},{"from":"d7","to":"c5"}]'::jsonb) where id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567' and variante -> 2 ->> 'final_text' = 'Centrul e echilibrat. Urmează Td8, pe coloana deschisă, apoi calul de pe d7 spre c5 sau f8.';
  -- london-system · Dacă adversarul joacă 3…Cf6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c2","to":"c3"},{"from":"c2","to":"c4"}]'::jsonb) where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a' and variante -> 0 ->> 'final_text' = 'Ambii regi sunt la adăpost. Pionii de pe d4 şi e3 ţin centrul, iar nebunul de pe f4 nu poate fi alungat uşor. Urmează c3 sau c4, apoi calul de pe b1 în joc.';
  -- london-system · Dacă adversarul joacă 4…Cd7
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"b1","to":"d2"}]'::jsonb) where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a' and variante -> 2 ->> 'final_text' = 'Ai o poziţie solidă: regele e la adăpost, iar pionii de pe c3, d4 şi e3 ţin centrul. Scoate calul de pe b1 pe d2, apoi caută un loc bun pentru damă.';
  -- sicilian-defense · Dacă adversarul joacă 6.Ng5
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"a8","to":"c8"}]'::jsonb) where id = '8eac1248-86b5-48ba-9267-451885085fb4' and variante -> 0 ->> 'final_text' = 'Nebunii de câmpuri albe s-au schimbat şi toate piesele tale sunt scoase. Urmează Tc8 şi dama pe a5 sau b6, cu joc pe coloana c.';
  -- sicilian-defense · Dacă adversarul joacă 6.Ne3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b5","to":"b4"},{"from":"c8","to":"b7"}]'::jsonb) where id = '8eac1248-86b5-48ba-9267-451885085fb4' and variante -> 1 ->> 'final_text' = 'Regii stau pe flancuri opuse, aşa că totul ţine de viteză. Urmează b4, care alungă calul de pe c3, şi Nb7.';
  -- scandinavian-defense · Dacă adversarul joacă 3.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"e7","to":"e5"},{"from":"g8","to":"f6"}]'::jsonb) where id = '37b2c1b0-f77a-4775-978e-c72835e5f1bc' and variante -> 0 ->> 'final_text' = 'Regii stau pe flancuri opuse. Planul tău: e5 şi Cf6, apoi pionii de pe flancul regelui pornesc spre regele adversarului.';
  -- scandinavian-defense · Dacă adversarul joacă 4.Cf3
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"e7","to":"e6"},{"from":"f8","to":"e7"},{"from":"f8","to":"d6"}]'::jsonb) where id = '37b2c1b0-f77a-4775-978e-c72835e5f1bc' and variante -> 1 ->> 'final_text' = 'Schimbă caii pe e4 când poţi şi termină scoaterea pieselor: e6, Ne7 sau Nd6 şi rocada.';
  -- scandinavian-defense · Dacă adversarul joacă 5.Nd2
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"e7","to":"e5"},{"from":"e7","to":"e6"}]'::jsonb) where id = '37b2c1b0-f77a-4775-978e-c72835e5f1bc' and variante -> 2 ->> 'final_text' = 'Ai toate piesele în joc şi presiune pe d4. Urmează e5 sau e6, apoi nebunul de pe f8 iese în joc.';
  -- scandinavian-defense · Dacă adversarul joacă 4.c4
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"b7","to":"b6"},{"from":"c8","to":"b7"},{"from":"c7","to":"c5"}]'::jsonb) where id = '5b266987-3697-45b7-b0e8-fe1a6f094e14' and variante -> 0 ->> 'final_text' = 'Adversarul are mai mult spaţiu în centru, dar poziţia ta e solidă. Urmează b6 şi Nb7, apoi c5, ca să loveşti în d4.';
  -- scandinavian-defense · Dacă adversarul joacă 5.c4
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"b8","to":"c6"}]'::jsonb) where id = '5b266987-3697-45b7-b0e8-fe1a6f094e14' and variante -> 1 ->> 'final_text' = 'Nebunii de pe g7 şi g4 ţintesc pionul de pe d4. Urmează Cc6, cu încă o piesă pe d4.';
  -- scandinavian-defense · Dacă adversarul joacă 5.Nc4
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"d5","to":"b6"},{"from":"c8","to":"g4"}]'::jsonb) where id = '5b266987-3697-45b7-b0e8-fe1a6f094e14' and variante -> 2 ->> 'final_text' = 'Ai scos toate piesele şi ai făcut rocada. Urmează Cb6, care atacă nebunul de pe c4, şi Ng4.';
  -- scandinavian-defense · Dacă adversarul joacă 4.Cc3
  update public.opening_lines set variante = jsonb_set(variante, array['2', 'final_arrows'], '[{"from":"f8","to":"c5"},{"from":"f8","to":"e7"}]'::jsonb) where id = '54d6fcce-ab12-44b2-a8f4-3c88d5a8b461' and variante -> 2 ->> 'final_text' = 'Materialul e egal şi centrul s-a golit. Ai grijă de damă, care va fi atacată: urmează Nc5 sau Ne7 şi rocada cât mai repede.';
  -- kings-gambit · Dacă adversarul joacă 3…d6
  update public.opening_lines set variante = jsonb_set(variante, array['0', 'final_arrows'], '[{"from":"c1","to":"f4"}]'::jsonb) where id = '23dc09de-9621-4448-b407-c112249bf892' and variante -> 0 ->> 'final_text' = 'Dama adversarului trebuie să plece, iar pionul de pe f4 e atacat de dama ta şi de pionul de pe g3. Ai doi pioni în centru şi doi nebuni; urmează Nxf4 şi rocada.';
  -- kings-gambit · Dacă adversarul joacă 3…Cc6
  update public.opening_lines set variante = jsonb_set(variante, array['1', 'final_arrows'], '[{"from":"c1","to":"f4"}]'::jsonb) where id = '23dc09de-9621-4448-b407-c112249bf892' and variante -> 1 ->> 'final_text' = 'Dama adversarului a ieşit devreme şi va mai fi alungată. Ai un pion mai puţin, dar urmează rocada, iar nebunul de pe c1 ia pionul de pe f4.';

  -- Dovada: câte finaluri au acum săgeţi.
  select (select count(*) from public.opening_lines where jsonb_array_length(coalesce(final_arrows, '[]'::jsonb)) > 0)
       + (select count(*) from public.middlegame_plans where jsonb_array_length(coalesce(final_arrows, '[]'::jsonb)) > 0)
       + (select count(*) from public.opening_lines l, jsonb_array_elements(l.variante) v
           where jsonb_array_length(coalesce(v -> 'final_arrows', '[]'::jsonb)) > 0)
    into v_n;
  if v_n < 169 then
    raise exception '162: doar % finaluri au săgeţi, aşteptam cel puţin 169', v_n;
  end if;
  raise notice '162: % finaluri au acum săgeţi', v_n;
end $$;
