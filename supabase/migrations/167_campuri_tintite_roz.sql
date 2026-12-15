-- 167: Giuoco Piano, varianta cu 9…Ch5: textul utilizatorului la Ca5 / Nd3, cu h7 în roz;
-- apoi regula culorilor aplicată retroactiv: orice câmp numit „ţintit” sau „sub presiune”
-- (ţinteşte / ţintind / vizează / presiune pe / pune … sub presiune) se vede pe tablă.
-- Câmp cu piesă → roz (move_marks[p].squares); câmp gol → control (albastru).
-- Lista vine din scripts/verificari/campuri-tintite.mjs (76 de chei, 63 de linii).

do $$
declare
  v_i int;
  v_19 text := 'Negrul mută calul pe marginea tablei şi contraatacă nebunul de pe c4. Nu ne deranjează să îl retragem, fiindcă mutarea aceasta face oricum parte din plan. Punem astfel presiune pe pionul de pe h7.';
begin
  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
     and e.v ->> 'nume' = 'Dacă adversarul joacă 9…Ch5';
  if v_i is null then raise exception '167: varianta 9…Ch5 nu s-a găsit'; end if;
  update public.opening_lines
     set variante = jsonb_set(variante, array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '20') || jsonb_build_object('19', v_19))
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
end $$;

-- vienna-game · Viena Clasică: Cc3, Nc4 / Dacă adversarul joacă 3…Nc5
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"8":{"squares":["f2"]}}'::jsonb)
  where id = '7097c1e5-0444-4545-94b7-8771dc21ab8b' and variante->0->>'nume' = 'Dacă adversarul joacă 3…Nc5';

-- kings-gambit · Gambitul Regelui Acceptat: Bishop's Gambit / Dacă adversarul joacă 3…Dh4
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"10":{"squares":["d4"]}}'::jsonb)
  where id = '8ea3598d-4f6d-4d99-b1ba-d14543dacb18' and variante->0->>'nume' = 'Dacă adversarul joacă 3…Dh4';

-- kings-gambit · Gambitul Regelui Acceptat: Bishop's Gambit / Dacă adversarul joacă 3…d6
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"10":{"squares":["f4"]}}'::jsonb)
  where id = '8ea3598d-4f6d-4d99-b1ba-d14543dacb18' and variante->1->>'nume' = 'Dacă adversarul joacă 3…d6';

-- italian-game · Gambitul Evans (vs Nc5, cu b4)
update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"18":{"control":["e4"],"squares":["f7"]}}'::jsonb where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4';

-- italian-game · Apărarea celor doi cai (varianta liniştită cu d3) / Dacă adversarul joacă 4…d5
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"final":{"squares":["e5"]}}'::jsonb)
  where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and variante->1->>'nume' = 'Dacă adversarul joacă 4…d5';

-- london-system · Linia Clasică (vs d5, Cf6) / Dacă adversarul joacă 2…e6
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"8":{"squares":["h7"]}}'::jsonb)
  where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and variante->1->>'nume' = 'Dacă adversarul joacă 2…e6';

-- london-system · Linia Clasică (vs d5, Cf6) / Dacă adversarul joacă 4…Nd6
update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"14":{"squares":["d4"]}}'::jsonb)
  where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and variante->2->>'nume' = 'Dacă adversarul joacă 4…Nd6';

-- dutch-defense · Varianta Stonewall: d5, e6, f5
update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"19":{"squares":["e2","e4"]}}'::jsonb where id = '2f936ee8-e9b8-42ba-8583-2809aab2f268';

-- french-defense · Varianta Avans: c5 timpuriu / Dacă adversarul joacă 5.Nb5
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"final":{"squares":["d4"]}}'::jsonb)
  where id = 'f058053d-1f18-4f16-937b-68c50d006d41' and variante->1->>'nume' = 'Dacă adversarul joacă 5.Nb5';

-- french-defense · Varianta Avans: c5 timpuriu / Dacă adversarul joacă 6.Ne2
update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"13":{"squares":["d4"]},"15":{"squares":["d4"]}}'::jsonb)
  where id = 'f058053d-1f18-4f16-937b-68c50d006d41' and variante->2->>'nume' = 'Dacă adversarul joacă 6.Ne2';

-- caro-kann-defense · Varianta Avans
update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"11":{"squares":["d4","e5"]}}'::jsonb where id = '0ad89339-545b-4c60-bf91-b377f2ef47f1';

-- caro-kann-defense · Varianta Avans / Dacă adversarul joacă 4.Nd3
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"13":{"squares":["d4"]},"final":{"squares":["d4"]}}'::jsonb)
  where id = '0ad89339-545b-4c60-bf91-b377f2ef47f1' and variante->0->>'nume' = 'Dacă adversarul joacă 4.Nd3';

-- caro-kann-defense · Varianta Avans / Dacă adversarul joacă 5.Nd3
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"13":{"squares":["d4"]}}'::jsonb)
  where id = '0ad89339-545b-4c60-bf91-b377f2ef47f1' and variante->1->>'nume' = 'Dacă adversarul joacă 5.Nd3';

-- caro-kann-defense · Varianta Schimb (exd5)
update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"15":{"squares":["d4"]}}'::jsonb where id = '7d590267-22ca-49ce-b3c6-d667ff34a620';

-- dutch-defense · Varianta Leningrad: g6, Ng7 / Dacă adversarul joacă 8.Te1
update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"15":{"squares":["c4"]}}'::jsonb)
  where id = '4bdfb2a3-83e3-4f7b-9cd7-0dc83ea8baee' and variante->2->>'nume' = 'Dacă adversarul joacă 8.Te1';

-- french-defense · Tarrasch (Cf6) / Dacă adversarul joacă 5.Nd3
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"11":{"squares":["d4"]},"13":{"squares":["d4","b2"]}}'::jsonb)
  where id = '07bb5d3e-c78d-4766-81ba-e05f3d0229a1' and variante->0->>'nume' = 'Dacă adversarul joacă 5.Nd3';

-- french-defense · Tarrasch (Cf6) / Dacă adversarul joacă 5.Cgf3
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"11":{"squares":["d4"]},"13":{"squares":["d4","b2"]},"final":{"squares":["d4"]}}'::jsonb)
  where id = '07bb5d3e-c78d-4766-81ba-e05f3d0229a1' and variante->1->>'nume' = 'Dacă adversarul joacă 5.Cgf3';

-- french-defense · Winawer (Nb4) / Dacă adversarul joacă 5.Cf3
update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"final":{"squares":["d4"]}}'::jsonb)
  where id = '18d5cbda-3b68-4b37-9212-a7c7cbd5ba0b' and variante->2->>'nume' = 'Dacă adversarul joacă 5.Cf3';

-- italian-game · Giuoco Piano cu 4…d6
update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"final":{"squares":["b7","f7"]}}'::jsonb where id = '36abf5fd-28be-447d-a930-a18376a3111e';

-- italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…Nxc3+
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"final":{"squares":["f7"]}}'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->1->>'nume' = 'Dacă adversarul joacă 7…Nxc3+';

-- italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…Cge7
update opening_lines set variante = jsonb_set(variante, '{6,move_marks}', coalesce(variante->6->'move_marks', '{}'::jsonb) || '{"14":{"squares":["f7"]},"final":{"squares":["g8"]}}'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->6->>'nume' = 'Dacă adversarul joacă 7…Cge7';

-- italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 8…Nxf3
update opening_lines set variante = jsonb_set(variante, '{9,move_marks}', coalesce(variante->9->'move_marks', '{}'::jsonb) || '{"16":{"squares":["f7"]}}'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->9->>'nume' = 'Dacă adversarul joacă 8…Nxf3';

-- italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 8…h6
update opening_lines set variante = jsonb_set(variante, '{10,move_marks}', coalesce(variante->10->'move_marks', '{}'::jsonb) || '{"22":{"squares":["e4"]}}'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->10->>'nume' = 'Dacă adversarul joacă 8…h6';

-- italian-game · Giuoco Piano cu 4…d6 / Dacă adversarul joacă 9…De7
update opening_lines set variante = jsonb_set(variante, '{12,move_marks}', coalesce(variante->12->'move_marks', '{}'::jsonb) || '{"18":{"squares":["e4"]}}'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->12->>'nume' = 'Dacă adversarul joacă 9…De7';

-- italian-game · Giuoco Piano (vs Nc5) (continuare)
update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"3":{"squares":["e7"]}}'::jsonb where id = '9ceb23a9-1feb-49ba-8334-9609d1125087';

-- italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 9…Ch5
update opening_lines set variante = jsonb_set(variante, '{4,move_marks}', coalesce(variante->4->'move_marks', '{}'::jsonb) || '{"20":{"squares":["h7"]},"22":{"squares":["h7"]}}'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->4->>'nume' = 'Dacă adversarul joacă 9…Ch5';

-- italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 11…c6
update opening_lines set variante = jsonb_set(variante, '{8,move_marks}', coalesce(variante->8->'move_marks', '{}'::jsonb) || '{"22":{"squares":["e7"]}}'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->8->>'nume' = 'Dacă adversarul joacă 11…c6';

-- italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 9…Rf8
update opening_lines set variante = jsonb_set(variante, '{17,move_marks}', coalesce(variante->17->'move_marks', '{}'::jsonb) || '{"final":{"squares":["e4"]}}'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->17->>'nume' = 'Dacă adversarul joacă 9…Rf8';

-- italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 12…Ng4
update opening_lines set variante = jsonb_set(variante, '{22,move_marks}', coalesce(variante->22->'move_marks', '{}'::jsonb) || '{"28":{"squares":["g2"]}}'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->22->>'nume' = 'Dacă adversarul joacă 12…Ng4';

-- italian-game · Giuoco Piano (vs Nc5) / Dacă adversarul joacă 12…a5
update opening_lines set variante = jsonb_set(variante, '{24,move_marks}', coalesce(variante->24->'move_marks', '{}'::jsonb) || '{"24":{"squares":["d5"]}}'::jsonb)
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->24->>'nume' = 'Dacă adversarul joacă 12…a5';

-- kings-indian-defense · Varianta Clasică: Ce1, Cd3 / Dacă adversarul joacă 6.Ng5
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"13":{"squares":["f6"]}}'::jsonb)
  where id = '0b1ab8a9-3ffb-4927-b8c7-8c9b787acd61' and variante->1->>'nume' = 'Dacă adversarul joacă 6.Ng5';

-- kings-indian-defense · Varianta Clasică: Ce1, Cd3 / Dacă adversarul joacă 7.d5
update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"final":{"squares":["e4"]}}'::jsonb)
  where id = '0b1ab8a9-3ffb-4927-b8c7-8c9b787acd61' and variante->2->>'nume' = 'Dacă adversarul joacă 7.d5';

-- london-system · Anti-Benoni London (vs c5) / Dacă adversarul joacă 2…cxd4
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"8":{"squares":["d5"]}}'::jsonb)
  where id = '25633cb3-0436-4dba-b525-ec3fc960d31b' and variante->0->>'nume' = 'Dacă adversarul joacă 2…cxd4';

-- sicilian-defense · Varianta Dragon (g6)
update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"15":{"squares":["d4"]}}'::jsonb where id = '94b36630-0118-428f-a5fe-eb1db9102b77';

-- kings-indian-attack · vs Setup Francez (d5, e6) / Dacă adversarul joacă 4…Cf6
update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"final":{"squares":["d5"]}}'::jsonb)
  where id = '255b2643-bbd3-4d0b-a894-7fc7f68ca847' and variante->2->>'nume' = 'Dacă adversarul joacă 4…Cf6';

-- colle-system · Colle-Koltanowski (c3, Cc3) / Dacă adversarul joacă 5…c4
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"10":{"squares":["h7"]}}'::jsonb)
  where id = '7f3c6a1b-0d00-4a52-9ded-a19341f06c49' and variante->0->>'nume' = 'Dacă adversarul joacă 5…c4';

-- queens-gambit · Apărarea Slavă (c6, dxc4) / Dacă adversarul joacă 3…Nf5
update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"8":{"squares":["b8"]}}'::jsonb)
  where id = '853448dc-5676-46f5-b5f8-9e42cba32b53' and variante->2->>'nume' = 'Dacă adversarul joacă 3…Nf5';

-- catalan-opening · Catalană vs c5: gambit de centru / Dacă adversarul joacă 8…Cxd4
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"16":{"squares":["d5"]}}'::jsonb)
  where id = 'de99d9bc-3d82-4c81-a727-04d119179599' and variante->1->>'nume' = 'Dacă adversarul joacă 8…Cxd4';

-- kings-gambit · Gambitul Regelui Respins: Falkbeer / Dacă adversarul joacă 3…exf4
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"12":{"squares":["f4"]}}'::jsonb)
  where id = '591d8d80-04c7-4a9c-a74f-2b4ec279f423' and variante->1->>'nume' = 'Dacă adversarul joacă 3…exf4';

-- english-opening · Varianta Simetrică (c5 negru) / Dacă adversarul joacă 3…e6
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"8":{"control":["d5"]}}'::jsonb)
  where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6' and variante->1->>'nume' = 'Dacă adversarul joacă 3…e6';

-- english-opening · Setup Hedgehog (b6, Nb7) / Dacă adversarul joacă 3…g6
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"final":{"squares":["c6"]}}'::jsonb)
  where id = '160cbeb7-5e1d-4618-8c5c-1bf98460a7dd' and variante->0->>'nume' = 'Dacă adversarul joacă 3…g6';

-- colle-system · Colle vs Indian (g6, Ng7) / Dacă adversarul joacă 5…d5
update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"12":{"squares":["f3"]}}'::jsonb)
  where id = 'cb9a5ea6-d2c3-4dc8-acaa-4e2b7b9c9ef9' and variante->2->>'nume' = 'Dacă adversarul joacă 5…d5';

-- ruy-lopez · Varianta Deschisă: exd4, d5 / Dacă adversarul joacă 9…Nc5
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"18":{"squares":["f2"]}}'::jsonb)
  where id = 'c3aa691e-0e4b-4338-9605-10bb4648637f' and variante->1->>'nume' = 'Dacă adversarul joacă 9…Nc5';

-- kings-indian-defense · Varianta Sämisch (f3, Ne3) / Dacă adversarul joacă 7.Cge2
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"15":{"squares":["c3"]},"final":{"squares":["c3"]}}'::jsonb)
  where id = 'e9aa4ada-d437-4d60-a738-5be7d95f0738' and variante->1->>'nume' = 'Dacă adversarul joacă 7.Cge2';

-- nimzo-indian-defense · Varianta e3: Rubinstein
update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"19":{"squares":["f6"]}}'::jsonb where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3';

-- nimzo-indian-defense · Varianta e3: Rubinstein / Dacă adversarul joacă 5.Cf3
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"final":{"squares":["d4"]}}'::jsonb)
  where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3' and variante->0->>'nume' = 'Dacă adversarul joacă 5.Cf3';

-- nimzo-indian-defense · Varianta a3: Sämisch Nimzo / Dacă adversarul joacă 6.e3
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"15":{"control":["e4"]},"final":{"control":["e4"]}}'::jsonb)
  where id = '239609fd-3254-4094-9d21-0de5eaf9a40a' and variante->1->>'nume' = 'Dacă adversarul joacă 6.e3';

-- pirc-defense · Atacul Austrian: f4, Cf3 / Dacă adversarul joacă 5.e5
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"final":{"squares":["d4","e5"]}}'::jsonb)
  where id = '51608007-6b6c-4849-b29d-0daad96c56b5' and variante->0->>'nume' = 'Dacă adversarul joacă 5.e5';

-- pirc-defense · Atacul 150: Ne3, Dd2, f3 / Dacă adversarul joacă 5.Nd3
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"final":{"squares":["d4"]}}'::jsonb)
  where id = '3f3424a5-2bcf-44d7-98d1-88c8f304a558' and variante->1->>'nume' = 'Dacă adversarul joacă 5.Nd3';

-- alekhine-defense · Varianta Modernă: d4, Cf3 / Dacă adversarul joacă 5.Nc4
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"13":{"squares":["f3"]}}'::jsonb)
  where id = '33368253-af12-4e48-a7d6-4b0d729883ee' and variante->0->>'nume' = 'Dacă adversarul joacă 5.Nc4';

-- colle-system · Colle-Zukertort (b3, Nb2) / Dacă adversarul joacă 5…cxd4
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"12":{"squares":["d4"]}}'::jsonb)
  where id = '24755074-e07c-438e-a60f-e91f89c38e62' and variante->0->>'nume' = 'Dacă adversarul joacă 5…cxd4';

-- vienna-game · Viena cu fianchetto: g3 / Dacă adversarul joacă 4…Cf6
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"14":{"squares":["e2"]}}'::jsonb)
  where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0' and variante->1->>'nume' = 'Dacă adversarul joacă 4…Cf6';

-- alekhine-defense · Varianta Schimb: exd6 / Dacă adversarul joacă 6.Cf3
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"final":{"squares":["d4"]}}'::jsonb)
  where id = '890193ea-a5d2-4729-9f0f-fb7533572b17' and variante->0->>'nume' = 'Dacă adversarul joacă 6.Cf3';

-- alekhine-defense · Varianta Schimb: exd6 / Dacă adversarul joacă 7.Cf3
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"19":{"squares":["d4"]},"final":{"squares":["d4"]}}'::jsonb)
  where id = '890193ea-a5d2-4729-9f0f-fb7533572b17' and variante->1->>'nume' = 'Dacă adversarul joacă 7.Cf3';

-- kings-indian-attack · vs Caro-Kann (d5, c6) / Dacă adversarul joacă 3…Cf6
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"8":{"squares":["f3"]}}'::jsonb)
  where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0' and variante->0->>'nume' = 'Dacă adversarul joacă 3…Cf6';

-- dutch-defense · Varianta Clasică: Ne7, rocadă / Dacă adversarul joacă 3.e3
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"7":{"squares":["f5"]},"9":{"control":["e4"]}}'::jsonb)
  where id = '6b730897-0f0b-4dce-b616-16ffdba8a9e6' and variante->0->>'nume' = 'Dacă adversarul joacă 3.e3';

-- dutch-defense · Varianta Clasică: Ne7, rocadă / Dacă adversarul joacă 3.Nf4
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"9":{"squares":["f5"]}}'::jsonb)
  where id = '6b730897-0f0b-4dce-b616-16ffdba8a9e6' and variante->1->>'nume' = 'Dacă adversarul joacă 3.Nf4';

-- pirc-defense · Varianta Clasică: Ne2, rocadă / Dacă adversarul joacă 5.Nc4
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"final":{"squares":["d4"]}}'::jsonb)
  where id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567' and variante->0->>'nume' = 'Dacă adversarul joacă 5.Nc4';

-- pirc-defense · Varianta Clasică: Ne2, rocadă / Dacă adversarul joacă 5.Nd3
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"final":{"squares":["d4"]}}'::jsonb)
  where id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567' and variante->1->>'nume' = 'Dacă adversarul joacă 5.Nd3';

-- scandinavian-defense · Varianta Principală: Dxd5, Da5 / Dacă adversarul joacă 5.Nd2
update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"15":{"squares":["d4"]},"final":{"squares":["d4"]}}'::jsonb)
  where id = '37b2c1b0-f77a-4775-978e-c72835e5f1bc' and variante->2->>'nume' = 'Dacă adversarul joacă 5.Nd2';

-- scandinavian-defense · Varianta Modernă: 2...Cf6 / Dacă adversarul joacă 5.c4
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"9":{"squares":["c4"]},"final":{"squares":["d4"]}}'::jsonb)
  where id = '5b266987-3697-45b7-b0e8-fe1a6f094e14' and variante->1->>'nume' = 'Dacă adversarul joacă 5.c4';

-- scandinavian-defense · Gambitul islandez: 3.c4 e6 / Dacă adversarul joacă 5.b3
update opening_lines set variante = jsonb_set(variante, '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"11":{"squares":["f2"]}}'::jsonb)
  where id = '54d6fcce-ab12-44b2-a8f4-3c88d5a8b461' and variante->1->>'nume' = 'Dacă adversarul joacă 5.b3';

-- kings-gambit · Gambitul Regelui Acceptat: clasica cu 3...g5 / Dacă adversarul joacă 3…d6
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"10":{"squares":["f4","f7"]}}'::jsonb)
  where id = '23dc09de-9621-4448-b407-c112249bf892' and variante->0->>'nume' = 'Dacă adversarul joacă 3…d6';

do $$
declare n int;
begin
  select count(*) into n
  from opening_lines l, jsonb_array_elements(l.variante) v
  where l.id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
    and v ->> 'nume' = 'Dacă adversarul joacă 9…Ch5'
    and v -> 'move_explanations' ->> '19' like 'Negrul mută calul pe marginea tablei%'
    and not (v -> 'move_explanations' ? '20')
    and v -> 'move_marks' -> '20' -> 'squares' ? 'h7';
  if n <> 1 then raise exception '9…Ch5: textul sau h7 lipseşte (%)', n; end if;
  raise notice '9…Ch5 actualizată; h7 roz la Nd3.';
end $$;
