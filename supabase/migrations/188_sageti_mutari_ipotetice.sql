-- Săgeţi pentru mutările ipotetice din explicaţii, în toate cursurile (cerut pe 2026-12-16:
-- „ilustrează pe tablă mutările ipotetice pe care le prezinţi în explicaţii”).
-- Găsite cu un script care caută mutările numite în text, le aşază pe poziţia arătată
-- (sau, pentru „în loc de X”, pe cea dinaintea mutării adversarului) şi le colorează după
-- cine le face: ale noastre verde, ale adversarului roşu. 194 de candidaţi citiţi de mână;
-- 26 scoşi (câmpuri de destinaţie ale unei piese luate drept mutări de pion, aşezări de pioni,
-- trimiteri la alte deschideri, mutări declarate ilegale), 2 corectate (pionul adversarului).
-- Mutările din mijlocul unei secvenţe („Urmează b6 şi Nb7”) nu se pot desena din poziţia
-- arătată şi rămân fără săgeată. Fiecare săgeată se adaugă doar dacă nu există deja.
begin;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';

-- Giuoco Piano (vs Nc5) [18] Da4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{18}', coalesce(nullif(move_marks#>'{18}', 'null'::jsonb), '{}'::jsonb), true), '{18,arrows}', coalesce(move_marks#>'{18,arrows}', '[]'::jsonb) || '[{"from":"d1","to":"a4","color":"green"}]'::jsonb, true)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and not coalesce(move_marks#>'{18,arrows}', '[]'::jsonb) @> '[{"from":"d1","to":"a4","color":"green"}]'::jsonb;

-- Giuoco Piano (vs Nc5) / Dacă adversarul face rocada la mutarea 8 [18] Te8
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,18}', coalesce(nullif(variante#>'{2,move_marks,18}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,18,arrows}', coalesce(variante#>'{2,move_marks,18,arrows}', '[]'::jsonb) || '[{"from":"f8","to":"e8","color":"red"}]'::jsonb, true)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and not coalesce(variante#>'{2,move_marks,18,arrows}', '[]'::jsonb) @> '[{"from":"f8","to":"e8","color":"red"}]'::jsonb;

-- Giuoco Piano (vs Nc5) / Dacă adversarul joacă 10…De7+ [final] fxe6
update opening_lines set variante = jsonb_set(variante, '{6,final_arrows}', coalesce(variante#>'{6,final_arrows}', '[]'::jsonb) || '[{"from":"f7","to":"e6","color":"red"}]'::jsonb, true)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and not coalesce(variante#>'{6,final_arrows}', '[]'::jsonb) @> '[{"from":"f7","to":"e6","color":"red"}]'::jsonb;

-- Giuoco Piano (vs Nc5) / Dacă adversarul joacă 8…Cxf2 [14] Cg8
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{14}', coalesce(nullif(variante#>'{14}', 'null'::jsonb), '{}'::jsonb), true), '{14,move_marks}', coalesce(nullif(variante#>'{14,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{14,move_marks,14}', coalesce(nullif(variante#>'{14,move_marks,14}', 'null'::jsonb), '{}'::jsonb), true), '{14,move_marks,14,arrows}', coalesce(variante#>'{14,move_marks,14,arrows}', '[]'::jsonb) || '[{"from":"f6","to":"g8","color":"red"}]'::jsonb, true)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and not coalesce(variante#>'{14,move_marks,14,arrows}', '[]'::jsonb) @> '[{"from":"f6","to":"g8","color":"red"}]'::jsonb;

-- Giuoco Piano (vs Nc5) / Dacă adversarul joacă 8…d5 [14] Cg8
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{15}', coalesce(nullif(variante#>'{15}', 'null'::jsonb), '{}'::jsonb), true), '{15,move_marks}', coalesce(nullif(variante#>'{15,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{15,move_marks,14}', coalesce(nullif(variante#>'{15,move_marks,14}', 'null'::jsonb), '{}'::jsonb), true), '{15,move_marks,14,arrows}', coalesce(variante#>'{15,move_marks,14,arrows}', '[]'::jsonb) || '[{"from":"f6","to":"g8","color":"red"}]'::jsonb, true)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and not coalesce(variante#>'{15,move_marks,14,arrows}', '[]'::jsonb) @> '[{"from":"f6","to":"g8","color":"red"}]'::jsonb;

-- Giuoco Piano (vs Nc5) / Dacă adversarul joacă 10…Re8 [20] d5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{18}', coalesce(nullif(variante#>'{18}', 'null'::jsonb), '{}'::jsonb), true), '{18,move_marks}', coalesce(nullif(variante#>'{18,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{18,move_marks,20}', coalesce(nullif(variante#>'{18,move_marks,20}', 'null'::jsonb), '{}'::jsonb), true), '{18,move_marks,20,arrows}', coalesce(variante#>'{18,move_marks,20,arrows}', '[]'::jsonb) || '[{"from":"d4","to":"d5","color":"green"}]'::jsonb, true)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and not coalesce(variante#>'{18,move_marks,20,arrows}', '[]'::jsonb) @> '[{"from":"d4","to":"d5","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567';

-- Varianta Clasică: Ne2, rocadă [11] b5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{11}', coalesce(nullif(move_marks#>'{11}', 'null'::jsonb), '{}'::jsonb), true), '{11,arrows}', coalesce(move_marks#>'{11,arrows}', '[]'::jsonb) || '[{"from":"b7","to":"b5","color":"green"}]'::jsonb, true)
 where id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567' and not coalesce(move_marks#>'{11,arrows}', '[]'::jsonb) @> '[{"from":"b7","to":"b5","color":"green"}]'::jsonb;

update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) where opening_line_id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567';

-- Varianta Clasică: Ne2, rocadă [23] b5
update middlegame_plans set move_marks = jsonb_set(jsonb_set(move_marks, '{3}', coalesce(nullif(move_marks#>'{3}', 'null'::jsonb), '{}'::jsonb), true), '{3,arrows}', coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) || '[{"from":"b7","to":"b5","color":"green"}]'::jsonb, true)
 where opening_line_id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567' and not coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) @> '[{"from":"b7","to":"b5","color":"green"}]'::jsonb;

-- Varianta Clasică: Ne2, rocadă / Dacă adversarul joacă 5.Nc4 [9] Ne2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,9}', coalesce(nullif(variante#>'{0,move_marks,9}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,9,arrows}', coalesce(variante#>'{0,move_marks,9,arrows}', '[]'::jsonb) || '[{"from":"c4","to":"e2","color":"red"}]'::jsonb, true)
 where id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567' and not coalesce(variante#>'{0,move_marks,9,arrows}', '[]'::jsonb) @> '[{"from":"c4","to":"e2","color":"red"}]'::jsonb;

-- Varianta Clasică: Ne2, rocadă / Dacă adversarul joacă 5.Nd3 [9] Ne2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,9}', coalesce(nullif(variante#>'{1,move_marks,9}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,9,arrows}', coalesce(variante#>'{1,move_marks,9,arrows}', '[]'::jsonb) || '[{"from":"d3","to":"e2","color":"red"}]'::jsonb, true)
 where id = '3b0518b3-6946-4fa9-bc86-dc0d77ff7567' and not coalesce(variante#>'{1,move_marks,9,arrows}', '[]'::jsonb) @> '[{"from":"d3","to":"e2","color":"red"}]'::jsonb;

update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) where opening_line_id = '160cbeb7-5e1d-4618-8c5c-1bf98460a7dd';

-- Setup Hedgehog (b6, Nb7) [22] b5
update middlegame_plans set move_marks = jsonb_set(jsonb_set(move_marks, '{3}', coalesce(nullif(move_marks#>'{3}', 'null'::jsonb), '{}'::jsonb), true), '{3,arrows}', coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) || '[{"from":"b6","to":"b5","color":"red"}]'::jsonb, true)
 where opening_line_id = '160cbeb7-5e1d-4618-8c5c-1bf98460a7dd' and not coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) @> '[{"from":"b6","to":"b5","color":"red"}]'::jsonb;

-- Setup Hedgehog (b6, Nb7) / Dacă adversarul joacă 6…d5 [12] Ne7
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,12}', coalesce(nullif(variante#>'{2,move_marks,12}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,12,arrows}', coalesce(variante#>'{2,move_marks,12,arrows}', '[]'::jsonb) || '[{"from":"f8","to":"e7","color":"red"}]'::jsonb, true)
 where id = '160cbeb7-5e1d-4618-8c5c-1bf98460a7dd' and not coalesce(variante#>'{2,move_marks,12,arrows}', '[]'::jsonb) @> '[{"from":"f8","to":"e7","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '8ea3598d-4f6d-4d99-b1ba-d14543dacb18';

-- Gambitul Regelui Acceptat: Bishop's Gambit [8] d5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{8}', coalesce(nullif(move_marks#>'{8}', 'null'::jsonb), '{}'::jsonb), true), '{8,arrows}', coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) || '[{"from":"d7","to":"d5","color":"red"}]'::jsonb, true)
 where id = '8ea3598d-4f6d-4d99-b1ba-d14543dacb18' and not coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) @> '[{"from":"d7","to":"d5","color":"red"}]'::jsonb;

-- Gambitul Regelui Acceptat: Bishop's Gambit / Dacă adversarul joacă 3…Dh4 [6] Cf3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,6}', coalesce(nullif(variante#>'{0,move_marks,6}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,6,arrows}', coalesce(variante#>'{0,move_marks,6,arrows}', '[]'::jsonb) || '[{"from":"g1","to":"f3","color":"green"}]'::jsonb, true)
 where id = '8ea3598d-4f6d-4d99-b1ba-d14543dacb18' and not coalesce(variante#>'{0,move_marks,6,arrows}', '[]'::jsonb) @> '[{"from":"g1","to":"f3","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '5b266987-3697-45b7-b0e8-fe1a6f094e14';

-- Varianta Modernă: 2...Cf6 [5] c4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{5}', coalesce(nullif(move_marks#>'{5}', 'null'::jsonb), '{}'::jsonb), true), '{5,arrows}', coalesce(move_marks#>'{5,arrows}', '[]'::jsonb) || '[{"from":"c2","to":"c4","color":"red"}]'::jsonb, true)
 where id = '5b266987-3697-45b7-b0e8-fe1a6f094e14' and not coalesce(move_marks#>'{5,arrows}', '[]'::jsonb) @> '[{"from":"c2","to":"c4","color":"red"}]'::jsonb;

-- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…h6 [14] Ng5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,14}', coalesce(nullif(variante#>'{2,move_marks,14}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,14,arrows}', coalesce(variante#>'{2,move_marks,14,arrows}', '[]'::jsonb) || '[{"from":"c1","to":"g5","color":"green"}]'::jsonb, true)
 where id = '36abf5fd-28be-447d-a930-a18376a3111e' and not coalesce(variante#>'{2,move_marks,14,arrows}', '[]'::jsonb) @> '[{"from":"c1","to":"g5","color":"green"}]'::jsonb;

-- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…h6 [14] Cg5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,14}', coalesce(nullif(variante#>'{2,move_marks,14}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,14,arrows}', coalesce(variante#>'{2,move_marks,14,arrows}', '[]'::jsonb) || '[{"from":"f3","to":"g5","color":"green"}]'::jsonb, true)
 where id = '36abf5fd-28be-447d-a930-a18376a3111e' and not coalesce(variante#>'{2,move_marks,14,arrows}', '[]'::jsonb) @> '[{"from":"f3","to":"g5","color":"green"}]'::jsonb;

-- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…h6 [14] Ng5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{4}', coalesce(nullif(variante#>'{4}', 'null'::jsonb), '{}'::jsonb), true), '{4,move_marks}', coalesce(nullif(variante#>'{4,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{4,move_marks,14}', coalesce(nullif(variante#>'{4,move_marks,14}', 'null'::jsonb), '{}'::jsonb), true), '{4,move_marks,14,arrows}', coalesce(variante#>'{4,move_marks,14,arrows}', '[]'::jsonb) || '[{"from":"c1","to":"g5","color":"green"}]'::jsonb, true)
 where id = '36abf5fd-28be-447d-a930-a18376a3111e' and not coalesce(variante#>'{4,move_marks,14,arrows}', '[]'::jsonb) @> '[{"from":"c1","to":"g5","color":"green"}]'::jsonb;

-- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 7…h6 [14] Cg5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{4}', coalesce(nullif(variante#>'{4}', 'null'::jsonb), '{}'::jsonb), true), '{4,move_marks}', coalesce(nullif(variante#>'{4,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{4,move_marks,14}', coalesce(nullif(variante#>'{4,move_marks,14}', 'null'::jsonb), '{}'::jsonb), true), '{4,move_marks,14,arrows}', coalesce(variante#>'{4,move_marks,14,arrows}', '[]'::jsonb) || '[{"from":"f3","to":"g5","color":"green"}]'::jsonb, true)
 where id = '36abf5fd-28be-447d-a930-a18376a3111e' and not coalesce(variante#>'{4,move_marks,14,arrows}', '[]'::jsonb) @> '[{"from":"f3","to":"g5","color":"green"}]'::jsonb;

-- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 8…h6 [16] Cg5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{10}', coalesce(nullif(variante#>'{10}', 'null'::jsonb), '{}'::jsonb), true), '{10,move_marks}', coalesce(nullif(variante#>'{10,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{10,move_marks,16}', coalesce(nullif(variante#>'{10,move_marks,16}', 'null'::jsonb), '{}'::jsonb), true), '{10,move_marks,16,arrows}', coalesce(variante#>'{10,move_marks,16,arrows}', '[]'::jsonb) || '[{"from":"f3","to":"g5","color":"green"}]'::jsonb, true)
 where id = '36abf5fd-28be-447d-a930-a18376a3111e' and not coalesce(variante#>'{10,move_marks,16,arrows}', '[]'::jsonb) @> '[{"from":"f3","to":"g5","color":"green"}]'::jsonb;

-- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 8…h6 [16] Ng5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{10}', coalesce(nullif(variante#>'{10}', 'null'::jsonb), '{}'::jsonb), true), '{10,move_marks}', coalesce(nullif(variante#>'{10,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{10,move_marks,16}', coalesce(nullif(variante#>'{10,move_marks,16}', 'null'::jsonb), '{}'::jsonb), true), '{10,move_marks,16,arrows}', coalesce(variante#>'{10,move_marks,16,arrows}', '[]'::jsonb) || '[{"from":"e3","to":"g5","color":"green"}]'::jsonb, true)
 where id = '36abf5fd-28be-447d-a930-a18376a3111e' and not coalesce(variante#>'{10,move_marks,16,arrows}', '[]'::jsonb) @> '[{"from":"e3","to":"g5","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '0b1ab8a9-3ffb-4927-b8c7-8c9b787acd61';

-- Varianta Clasică: Ce1, Cd3 [7] e5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{7}', coalesce(nullif(move_marks#>'{7}', 'null'::jsonb), '{}'::jsonb), true), '{7,arrows}', coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e5","color":"green"}]'::jsonb, true)
 where id = '0b1ab8a9-3ffb-4927-b8c7-8c9b787acd61' and not coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e5","color":"green"}]'::jsonb;

-- Varianta Clasică: Ce1, Cd3 / Dacă adversarul joacă 7.d5 [17] b4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,17}', coalesce(nullif(variante#>'{2,move_marks,17}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,17,arrows}', coalesce(variante#>'{2,move_marks,17,arrows}', '[]'::jsonb) || '[{"from":"b2","to":"b4","color":"red"}]'::jsonb, true)
 where id = '0b1ab8a9-3ffb-4927-b8c7-8c9b787acd61' and not coalesce(variante#>'{2,move_marks,17,arrows}', '[]'::jsonb) @> '[{"from":"b2","to":"b4","color":"red"}]'::jsonb;

-- Gambitul islandez: 3.c4 e6 / Dacă adversarul joacă 5.b3 [9] Nb2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,9}', coalesce(nullif(variante#>'{1,move_marks,9}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,9,arrows}', coalesce(variante#>'{1,move_marks,9,arrows}', '[]'::jsonb) || '[{"from":"c1","to":"b2","color":"red"}]'::jsonb, true)
 where id = '54d6fcce-ab12-44b2-a8f4-3c88d5a8b461' and not coalesce(variante#>'{1,move_marks,9,arrows}', '[]'::jsonb) @> '[{"from":"c1","to":"b2","color":"red"}]'::jsonb;

-- Varianta Simetrică (c5 negru) / Dacă adversarul joacă 3…e6 [6] d5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,6}', coalesce(nullif(variante#>'{1,move_marks,6}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,6,arrows}', coalesce(variante#>'{1,move_marks,6,arrows}', '[]'::jsonb) || '[{"from":"d7","to":"d5","color":"red"}]'::jsonb, true)
 where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6' and not coalesce(variante#>'{1,move_marks,6,arrows}', '[]'::jsonb) @> '[{"from":"d7","to":"d5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0';

-- vs Caro-Kann (d5, c6) [6] e6
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{6}', coalesce(nullif(move_marks#>'{6}', 'null'::jsonb), '{}'::jsonb), true), '{6,arrows}', coalesce(move_marks#>'{6,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e6","color":"red"}]'::jsonb, true)
 where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0' and not coalesce(move_marks#>'{6,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e6","color":"red"}]'::jsonb;

-- vs Caro-Kann (d5, c6) / Dacă adversarul joacă 3…Cf6 [12] e4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,12}', coalesce(nullif(variante#>'{0,move_marks,12}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,12,arrows}', coalesce(variante#>'{0,move_marks,12,arrows}', '[]'::jsonb) || '[{"from":"e2","to":"e4","color":"green"}]'::jsonb, true)
 where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0' and not coalesce(variante#>'{0,move_marks,12,arrows}', '[]'::jsonb) @> '[{"from":"e2","to":"e4","color":"green"}]'::jsonb;

-- vs Caro-Kann (d5, c6) / Dacă adversarul joacă 4…e6 [8] Cd7
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,8}', coalesce(nullif(variante#>'{2,move_marks,8}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,8,arrows}', coalesce(variante#>'{2,move_marks,8,arrows}', '[]'::jsonb) || '[{"from":"b8","to":"d7","color":"red"}]'::jsonb, true)
 where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0' and not coalesce(variante#>'{2,move_marks,8,arrows}', '[]'::jsonb) @> '[{"from":"b8","to":"d7","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '7097c1e5-0444-4545-94b7-8771dc21ab8b';

-- Viena Clasică: Cc3, Nc4 [4] f4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{4}', coalesce(nullif(move_marks#>'{4}', 'null'::jsonb), '{}'::jsonb), true), '{4,arrows}', coalesce(move_marks#>'{4,arrows}', '[]'::jsonb) || '[{"from":"f2","to":"f4","color":"green"}]'::jsonb, true)
 where id = '7097c1e5-0444-4545-94b7-8771dc21ab8b' and not coalesce(move_marks#>'{4,arrows}', '[]'::jsonb) @> '[{"from":"f2","to":"f4","color":"green"}]'::jsonb;

-- Viena Clasică: Cc3, Nc4 / Dacă adversarul joacă 4…Nc5 [8] Nb4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,8}', coalesce(nullif(variante#>'{1,move_marks,8}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,8,arrows}', coalesce(variante#>'{1,move_marks,8,arrows}', '[]'::jsonb) || '[{"from":"c5","to":"b4","color":"red"}]'::jsonb, true)
 where id = '7097c1e5-0444-4545-94b7-8771dc21ab8b' and not coalesce(variante#>'{1,move_marks,8,arrows}', '[]'::jsonb) @> '[{"from":"c5","to":"b4","color":"red"}]'::jsonb;

-- Viena Clasică: Cc3, Nc4 / Dacă adversarul joacă 4…Nc5 [final] Nb6
update opening_lines set variante = jsonb_set(variante, '{1,final_arrows}', coalesce(variante#>'{1,final_arrows}', '[]'::jsonb) || '[{"from":"c5","to":"b6","color":"red"}]'::jsonb, true)
 where id = '7097c1e5-0444-4545-94b7-8771dc21ab8b' and not coalesce(variante#>'{1,final_arrows}', '[]'::jsonb) @> '[{"from":"c5","to":"b6","color":"red"}]'::jsonb;

-- Viena Clasică: Cc3, Nc4 / Dacă adversarul joacă 4…Nc5 [final] Cg3
update opening_lines set variante = jsonb_set(variante, '{1,final_arrows}', coalesce(variante#>'{1,final_arrows}', '[]'::jsonb) || '[{"from":"e2","to":"g3","color":"green"}]'::jsonb, true)
 where id = '7097c1e5-0444-4545-94b7-8771dc21ab8b' and not coalesce(variante#>'{1,final_arrows}', '[]'::jsonb) @> '[{"from":"e2","to":"g3","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '1c464ece-e18b-4514-891b-ba9911e98bcb';

-- Giuoco Pianissimo (vs Nc5, cu d3) [10] b4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{10}', coalesce(nullif(move_marks#>'{10}', 'null'::jsonb), '{}'::jsonb), true), '{10,arrows}', coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) || '[{"from":"b2","to":"b4","color":"green"}]'::jsonb, true)
 where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and not coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) @> '[{"from":"b2","to":"b4","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '1c464ece-e18b-4514-891b-ba9911e98bcb';

-- Giuoco Pianissimo (vs Nc5, cu d3) [14] b4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{14}', coalesce(nullif(move_marks#>'{14}', 'null'::jsonb), '{}'::jsonb), true), '{14,arrows}', coalesce(move_marks#>'{14,arrows}', '[]'::jsonb) || '[{"from":"b2","to":"b4","color":"green"}]'::jsonb, true)
 where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and not coalesce(move_marks#>'{14,arrows}', '[]'::jsonb) @> '[{"from":"b2","to":"b4","color":"green"}]'::jsonb;

-- Giuoco Pianissimo (vs Nc5, cu d3) / Dacă adversarul joacă 7…Ng4 [20] a4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,20}', coalesce(nullif(variante#>'{2,move_marks,20}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,20,arrows}', coalesce(variante#>'{2,move_marks,20,arrows}', '[]'::jsonb) || '[{"from":"a5","to":"a4","color":"red"}]'::jsonb, true)
 where id = '1c464ece-e18b-4514-891b-ba9911e98bcb' and not coalesce(variante#>'{2,move_marks,20,arrows}', '[]'::jsonb) @> '[{"from":"a5","to":"a4","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '2ca90312-d2db-404a-9601-5bc40173ea57';

-- Când adversarul joacă 3…h6 [8] Cxd4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{8}', coalesce(nullif(move_marks#>'{8}', 'null'::jsonb), '{}'::jsonb), true), '{8,arrows}', coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) || '[{"from":"f3","to":"d4","color":"green"}]'::jsonb, true)
 where id = '2ca90312-d2db-404a-9601-5bc40173ea57' and not coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) @> '[{"from":"f3","to":"d4","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b';

-- vs Setup Sicilian (c5, Cc6) [14] d4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{14}', coalesce(nullif(move_marks#>'{14}', 'null'::jsonb), '{}'::jsonb), true), '{14,arrows}', coalesce(move_marks#>'{14,arrows}', '[]'::jsonb) || '[{"from":"d3","to":"d4","color":"green"}]'::jsonb, true)
 where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b' and not coalesce(move_marks#>'{14,arrows}', '[]'::jsonb) @> '[{"from":"d3","to":"d4","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b';

-- vs Setup Sicilian (c5, Cc6) [16] b5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{16}', coalesce(nullif(move_marks#>'{16}', 'null'::jsonb), '{}'::jsonb), true), '{16,arrows}', coalesce(move_marks#>'{16,arrows}', '[]'::jsonb) || '[{"from":"b7","to":"b5","color":"red"}]'::jsonb, true)
 where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b' and not coalesce(move_marks#>'{16,arrows}', '[]'::jsonb) @> '[{"from":"b7","to":"b5","color":"red"}]'::jsonb;

-- vs Setup Sicilian (c5, Cc6) / Dacă adversarul joacă 2…e6 [4] d5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,4}', coalesce(nullif(variante#>'{0,move_marks,4}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,4,arrows}', coalesce(variante#>'{0,move_marks,4,arrows}', '[]'::jsonb) || '[{"from":"d7","to":"d5","color":"red"}]'::jsonb, true)
 where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b' and not coalesce(variante#>'{0,move_marks,4,arrows}', '[]'::jsonb) @> '[{"from":"d7","to":"d5","color":"red"}]'::jsonb;

-- vs Setup Sicilian (c5, Cc6) / Dacă adversarul joacă 2…e6 [10] e4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,10}', coalesce(nullif(variante#>'{0,move_marks,10}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,10,arrows}', coalesce(variante#>'{0,move_marks,10,arrows}', '[]'::jsonb) || '[{"from":"e2","to":"e4","color":"green"}]'::jsonb, true)
 where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b' and not coalesce(variante#>'{0,move_marks,10,arrows}', '[]'::jsonb) @> '[{"from":"e2","to":"e4","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed';

-- Apărarea Ungară (vs Ne7) [16] Nb3
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{16}', coalesce(nullif(move_marks#>'{16}', 'null'::jsonb), '{}'::jsonb), true), '{16,arrows}', coalesce(move_marks#>'{16,arrows}', '[]'::jsonb) || '[{"from":"c4","to":"b3","color":"green"}]'::jsonb, true)
 where id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed' and not coalesce(move_marks#>'{16,arrows}', '[]'::jsonb) @> '[{"from":"c4","to":"b3","color":"green"}]'::jsonb;

-- Apărarea Ungară (vs Ne7) / Dacă adversarul joacă 7…Ng4 [18] b5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,18}', coalesce(nullif(variante#>'{0,move_marks,18}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,18,arrows}', coalesce(variante#>'{0,move_marks,18,arrows}', '[]'::jsonb) || '[{"from":"b7","to":"b5","color":"red"}]'::jsonb, true)
 where id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed' and not coalesce(variante#>'{0,move_marks,18,arrows}', '[]'::jsonb) @> '[{"from":"b7","to":"b5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '53cb0cea-aa46-4f83-acb3-8303e8c9ecdb';

-- Catalană Deschisă: dxc4 [10] b5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{10}', coalesce(nullif(move_marks#>'{10}', 'null'::jsonb), '{}'::jsonb), true), '{10,arrows}', coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) || '[{"from":"b7","to":"b5","color":"red"}]'::jsonb, true)
 where id = '53cb0cea-aa46-4f83-acb3-8303e8c9ecdb' and not coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) @> '[{"from":"b7","to":"b5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'ca609b84-f8db-43b8-91b5-6f843563c683';

-- Apărarea celor doi cai (varianta liniştită cu d3) [8] b4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{8}', coalesce(nullif(move_marks#>'{8}', 'null'::jsonb), '{}'::jsonb), true), '{8,arrows}', coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) || '[{"from":"b2","to":"b4","color":"green"}]'::jsonb, true)
 where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and not coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) @> '[{"from":"b2","to":"b4","color":"green"}]'::jsonb;

-- Apărarea celor doi cai (varianta liniştită cu d3) / Dacă adversarul joacă 4…h6 [8] Cg5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,8}', coalesce(nullif(variante#>'{0,move_marks,8}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,8,arrows}', coalesce(variante#>'{0,move_marks,8,arrows}', '[]'::jsonb) || '[{"from":"f3","to":"g5","color":"green"}]'::jsonb, true)
 where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and not coalesce(variante#>'{0,move_marks,8,arrows}', '[]'::jsonb) @> '[{"from":"f3","to":"g5","color":"green"}]'::jsonb;

-- Apărarea celor doi cai (varianta liniştită cu d3) / Dacă adversarul joacă 4…h6 [8] Ng5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,8}', coalesce(nullif(variante#>'{0,move_marks,8}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,8,arrows}', coalesce(variante#>'{0,move_marks,8,arrows}', '[]'::jsonb) || '[{"from":"c1","to":"g5","color":"green"}]'::jsonb, true)
 where id = 'ca609b84-f8db-43b8-91b5-6f843563c683' and not coalesce(variante#>'{0,move_marks,8,arrows}', '[]'::jsonb) @> '[{"from":"c1","to":"g5","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4';

-- Gambitul Evans (vs Nc5, cu b4) [6] c3
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{6}', coalesce(nullif(move_marks#>'{6}', 'null'::jsonb), '{}'::jsonb), true), '{6,arrows}', coalesce(move_marks#>'{6,arrows}', '[]'::jsonb) || '[{"from":"c2","to":"c3","color":"green"}]'::jsonb, true)
 where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4' and not coalesce(move_marks#>'{6,arrows}', '[]'::jsonb) @> '[{"from":"c2","to":"c3","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4';

-- Gambitul Evans (vs Nc5, cu b4) [12] Nxf7
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{12}', coalesce(nullif(move_marks#>'{12}', 'null'::jsonb), '{}'::jsonb), true), '{12,arrows}', coalesce(move_marks#>'{12,arrows}', '[]'::jsonb) || '[{"from":"c4","to":"f7","color":"green"}]'::jsonb, true)
 where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4' and not coalesce(move_marks#>'{12,arrows}', '[]'::jsonb) @> '[{"from":"c4","to":"f7","color":"green"}]'::jsonb;

update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) where opening_line_id = '853448dc-5676-46f5-b5f8-9e42cba32b53';

-- Apărarea Slavă (c6, dxc4) [22] Cd5
update middlegame_plans set move_marks = jsonb_set(jsonb_set(move_marks, '{3}', coalesce(nullif(move_marks#>'{3}', 'null'::jsonb), '{}'::jsonb), true), '{3,arrows}', coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) || '[{"from":"c3","to":"d5","color":"green"}]'::jsonb, true)
 where opening_line_id = '853448dc-5676-46f5-b5f8-9e42cba32b53' and not coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) @> '[{"from":"c3","to":"d5","color":"green"}]'::jsonb;

-- Varianta Berlin: Finalul Berlin / Dacă adversarul joacă 5…exd4 [10] Cd6
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,10}', coalesce(nullif(variante#>'{2,move_marks,10}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,10,arrows}', coalesce(variante#>'{2,move_marks,10,arrows}', '[]'::jsonb) || '[{"from":"e4","to":"d6","color":"red"}]'::jsonb, true)
 where id = 'bb9e81a3-ffae-46a5-ae3e-7bab12174d9e' and not coalesce(variante#>'{2,move_marks,10,arrows}', '[]'::jsonb) @> '[{"from":"e4","to":"d6","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '94b36630-0118-428f-a5fe-eb1db9102b77';

-- Varianta Dragon (g6) [1] e5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{1}', coalesce(nullif(move_marks#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,arrows}', coalesce(move_marks#>'{1,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e5","color":"green"}]'::jsonb, true)
 where id = '94b36630-0118-428f-a5fe-eb1db9102b77' and not coalesce(move_marks#>'{1,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e5","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '94b36630-0118-428f-a5fe-eb1db9102b77';

-- Varianta Dragon (g6) [3] d4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{3}', coalesce(nullif(move_marks#>'{3}', 'null'::jsonb), '{}'::jsonb), true), '{3,arrows}', coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) || '[{"from":"d2","to":"d4","color":"red"}]'::jsonb, true)
 where id = '94b36630-0118-428f-a5fe-eb1db9102b77' and not coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) @> '[{"from":"d2","to":"d4","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '94b36630-0118-428f-a5fe-eb1db9102b77';

-- Varianta Dragon (g6) [5] Cf6
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{5}', coalesce(nullif(move_marks#>'{5}', 'null'::jsonb), '{}'::jsonb), true), '{5,arrows}', coalesce(move_marks#>'{5,arrows}', '[]'::jsonb) || '[{"from":"g8","to":"f6","color":"green"}]'::jsonb, true)
 where id = '94b36630-0118-428f-a5fe-eb1db9102b77' and not coalesce(move_marks#>'{5,arrows}', '[]'::jsonb) @> '[{"from":"g8","to":"f6","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '94b36630-0118-428f-a5fe-eb1db9102b77';

-- Varianta Dragon (g6) [17] g4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{17}', coalesce(nullif(move_marks#>'{17}', 'null'::jsonb), '{}'::jsonb), true), '{17,arrows}', coalesce(move_marks#>'{17,arrows}', '[]'::jsonb) || '[{"from":"g2","to":"g4","color":"red"}]'::jsonb, true)
 where id = '94b36630-0118-428f-a5fe-eb1db9102b77' and not coalesce(move_marks#>'{17,arrows}', '[]'::jsonb) @> '[{"from":"g2","to":"g4","color":"red"}]'::jsonb;

-- Varianta Dragon (g6) / Dacă adversarul joacă 6.Ng5 [13] Nh6
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,13}', coalesce(nullif(variante#>'{0,move_marks,13}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,13,arrows}', coalesce(variante#>'{0,move_marks,13,arrows}', '[]'::jsonb) || '[{"from":"g5","to":"h6","color":"red"}]'::jsonb, true)
 where id = '94b36630-0118-428f-a5fe-eb1db9102b77' and not coalesce(variante#>'{0,move_marks,13,arrows}', '[]'::jsonb) @> '[{"from":"g5","to":"h6","color":"red"}]'::jsonb;

-- Varianta Dragon (g6) / Dacă adversarul joacă 7.f3 [13] Dd2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,13}', coalesce(nullif(variante#>'{2,move_marks,13}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,13,arrows}', coalesce(variante#>'{2,move_marks,13,arrows}', '[]'::jsonb) || '[{"from":"d1","to":"d2","color":"red"}]'::jsonb, true)
 where id = '94b36630-0118-428f-a5fe-eb1db9102b77' and not coalesce(variante#>'{2,move_marks,13,arrows}', '[]'::jsonb) @> '[{"from":"d1","to":"d2","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450';

-- Engleză vs Indiană a Regelui [10] e5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{10}', coalesce(nullif(move_marks#>'{10}', 'null'::jsonb), '{}'::jsonb), true), '{10,arrows}', coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e5","color":"red"}]'::jsonb, true)
 where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450' and not coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450';

-- Engleză vs Indiană a Regelui [10] c5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{10}', coalesce(nullif(move_marks#>'{10}', 'null'::jsonb), '{}'::jsonb), true), '{10,arrows}', coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) || '[{"from":"c7","to":"c5","color":"red"}]'::jsonb, true)
 where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450' and not coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) @> '[{"from":"c7","to":"c5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450';

-- Engleză vs Indiană a Regelui [18] Dd6
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{18}', coalesce(nullif(move_marks#>'{18}', 'null'::jsonb), '{}'::jsonb), true), '{18,arrows}', coalesce(move_marks#>'{18,arrows}', '[]'::jsonb) || '[{"from":"d1","to":"d6","color":"green"}]'::jsonb, true)
 where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450' and not coalesce(move_marks#>'{18,arrows}', '[]'::jsonb) @> '[{"from":"d1","to":"d6","color":"green"}]'::jsonb;

-- Engleză vs Indiană a Regelui / Dacă adversarul joacă 4…d6 [8] e5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,8}', coalesce(nullif(variante#>'{0,move_marks,8}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,8,arrows}', coalesce(variante#>'{0,move_marks,8,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e5","color":"red"}]'::jsonb, true)
 where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450' and not coalesce(variante#>'{0,move_marks,8,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e5","color":"red"}]'::jsonb;

-- Engleză vs Indiană a Regelui / Dacă adversarul joacă 4…d6 [14] b4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,14}', coalesce(nullif(variante#>'{0,move_marks,14}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,14,arrows}', coalesce(variante#>'{0,move_marks,14,arrows}', '[]'::jsonb) || '[{"from":"b2","to":"b4","color":"green"}]'::jsonb, true)
 where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450' and not coalesce(variante#>'{0,move_marks,14,arrows}', '[]'::jsonb) @> '[{"from":"b2","to":"b4","color":"green"}]'::jsonb;

-- Engleză vs Indiană a Regelui / Dacă adversarul joacă 4…c6 [8] d5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,8}', coalesce(nullif(variante#>'{1,move_marks,8}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,8,arrows}', coalesce(variante#>'{1,move_marks,8,arrows}', '[]'::jsonb) || '[{"from":"d7","to":"d5","color":"red"}]'::jsonb, true)
 where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450' and not coalesce(variante#>'{1,move_marks,8,arrows}', '[]'::jsonb) @> '[{"from":"d7","to":"d5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5';

-- Linia Clasică (vs d5, Cf6) [8] Cg4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{8}', coalesce(nullif(move_marks#>'{8}', 'null'::jsonb), '{}'::jsonb), true), '{8,arrows}', coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) || '[{"from":"f6","to":"g4","color":"red"}]'::jsonb, true)
 where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and not coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) @> '[{"from":"f6","to":"g4","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5';

-- Linia Clasică (vs d5, Cf6) [14] cxd4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{14}', coalesce(nullif(move_marks#>'{14}', 'null'::jsonb), '{}'::jsonb), true), '{14,arrows}', coalesce(move_marks#>'{14,arrows}', '[]'::jsonb) || '[{"from":"c5","to":"d4","color":"red"}]'::jsonb, true)
 where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and not coalesce(move_marks#>'{14,arrows}', '[]'::jsonb) @> '[{"from":"c5","to":"d4","color":"red"}]'::jsonb;

-- Linia Clasică (vs d5, Cf6) / Dacă adversarul joacă 2…Cc6 [4] c5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,4}', coalesce(nullif(variante#>'{0,move_marks,4}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,4,arrows}', coalesce(variante#>'{0,move_marks,4,arrows}', '[]'::jsonb) || '[{"from":"c7","to":"c5","color":"red"}]'::jsonb, true)
 where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and not coalesce(variante#>'{0,move_marks,4,arrows}', '[]'::jsonb) @> '[{"from":"c7","to":"c5","color":"red"}]'::jsonb;

-- Linia Clasică (vs d5, Cf6) / Dacă adversarul joacă 2…Cc6 [4] e3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,4}', coalesce(nullif(variante#>'{0,move_marks,4}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,4,arrows}', coalesce(variante#>'{0,move_marks,4,arrows}', '[]'::jsonb) || '[{"from":"e2","to":"e3","color":"green"}]'::jsonb, true)
 where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and not coalesce(variante#>'{0,move_marks,4,arrows}', '[]'::jsonb) @> '[{"from":"e2","to":"e3","color":"green"}]'::jsonb;

-- Linia Clasică (vs d5, Cf6) / Dacă adversarul joacă 2…e6 [final] c5
update opening_lines set variante = jsonb_set(variante, '{1,final_arrows}', coalesce(variante#>'{1,final_arrows}', '[]'::jsonb) || '[{"from":"c7","to":"c5","color":"red"}]'::jsonb, true)
 where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and not coalesce(variante#>'{1,final_arrows}', '[]'::jsonb) @> '[{"from":"c7","to":"c5","color":"red"}]'::jsonb;

-- Linia Clasică (vs d5, Cf6) / Dacă adversarul joacă 4…Nd6 [8] Ne7
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,8}', coalesce(nullif(variante#>'{2,move_marks,8}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,8,arrows}', coalesce(variante#>'{2,move_marks,8,arrows}', '[]'::jsonb) || '[{"from":"d6","to":"e7","color":"red"}]'::jsonb, true)
 where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and not coalesce(variante#>'{2,move_marks,8,arrows}', '[]'::jsonb) @> '[{"from":"d6","to":"e7","color":"red"}]'::jsonb;

-- Varianta Stonewall: d5, e6, f5 / Dacă adversarul joacă 4.c4 [7] Cf3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,7}', coalesce(nullif(variante#>'{0,move_marks,7}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,7,arrows}', coalesce(variante#>'{0,move_marks,7,arrows}', '[]'::jsonb) || '[{"from":"g1","to":"f3","color":"red"}]'::jsonb, true)
 where id = '2f936ee8-e9b8-42ba-8583-2809aab2f268' and not coalesce(variante#>'{0,move_marks,7,arrows}', '[]'::jsonb) @> '[{"from":"g1","to":"f3","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'f058053d-1f18-4f16-937b-68c50d006d41';

-- Varianta Avans: c5 timpuriu [15] b3
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{15}', coalesce(nullif(move_marks#>'{15}', 'null'::jsonb), '{}'::jsonb), true), '{15,arrows}', coalesce(move_marks#>'{15,arrows}', '[]'::jsonb) || '[{"from":"b2","to":"b3","color":"red"}]'::jsonb, true)
 where id = 'f058053d-1f18-4f16-937b-68c50d006d41' and not coalesce(move_marks#>'{15,arrows}', '[]'::jsonb) @> '[{"from":"b2","to":"b3","color":"red"}]'::jsonb;

update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) where opening_line_id = 'f058053d-1f18-4f16-937b-68c50d006d41';

-- Varianta Avans: c5 timpuriu [19] f6
update middlegame_plans set move_marks = jsonb_set(jsonb_set(move_marks, '{0}', coalesce(nullif(move_marks#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,arrows}', coalesce(move_marks#>'{0,arrows}', '[]'::jsonb) || '[{"from":"f7","to":"f6","color":"green"}]'::jsonb, true)
 where opening_line_id = 'f058053d-1f18-4f16-937b-68c50d006d41' and not coalesce(move_marks#>'{0,arrows}', '[]'::jsonb) @> '[{"from":"f7","to":"f6","color":"green"}]'::jsonb;

update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) where opening_line_id = '0ad89339-545b-4c60-bf91-b377f2ef47f1';

-- Varianta Avans [25] g4
update middlegame_plans set move_marks = jsonb_set(jsonb_set(move_marks, '{7}', coalesce(nullif(move_marks#>'{7}', 'null'::jsonb), '{}'::jsonb), true), '{7,arrows}', coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) || '[{"from":"g2","to":"g4","color":"red"}]'::jsonb, true)
 where opening_line_id = '0ad89339-545b-4c60-bf91-b377f2ef47f1' and not coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) @> '[{"from":"g2","to":"g4","color":"red"}]'::jsonb;

-- Varianta Avans / Dacă adversarul joacă 5.Nd3 [9] Ne2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,9}', coalesce(nullif(variante#>'{1,move_marks,9}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,9,arrows}', coalesce(variante#>'{1,move_marks,9,arrows}', '[]'::jsonb) || '[{"from":"d3","to":"e2","color":"red"}]'::jsonb, true)
 where id = '0ad89339-545b-4c60-bf91-b377f2ef47f1' and not coalesce(variante#>'{1,move_marks,9,arrows}', '[]'::jsonb) @> '[{"from":"d3","to":"e2","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '7f3c6a1b-0d00-4a52-9ded-a19341f06c49';

-- Colle-Koltanowski (c3, Cc3) [8] e4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{8}', coalesce(nullif(move_marks#>'{8}', 'null'::jsonb), '{}'::jsonb), true), '{8,arrows}', coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) || '[{"from":"e3","to":"e4","color":"green"}]'::jsonb, true)
 where id = '7f3c6a1b-0d00-4a52-9ded-a19341f06c49' and not coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) @> '[{"from":"e3","to":"e4","color":"green"}]'::jsonb;

-- Colle-Koltanowski (c3, Cc3) / Dacă adversarul joacă 5…c4 [12] e4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,12}', coalesce(nullif(variante#>'{0,move_marks,12}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,12,arrows}', coalesce(variante#>'{0,move_marks,12,arrows}', '[]'::jsonb) || '[{"from":"e3","to":"e4","color":"green"}]'::jsonb, true)
 where id = '7f3c6a1b-0d00-4a52-9ded-a19341f06c49' and not coalesce(variante#>'{0,move_marks,12,arrows}', '[]'::jsonb) @> '[{"from":"e3","to":"e4","color":"green"}]'::jsonb;

-- Colle-Koltanowski (c3, Cc3) / Dacă adversarul joacă 6…Ne7 [14] e4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,14}', coalesce(nullif(variante#>'{2,move_marks,14}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,14,arrows}', coalesce(variante#>'{2,move_marks,14,arrows}', '[]'::jsonb) || '[{"from":"e3","to":"e4","color":"green"}]'::jsonb, true)
 where id = '7f3c6a1b-0d00-4a52-9ded-a19341f06c49' and not coalesce(variante#>'{2,move_marks,14,arrows}', '[]'::jsonb) @> '[{"from":"e3","to":"e4","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '7d590267-22ca-49ce-b3c6-d667ff34a620';

-- Varianta Schimb (exd5) [17] Cb4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{17}', coalesce(nullif(move_marks#>'{17}', 'null'::jsonb), '{}'::jsonb), true), '{17,arrows}', coalesce(move_marks#>'{17,arrows}', '[]'::jsonb) || '[{"from":"c6","to":"b4","color":"green"}]'::jsonb, true)
 where id = '7d590267-22ca-49ce-b3c6-d667ff34a620' and not coalesce(move_marks#>'{17,arrows}', '[]'::jsonb) @> '[{"from":"c6","to":"b4","color":"green"}]'::jsonb;

-- Varianta Schimb (exd5) / Dacă adversarul joacă 5.Cf3 [9] Cc3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,9}', coalesce(nullif(variante#>'{2,move_marks,9}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,9,arrows}', coalesce(variante#>'{2,move_marks,9,arrows}', '[]'::jsonb) || '[{"from":"b1","to":"c3","color":"red"}]'::jsonb, true)
 where id = '7d590267-22ca-49ce-b3c6-d667ff34a620' and not coalesce(variante#>'{2,move_marks,9,arrows}', '[]'::jsonb) @> '[{"from":"b1","to":"c3","color":"red"}]'::jsonb;

-- Varianta Leningrad: g6, Ng7 / Dacă adversarul joacă 4.c4 [7] Cf3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,7}', coalesce(nullif(variante#>'{0,move_marks,7}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,7,arrows}', coalesce(variante#>'{0,move_marks,7,arrows}', '[]'::jsonb) || '[{"from":"g1","to":"f3","color":"red"}]'::jsonb, true)
 where id = '4bdfb2a3-83e3-4f7b-9cd7-0dc83ea8baee' and not coalesce(variante#>'{0,move_marks,7,arrows}', '[]'::jsonb) @> '[{"from":"g1","to":"f3","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '07bb5d3e-c78d-4766-81ba-e05f3d0229a1';

-- Tarrasch (Cf6) [5] Cc3
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{5}', coalesce(nullif(move_marks#>'{5}', 'null'::jsonb), '{}'::jsonb), true), '{5,arrows}', coalesce(move_marks#>'{5,arrows}', '[]'::jsonb) || '[{"from":"b1","to":"c3","color":"red"}]'::jsonb, true)
 where id = '07bb5d3e-c78d-4766-81ba-e05f3d0229a1' and not coalesce(move_marks#>'{5,arrows}', '[]'::jsonb) @> '[{"from":"b1","to":"c3","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'b985052e-248e-4d10-ab41-d697fc7c7c48';

-- Atacul cu Patru Pioni (f4) [7] c5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{7}', coalesce(nullif(move_marks#>'{7}', 'null'::jsonb), '{}'::jsonb), true), '{7,arrows}', coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) || '[{"from":"c7","to":"c5","color":"green"}]'::jsonb, true)
 where id = 'b985052e-248e-4d10-ab41-d697fc7c7c48' and not coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) @> '[{"from":"c7","to":"c5","color":"green"}]'::jsonb;

update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) where opening_line_id = '591d8d80-04c7-4a9c-a74f-2b4ec279f423';

-- Gambitul Regelui Respins: Falkbeer [22] Rd2
update middlegame_plans set move_marks = jsonb_set(jsonb_set(move_marks, '{3}', coalesce(nullif(move_marks#>'{3}', 'null'::jsonb), '{}'::jsonb), true), '{3,arrows}', coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) || '[{"from":"e1","to":"d2","color":"green"}]'::jsonb, true)
 where opening_line_id = '591d8d80-04c7-4a9c-a74f-2b4ec279f423' and not coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) @> '[{"from":"e1","to":"d2","color":"green"}]'::jsonb;

-- Gambitul Regelui Respins: Falkbeer / Dacă adversarul joacă 4…Dxd5 [8] Cf6
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,8}', coalesce(nullif(variante#>'{2,move_marks,8}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,8,arrows}', coalesce(variante#>'{2,move_marks,8,arrows}', '[]'::jsonb) || '[{"from":"g8","to":"f6","color":"red"}]'::jsonb, true)
 where id = '591d8d80-04c7-4a9c-a74f-2b4ec279f423' and not coalesce(variante#>'{2,move_marks,8,arrows}', '[]'::jsonb) @> '[{"from":"g8","to":"f6","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'cb9a5ea6-d2c3-4dc8-acaa-4e2b7b9c9ef9';

-- Colle vs Indian (g6, Ng7) [10] e5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{10}', coalesce(nullif(move_marks#>'{10}', 'null'::jsonb), '{}'::jsonb), true), '{10,arrows}', coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e5","color":"red"}]'::jsonb, true)
 where id = 'cb9a5ea6-d2c3-4dc8-acaa-4e2b7b9c9ef9' and not coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f';

-- Capcana 3…Cd4 (Blackburne Shilling) [8] c3
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{8}', coalesce(nullif(move_marks#>'{8}', 'null'::jsonb), '{}'::jsonb), true), '{8,arrows}', coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) || '[{"from":"c2","to":"c3","color":"green"}]'::jsonb, true)
 where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f' and not coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) @> '[{"from":"c2","to":"c3","color":"green"}]'::jsonb;

-- Semi-Slavă: e6, Cd7 / Dacă adversarul joacă 6.Nd3 [11] Dc2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,11}', coalesce(nullif(variante#>'{1,move_marks,11}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,11,arrows}', coalesce(variante#>'{1,move_marks,11,arrows}', '[]'::jsonb) || '[{"from":"d1","to":"c2","color":"red"}]'::jsonb, true)
 where id = '39397fab-0d28-42d2-adc8-68b3202195c9' and not coalesce(variante#>'{1,move_marks,11,arrows}', '[]'::jsonb) @> '[{"from":"d1","to":"c2","color":"red"}]'::jsonb;

-- Semi-Slavă: e6, Cd7 / Dacă adversarul joacă 6.Ne2 [11] Dc2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,11}', coalesce(nullif(variante#>'{2,move_marks,11}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,11,arrows}', coalesce(variante#>'{2,move_marks,11,arrows}', '[]'::jsonb) || '[{"from":"d1","to":"c2","color":"red"}]'::jsonb, true)
 where id = '39397fab-0d28-42d2-adc8-68b3202195c9' and not coalesce(variante#>'{2,move_marks,11,arrows}', '[]'::jsonb) @> '[{"from":"d1","to":"c2","color":"red"}]'::jsonb;

-- Semi-Slavă: e6, Cd7 / Dacă adversarul joacă 6.Ne2 [15] b4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,15}', coalesce(nullif(variante#>'{2,move_marks,15}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,15,arrows}', coalesce(variante#>'{2,move_marks,15,arrows}', '[]'::jsonb) || '[{"from":"b2","to":"b4","color":"red"}]'::jsonb, true)
 where id = '39397fab-0d28-42d2-adc8-68b3202195c9' and not coalesce(variante#>'{2,move_marks,15,arrows}', '[]'::jsonb) @> '[{"from":"b2","to":"b4","color":"red"}]'::jsonb;

-- Semi-Slavă: e6, Cd7 / Dacă adversarul joacă 6.Ne2 [15] e5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,15}', coalesce(nullif(variante#>'{2,move_marks,15}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,15,arrows}', coalesce(variante#>'{2,move_marks,15,arrows}', '[]'::jsonb) || '[{"from":"e6","to":"e5","color":"green"}]'::jsonb, true)
 where id = '39397fab-0d28-42d2-adc8-68b3202195c9' and not coalesce(variante#>'{2,move_marks,15,arrows}', '[]'::jsonb) @> '[{"from":"e6","to":"e5","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '1c4b08da-030d-4239-b4c3-7cc5f1acad00';

-- Atacul cu Patru Pioni: c4, f4 [9] e6
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{9}', coalesce(nullif(move_marks#>'{9}', 'null'::jsonb), '{}'::jsonb), true), '{9,arrows}', coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e6","color":"green"}]'::jsonb, true)
 where id = '1c4b08da-030d-4239-b4c3-7cc5f1acad00' and not coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e6","color":"green"}]'::jsonb;

-- Atacul cu Patru Pioni: c4, f4 / Dacă adversarul joacă 6.Cf3 [11] Ne3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,11}', coalesce(nullif(variante#>'{0,move_marks,11}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,11,arrows}', coalesce(variante#>'{0,move_marks,11,arrows}', '[]'::jsonb) || '[{"from":"c1","to":"e3","color":"red"}]'::jsonb, true)
 where id = '1c4b08da-030d-4239-b4c3-7cc5f1acad00' and not coalesce(variante#>'{0,move_marks,11,arrows}', '[]'::jsonb) @> '[{"from":"c1","to":"e3","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '6b730897-0f0b-4dce-b616-16ffdba8a9e6';

-- Varianta Clasică: Ne7, rocadă [7] d5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{7}', coalesce(nullif(move_marks#>'{7}', 'null'::jsonb), '{}'::jsonb), true), '{7,arrows}', coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) || '[{"from":"d7","to":"d5","color":"green"}]'::jsonb, true)
 where id = '6b730897-0f0b-4dce-b616-16ffdba8a9e6' and not coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) @> '[{"from":"d7","to":"d5","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '6b730897-0f0b-4dce-b616-16ffdba8a9e6';

-- Varianta Clasică: Ne7, rocadă [7] d6
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{7}', coalesce(nullif(move_marks#>'{7}', 'null'::jsonb), '{}'::jsonb), true), '{7,arrows}', coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) || '[{"from":"d7","to":"d6","color":"green"}]'::jsonb, true)
 where id = '6b730897-0f0b-4dce-b616-16ffdba8a9e6' and not coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) @> '[{"from":"d7","to":"d6","color":"green"}]'::jsonb;

-- Varianta Clasică: Ne7, rocadă / Dacă adversarul joacă 3.e3 [11] e4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,11}', coalesce(nullif(variante#>'{0,move_marks,11}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,11,arrows}', coalesce(variante#>'{0,move_marks,11,arrows}', '[]'::jsonb) || '[{"from":"e3","to":"e4","color":"red"}]'::jsonb, true)
 where id = '6b730897-0f0b-4dce-b616-16ffdba8a9e6' and not coalesce(variante#>'{0,move_marks,11,arrows}', '[]'::jsonb) @> '[{"from":"e3","to":"e4","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '50eb2fb8-dd83-4d80-8404-ce62e62d6329';

-- Gambitul Damei Acceptat (dxc4) [12] b5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{12}', coalesce(nullif(move_marks#>'{12}', 'null'::jsonb), '{}'::jsonb), true), '{12,arrows}', coalesce(move_marks#>'{12,arrows}', '[]'::jsonb) || '[{"from":"b7","to":"b5","color":"red"}]'::jsonb, true)
 where id = '50eb2fb8-dd83-4d80-8404-ce62e62d6329' and not coalesce(move_marks#>'{12,arrows}', '[]'::jsonb) @> '[{"from":"b7","to":"b5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa';

-- Varianta Principală: Nf5, a6 [3] e6
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{3}', coalesce(nullif(move_marks#>'{3}', 'null'::jsonb), '{}'::jsonb), true), '{3,arrows}', coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e6","color":"green"}]'::jsonb, true)
 where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa' and not coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e6","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa';

-- Varianta Principală: Nf5, a6 [9] b5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{9}', coalesce(nullif(move_marks#>'{9}', 'null'::jsonb), '{}'::jsonb), true), '{9,arrows}', coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) || '[{"from":"b7","to":"b5","color":"green"}]'::jsonb, true)
 where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa' and not coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) @> '[{"from":"b7","to":"b5","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa';

-- Varianta Principală: Nf5, a6 [9] e6
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{9}', coalesce(nullif(move_marks#>'{9}', 'null'::jsonb), '{}'::jsonb), true), '{9,arrows}', coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e6","color":"green"}]'::jsonb, true)
 where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa' and not coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e6","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa';

-- Varianta Principală: Nf5, a6 [17] e4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{17}', coalesce(nullif(move_marks#>'{17}', 'null'::jsonb), '{}'::jsonb), true), '{17,arrows}', coalesce(move_marks#>'{17,arrows}', '[]'::jsonb) || '[{"from":"e3","to":"e4","color":"red"}]'::jsonb, true)
 where id = 'b6c9d551-9c8d-4c9c-91a1-07434612e1aa' and not coalesce(move_marks#>'{17,arrows}', '[]'::jsonb) @> '[{"from":"e3","to":"e4","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '18d5cbda-3b68-4b37-9212-a7c7cbd5ba0b';

-- Winawer (Nb4) [1] d5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{1}', coalesce(nullif(move_marks#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,arrows}', coalesce(move_marks#>'{1,arrows}', '[]'::jsonb) || '[{"from":"d7","to":"d5","color":"green"}]'::jsonb, true)
 where id = '18d5cbda-3b68-4b37-9212-a7c7cbd5ba0b' and not coalesce(move_marks#>'{1,arrows}', '[]'::jsonb) @> '[{"from":"d7","to":"d5","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '70abe751-e636-4b73-8388-c6400978633d';

-- Varianta Clasică (Nf5) [11] h5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{11}', coalesce(nullif(move_marks#>'{11}', 'null'::jsonb), '{}'::jsonb), true), '{11,arrows}', coalesce(move_marks#>'{11,arrows}', '[]'::jsonb) || '[{"from":"h4","to":"h5","color":"red"}]'::jsonb, true)
 where id = '70abe751-e636-4b73-8388-c6400978633d' and not coalesce(move_marks#>'{11,arrows}', '[]'::jsonb) @> '[{"from":"h4","to":"h5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '70abe751-e636-4b73-8388-c6400978633d';

-- Varianta Clasică (Nf5) [13] Cgf6
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{13}', coalesce(nullif(move_marks#>'{13}', 'null'::jsonb), '{}'::jsonb), true), '{13,arrows}', coalesce(move_marks#>'{13,arrows}', '[]'::jsonb) || '[{"from":"g8","to":"f6","color":"green"}]'::jsonb, true)
 where id = '70abe751-e636-4b73-8388-c6400978633d' and not coalesce(move_marks#>'{13,arrows}', '[]'::jsonb) @> '[{"from":"g8","to":"f6","color":"green"}]'::jsonb;

update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) where opening_line_id = '70abe751-e636-4b73-8388-c6400978633d';

-- Varianta Clasică (Nf5) [23] c5
update middlegame_plans set move_marks = jsonb_set(jsonb_set(move_marks, '{4}', coalesce(nullif(move_marks#>'{4}', 'null'::jsonb), '{}'::jsonb), true), '{4,arrows}', coalesce(move_marks#>'{4,arrows}', '[]'::jsonb) || '[{"from":"c6","to":"c5","color":"green"}]'::jsonb, true)
 where opening_line_id = '70abe751-e636-4b73-8388-c6400978633d' and not coalesce(move_marks#>'{4,arrows}', '[]'::jsonb) @> '[{"from":"c6","to":"c5","color":"green"}]'::jsonb;

-- Varianta Clasică (Nf5) / Dacă adversarul joacă 7.h5 [13] Cf3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,13}', coalesce(nullif(variante#>'{2,move_marks,13}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,13,arrows}', coalesce(variante#>'{2,move_marks,13,arrows}', '[]'::jsonb) || '[{"from":"g1","to":"f3","color":"red"}]'::jsonb, true)
 where id = '70abe751-e636-4b73-8388-c6400978633d' and not coalesce(variante#>'{2,move_marks,13,arrows}', '[]'::jsonb) @> '[{"from":"g1","to":"f3","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69';

-- Najdorf (a6) [3] d4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{3}', coalesce(nullif(move_marks#>'{3}', 'null'::jsonb), '{}'::jsonb), true), '{3,arrows}', coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) || '[{"from":"d2","to":"d4","color":"red"}]'::jsonb, true)
 where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and not coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) @> '[{"from":"d2","to":"d4","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69';

-- Najdorf (a6) [3] Cf6
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{3}', coalesce(nullif(move_marks#>'{3}', 'null'::jsonb), '{}'::jsonb), true), '{3,arrows}', coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) || '[{"from":"g8","to":"f6","color":"green"}]'::jsonb, true)
 where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and not coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) @> '[{"from":"g8","to":"f6","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69';

-- Najdorf (a6) [9] Cb5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{9}', coalesce(nullif(move_marks#>'{9}', 'null'::jsonb), '{}'::jsonb), true), '{9,arrows}', coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) || '[{"from":"d4","to":"b5","color":"red"}]'::jsonb, true)
 where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and not coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) @> '[{"from":"d4","to":"b5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69';

-- Najdorf (a6) [9] e5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{9}', coalesce(nullif(move_marks#>'{9}', 'null'::jsonb), '{}'::jsonb), true), '{9,arrows}', coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e5","color":"green"}]'::jsonb, true)
 where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and not coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e5","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69';

-- Najdorf (a6) [11] f3
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{11}', coalesce(nullif(move_marks#>'{11}', 'null'::jsonb), '{}'::jsonb), true), '{11,arrows}', coalesce(move_marks#>'{11,arrows}', '[]'::jsonb) || '[{"from":"f2","to":"f3","color":"red"}]'::jsonb, true)
 where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and not coalesce(move_marks#>'{11,arrows}', '[]'::jsonb) @> '[{"from":"f2","to":"f3","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69';

-- Najdorf (a6) [13] g4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{13}', coalesce(nullif(move_marks#>'{13}', 'null'::jsonb), '{}'::jsonb), true), '{13,arrows}', coalesce(move_marks#>'{13,arrows}', '[]'::jsonb) || '[{"from":"g2","to":"g4","color":"red"}]'::jsonb, true)
 where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and not coalesce(move_marks#>'{13,arrows}', '[]'::jsonb) @> '[{"from":"g2","to":"g4","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69';

-- Najdorf (a6) [15] g4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{15}', coalesce(nullif(move_marks#>'{15}', 'null'::jsonb), '{}'::jsonb), true), '{15,arrows}', coalesce(move_marks#>'{15,arrows}', '[]'::jsonb) || '[{"from":"g2","to":"g4","color":"red"}]'::jsonb, true)
 where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and not coalesce(move_marks#>'{15,arrows}', '[]'::jsonb) @> '[{"from":"g2","to":"g4","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69';

-- Najdorf (a6) [15] Dd2
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{15}', coalesce(nullif(move_marks#>'{15}', 'null'::jsonb), '{}'::jsonb), true), '{15,arrows}', coalesce(move_marks#>'{15,arrows}', '[]'::jsonb) || '[{"from":"d1","to":"d2","color":"red"}]'::jsonb, true)
 where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and not coalesce(move_marks#>'{15,arrows}', '[]'::jsonb) @> '[{"from":"d1","to":"d2","color":"red"}]'::jsonb;

-- Najdorf (a6) / Dacă adversarul joacă 7.Cf3 [13] Cb3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,13}', coalesce(nullif(variante#>'{2,move_marks,13}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,13,arrows}', coalesce(variante#>'{2,move_marks,13,arrows}', '[]'::jsonb) || '[{"from":"d4","to":"b3","color":"red"}]'::jsonb, true)
 where id = '3c88cf61-a4fa-4c4d-96e7-6d2187023b69' and not coalesce(variante#>'{2,move_marks,13,arrows}', '[]'::jsonb) @> '[{"from":"d4","to":"b3","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '25633cb3-0436-4dba-b525-ec3fc960d31b';

-- Anti-Benoni London (vs c5) [2] d5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{2}', coalesce(nullif(move_marks#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,arrows}', coalesce(move_marks#>'{2,arrows}', '[]'::jsonb) || '[{"from":"d4","to":"d5","color":"green"}]'::jsonb, true)
 where id = '25633cb3-0436-4dba-b525-ec3fc960d31b' and not coalesce(move_marks#>'{2,arrows}', '[]'::jsonb) @> '[{"from":"d4","to":"d5","color":"green"}]'::jsonb;

-- Anti-Benoni London (vs c5) / Dacă adversarul joacă 5…Cc6 [16] e5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,16}', coalesce(nullif(variante#>'{1,move_marks,16}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,16,arrows}', coalesce(variante#>'{1,move_marks,16,arrows}', '[]'::jsonb) || '[{"from":"e6","to":"e5","color":"red"}]'::jsonb, true)
 where id = '25633cb3-0436-4dba-b525-ec3fc960d31b' and not coalesce(variante#>'{1,move_marks,16,arrows}', '[]'::jsonb) @> '[{"from":"e6","to":"e5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '92e3e10b-5468-4574-ab6a-b542afdc7b85';

-- Gambitul Damei Respins: Ortodox (e6) [8] e4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{8}', coalesce(nullif(move_marks#>'{8}', 'null'::jsonb), '{}'::jsonb), true), '{8,arrows}', coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) || '[{"from":"e2","to":"e4","color":"green"}]'::jsonb, true)
 where id = '92e3e10b-5468-4574-ab6a-b542afdc7b85' and not coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) @> '[{"from":"e2","to":"e4","color":"green"}]'::jsonb;

-- Gambitul Damei Respins: Ortodox (e6) / Dacă adversarul joacă 4…Nb4 [8] Ne7
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,8}', coalesce(nullif(variante#>'{2,move_marks,8}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,8,arrows}', coalesce(variante#>'{2,move_marks,8,arrows}', '[]'::jsonb) || '[{"from":"b4","to":"e7","color":"red"}]'::jsonb, true)
 where id = '92e3e10b-5468-4574-ab6a-b542afdc7b85' and not coalesce(variante#>'{2,move_marks,8,arrows}', '[]'::jsonb) @> '[{"from":"b4","to":"e7","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '9b342dbf-a480-4b73-9c4a-3e8651f94971';

-- Varianta Dc2: Classică [5] e4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{5}', coalesce(nullif(move_marks#>'{5}', 'null'::jsonb), '{}'::jsonb), true), '{5,arrows}', coalesce(move_marks#>'{5,arrows}', '[]'::jsonb) || '[{"from":"e2","to":"e4","color":"red"}]'::jsonb, true)
 where id = '9b342dbf-a480-4b73-9c4a-3e8651f94971' and not coalesce(move_marks#>'{5,arrows}', '[]'::jsonb) @> '[{"from":"e2","to":"e4","color":"red"}]'::jsonb;

-- Varianta Dc2: Classică / Dacă adversarul joacă 6.bxc3 [11] Dxc3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,11}', coalesce(nullif(variante#>'{2,move_marks,11}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,11,arrows}', coalesce(variante#>'{2,move_marks,11,arrows}', '[]'::jsonb) || '[{"from":"c2","to":"c3","color":"red"}]'::jsonb, true)
 where id = '9b342dbf-a480-4b73-9c4a-3e8651f94971' and not coalesce(variante#>'{2,move_marks,11,arrows}', '[]'::jsonb) @> '[{"from":"c2","to":"c3","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '5c021c8c-7aa5-4302-9d8b-d4305d623581';

-- Varianta Închisă: a6, d6, b5 [14] d4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{14}', coalesce(nullif(move_marks#>'{14}', 'null'::jsonb), '{}'::jsonb), true), '{14,arrows}', coalesce(move_marks#>'{14,arrows}', '[]'::jsonb) || '[{"from":"d2","to":"d4","color":"green"}]'::jsonb, true)
 where id = '5c021c8c-7aa5-4302-9d8b-d4305d623581' and not coalesce(move_marks#>'{14,arrows}', '[]'::jsonb) @> '[{"from":"d2","to":"d4","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '5c021c8c-7aa5-4302-9d8b-d4305d623581';

-- Varianta Închisă: a6, d6, b5 [16] Ng4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{16}', coalesce(nullif(move_marks#>'{16}', 'null'::jsonb), '{}'::jsonb), true), '{16,arrows}', coalesce(move_marks#>'{16,arrows}', '[]'::jsonb) || '[{"from":"c8","to":"g4","color":"red"}]'::jsonb, true)
 where id = '5c021c8c-7aa5-4302-9d8b-d4305d623581' and not coalesce(move_marks#>'{16,arrows}', '[]'::jsonb) @> '[{"from":"c8","to":"g4","color":"red"}]'::jsonb;

-- Varianta Închisă: a6, d6, b5 / Dacă adversarul face rocada la mutarea 7 [14] d5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,14}', coalesce(nullif(variante#>'{0,move_marks,14}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,14,arrows}', coalesce(variante#>'{0,move_marks,14,arrows}', '[]'::jsonb) || '[{"from":"d7","to":"d5","color":"red"}]'::jsonb, true)
 where id = '5c021c8c-7aa5-4302-9d8b-d4305d623581' and not coalesce(variante#>'{0,move_marks,14,arrows}', '[]'::jsonb) @> '[{"from":"d7","to":"d5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'e9aa4ada-d437-4d60-a738-5be7d95f0738';

-- Varianta Sämisch (f3, Ne3) [7] c5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{7}', coalesce(nullif(move_marks#>'{7}', 'null'::jsonb), '{}'::jsonb), true), '{7,arrows}', coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) || '[{"from":"c7","to":"c5","color":"green"}]'::jsonb, true)
 where id = 'e9aa4ada-d437-4d60-a738-5be7d95f0738' and not coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) @> '[{"from":"c7","to":"c5","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'e9aa4ada-d437-4d60-a738-5be7d95f0738';

-- Varianta Sämisch (f3, Ne3) [9] g4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{9}', coalesce(nullif(move_marks#>'{9}', 'null'::jsonb), '{}'::jsonb), true), '{9,arrows}', coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) || '[{"from":"g2","to":"g4","color":"red"}]'::jsonb, true)
 where id = 'e9aa4ada-d437-4d60-a738-5be7d95f0738' and not coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) @> '[{"from":"g2","to":"g4","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'e9aa4ada-d437-4d60-a738-5be7d95f0738';

-- Varianta Sämisch (f3, Ne3) [15] h4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{15}', coalesce(nullif(move_marks#>'{15}', 'null'::jsonb), '{}'::jsonb), true), '{15,arrows}', coalesce(move_marks#>'{15,arrows}', '[]'::jsonb) || '[{"from":"h2","to":"h4","color":"red"}]'::jsonb, true)
 where id = 'e9aa4ada-d437-4d60-a738-5be7d95f0738' and not coalesce(move_marks#>'{15,arrows}', '[]'::jsonb) @> '[{"from":"h2","to":"h4","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '1c6d1336-e912-47c0-a711-99990fd2f9d5';

-- Varianta Schimb (cxd5) [9] e3
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{9}', coalesce(nullif(move_marks#>'{9}', 'null'::jsonb), '{}'::jsonb), true), '{9,arrows}', coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) || '[{"from":"e2","to":"e3","color":"red"}]'::jsonb, true)
 where id = '1c6d1336-e912-47c0-a711-99990fd2f9d5' and not coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) @> '[{"from":"e2","to":"e3","color":"red"}]'::jsonb;

-- Varianta Schimb (cxd5) / Dacă adversarul joacă 5.Cf3 [9] Nf4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,9}', coalesce(nullif(variante#>'{2,move_marks,9}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,9,arrows}', coalesce(variante#>'{2,move_marks,9,arrows}', '[]'::jsonb) || '[{"from":"c1","to":"f4","color":"red"}]'::jsonb, true)
 where id = '1c6d1336-e912-47c0-a711-99990fd2f9d5' and not coalesce(variante#>'{2,move_marks,9,arrows}', '[]'::jsonb) @> '[{"from":"c1","to":"f4","color":"red"}]'::jsonb;

-- Atacul Austrian: f4, Cf3 / Dacă adversarul joacă 6.Nd3 [11] Ne2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,11}', coalesce(nullif(variante#>'{1,move_marks,11}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,11,arrows}', coalesce(variante#>'{1,move_marks,11,arrows}', '[]'::jsonb) || '[{"from":"d3","to":"e2","color":"red"}]'::jsonb, true)
 where id = '51608007-6b6c-4849-b29d-0daad96c56b5' and not coalesce(variante#>'{1,move_marks,11,arrows}', '[]'::jsonb) @> '[{"from":"d3","to":"e2","color":"red"}]'::jsonb;

-- Atacul Austrian: f4, Cf3 / Dacă adversarul joacă 6.Nc4 [11] Ne2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,11}', coalesce(nullif(variante#>'{2,move_marks,11}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,11,arrows}', coalesce(variante#>'{2,move_marks,11,arrows}', '[]'::jsonb) || '[{"from":"c4","to":"e2","color":"red"}]'::jsonb, true)
 where id = '51608007-6b6c-4849-b29d-0daad96c56b5' and not coalesce(variante#>'{2,move_marks,11,arrows}', '[]'::jsonb) @> '[{"from":"c4","to":"e2","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '3f3424a5-2bcf-44d7-98d1-88c8f304a558';

-- Atacul 150: Ne3, Dd2, f3 [11] g4
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{11}', coalesce(nullif(move_marks#>'{11}', 'null'::jsonb), '{}'::jsonb), true), '{11,arrows}', coalesce(move_marks#>'{11,arrows}', '[]'::jsonb) || '[{"from":"g2","to":"g4","color":"red"}]'::jsonb, true)
 where id = '3f3424a5-2bcf-44d7-98d1-88c8f304a558' and not coalesce(move_marks#>'{11,arrows}', '[]'::jsonb) @> '[{"from":"g2","to":"g4","color":"red"}]'::jsonb;

-- Atacul 150: Ne3, Dd2, f3 / Dacă adversarul joacă 5.f3 [9] g4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,9}', coalesce(nullif(variante#>'{0,move_marks,9}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,9,arrows}', coalesce(variante#>'{0,move_marks,9,arrows}', '[]'::jsonb) || '[{"from":"g2","to":"g4","color":"red"}]'::jsonb, true)
 where id = '3f3424a5-2bcf-44d7-98d1-88c8f304a558' and not coalesce(variante#>'{0,move_marks,9,arrows}', '[]'::jsonb) @> '[{"from":"g2","to":"g4","color":"red"}]'::jsonb;

-- Atacul 150: Ne3, Dd2, f3 / Dacă adversarul joacă 5.Nd3 [9] Dd2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,9}', coalesce(nullif(variante#>'{1,move_marks,9}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,9,arrows}', coalesce(variante#>'{1,move_marks,9,arrows}', '[]'::jsonb) || '[{"from":"d1","to":"d2","color":"red"}]'::jsonb, true)
 where id = '3f3424a5-2bcf-44d7-98d1-88c8f304a558' and not coalesce(variante#>'{1,move_marks,9,arrows}', '[]'::jsonb) @> '[{"from":"d1","to":"d2","color":"red"}]'::jsonb;

update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) where opening_line_id = '33368253-af12-4e48-a7d6-4b0d729883ee';

-- Varianta Modernă: d4, Cf3 [19] c5
update middlegame_plans set move_marks = jsonb_set(jsonb_set(move_marks, '{0}', coalesce(nullif(move_marks#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,arrows}', coalesce(move_marks#>'{0,arrows}', '[]'::jsonb) || '[{"from":"c7","to":"c5","color":"green"}]'::jsonb, true)
 where opening_line_id = '33368253-af12-4e48-a7d6-4b0d729883ee' and not coalesce(move_marks#>'{0,arrows}', '[]'::jsonb) @> '[{"from":"c7","to":"c5","color":"green"}]'::jsonb;

update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) where opening_line_id = '33368253-af12-4e48-a7d6-4b0d729883ee';

-- Varianta Modernă: d4, Cf3 [19] f6
update middlegame_plans set move_marks = jsonb_set(jsonb_set(move_marks, '{0}', coalesce(nullif(move_marks#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,arrows}', coalesce(move_marks#>'{0,arrows}', '[]'::jsonb) || '[{"from":"f7","to":"f6","color":"green"}]'::jsonb, true)
 where opening_line_id = '33368253-af12-4e48-a7d6-4b0d729883ee' and not coalesce(move_marks#>'{0,arrows}', '[]'::jsonb) @> '[{"from":"f7","to":"f6","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '24755074-e07c-438e-a60f-e91f89c38e62';

-- Colle-Zukertort (b3, Nb2) [8] c3
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{8}', coalesce(nullif(move_marks#>'{8}', 'null'::jsonb), '{}'::jsonb), true), '{8,arrows}', coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) || '[{"from":"c2","to":"c3","color":"green"}]'::jsonb, true)
 where id = '24755074-e07c-438e-a60f-e91f89c38e62' and not coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) @> '[{"from":"c2","to":"c3","color":"green"}]'::jsonb;

-- Colle-Zukertort (b3, Nb2) / Dacă adversarul joacă 6…Ne7 [16] b5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,16}', coalesce(nullif(variante#>'{2,move_marks,16}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,16,arrows}', coalesce(variante#>'{2,move_marks,16,arrows}', '[]'::jsonb) || '[{"from":"b7","to":"b5","color":"red"}]'::jsonb, true)
 where id = '24755074-e07c-438e-a60f-e91f89c38e62' and not coalesce(variante#>'{2,move_marks,16,arrows}', '[]'::jsonb) @> '[{"from":"b7","to":"b5","color":"red"}]'::jsonb;

-- Varianta Schimb: exd6 / Dacă adversarul joacă 6.Cf3 [11] Cc3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,11}', coalesce(nullif(variante#>'{0,move_marks,11}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,11,arrows}', coalesce(variante#>'{0,move_marks,11,arrows}', '[]'::jsonb) || '[{"from":"b1","to":"c3","color":"red"}]'::jsonb, true)
 where id = '890193ea-a5d2-4729-9f0f-fb7533572b17' and not coalesce(variante#>'{0,move_marks,11,arrows}', '[]'::jsonb) @> '[{"from":"b1","to":"c3","color":"red"}]'::jsonb;

-- Varianta Schimb: exd6 / Dacă adversarul joacă 7.Cf3 [13] Ne3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,13}', coalesce(nullif(variante#>'{1,move_marks,13}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,13,arrows}', coalesce(variante#>'{1,move_marks,13,arrows}', '[]'::jsonb) || '[{"from":"c1","to":"e3","color":"red"}]'::jsonb, true)
 where id = '890193ea-a5d2-4729-9f0f-fb7533572b17' and not coalesce(variante#>'{1,move_marks,13,arrows}', '[]'::jsonb) @> '[{"from":"c1","to":"e3","color":"red"}]'::jsonb;

-- Varianta Schimb: exd6 / Dacă adversarul joacă 7.d5 [15] Nb2
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,15}', coalesce(nullif(variante#>'{2,move_marks,15}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,15,arrows}', coalesce(variante#>'{2,move_marks,15,arrows}', '[]'::jsonb) || '[{"from":"c1","to":"b2","color":"red"}]'::jsonb, true)
 where id = '890193ea-a5d2-4729-9f0f-fb7533572b17' and not coalesce(variante#>'{2,move_marks,15,arrows}', '[]'::jsonb) @> '[{"from":"c1","to":"b2","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a';

-- Varianta Fianchetto (vs g6) [4] e3
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{4}', coalesce(nullif(move_marks#>'{4}', 'null'::jsonb), '{}'::jsonb), true), '{4,arrows}', coalesce(move_marks#>'{4,arrows}', '[]'::jsonb) || '[{"from":"e2","to":"e3","color":"green"}]'::jsonb, true)
 where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a' and not coalesce(move_marks#>'{4,arrows}', '[]'::jsonb) @> '[{"from":"e2","to":"e3","color":"green"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a';

-- Varianta Fianchetto (vs g6) [6] e5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{6}', coalesce(nullif(move_marks#>'{6}', 'null'::jsonb), '{}'::jsonb), true), '{6,arrows}', coalesce(move_marks#>'{6,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e5","color":"red"}]'::jsonb, true)
 where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a' and not coalesce(move_marks#>'{6,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a';

-- Varianta Fianchetto (vs g6) [6] c5
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{6}', coalesce(nullif(move_marks#>'{6}', 'null'::jsonb), '{}'::jsonb), true), '{6,arrows}', coalesce(move_marks#>'{6,arrows}', '[]'::jsonb) || '[{"from":"c7","to":"c5","color":"red"}]'::jsonb, true)
 where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a' and not coalesce(move_marks#>'{6,arrows}', '[]'::jsonb) @> '[{"from":"c7","to":"c5","color":"red"}]'::jsonb;

-- Varianta Fianchetto (vs g6) / Dacă adversarul joacă 3…e6 [6] Ce7
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,6}', coalesce(nullif(variante#>'{1,move_marks,6}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,6,arrows}', coalesce(variante#>'{1,move_marks,6,arrows}', '[]'::jsonb) || '[{"from":"g8","to":"e7","color":"red"}]'::jsonb, true)
 where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a' and not coalesce(variante#>'{1,move_marks,6,arrows}', '[]'::jsonb) @> '[{"from":"g8","to":"e7","color":"red"}]'::jsonb;

-- Varianta Fianchetto (vs g6) / Dacă adversarul joacă 4…Cd7 [14] e5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,14}', coalesce(nullif(variante#>'{2,move_marks,14}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,14,arrows}', coalesce(variante#>'{2,move_marks,14,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e5","color":"red"}]'::jsonb, true)
 where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a' and not coalesce(variante#>'{2,move_marks,14,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e5","color":"red"}]'::jsonb;

update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '8eac1248-86b5-48ba-9267-451885085fb4';

-- Scheveningen: Atacul Keres (g4) [3] Cf6
update opening_lines set move_marks = jsonb_set(jsonb_set(move_marks, '{3}', coalesce(nullif(move_marks#>'{3}', 'null'::jsonb), '{}'::jsonb), true), '{3,arrows}', coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) || '[{"from":"g8","to":"f6","color":"green"}]'::jsonb, true)
 where id = '8eac1248-86b5-48ba-9267-451885085fb4' and not coalesce(move_marks#>'{3,arrows}', '[]'::jsonb) @> '[{"from":"g8","to":"f6","color":"green"}]'::jsonb;

-- Scheveningen: Atacul Keres (g4) / Dacă adversarul joacă 6.Ne3 [11] g4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,11}', coalesce(nullif(variante#>'{1,move_marks,11}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,11,arrows}', coalesce(variante#>'{1,move_marks,11,arrows}', '[]'::jsonb) || '[{"from":"g2","to":"g4","color":"red"}]'::jsonb, true)
 where id = '8eac1248-86b5-48ba-9267-451885085fb4' and not coalesce(variante#>'{1,move_marks,11,arrows}', '[]'::jsonb) @> '[{"from":"g2","to":"g4","color":"red"}]'::jsonb;

-- Scheveningen: Atacul Keres (g4) / Dacă adversarul joacă 6.Ne3 [13] g4
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{1}', coalesce(nullif(variante#>'{1}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks}', coalesce(nullif(variante#>'{1,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,13}', coalesce(nullif(variante#>'{1,move_marks,13}', 'null'::jsonb), '{}'::jsonb), true), '{1,move_marks,13,arrows}', coalesce(variante#>'{1,move_marks,13,arrows}', '[]'::jsonb) || '[{"from":"g2","to":"g4","color":"red"}]'::jsonb, true)
 where id = '8eac1248-86b5-48ba-9267-451885085fb4' and not coalesce(variante#>'{1,move_marks,13,arrows}', '[]'::jsonb) @> '[{"from":"g2","to":"g4","color":"red"}]'::jsonb;

-- Varianta Principală: Dxd5, Da5 / Dacă adversarul joacă 3.Cf3 [5] Cc3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,5}', coalesce(nullif(variante#>'{0,move_marks,5}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,5,arrows}', coalesce(variante#>'{0,move_marks,5,arrows}', '[]'::jsonb) || '[{"from":"b1","to":"c3","color":"red"}]'::jsonb, true)
 where id = '37b2c1b0-f77a-4775-978e-c72835e5f1bc' and not coalesce(variante#>'{0,move_marks,5,arrows}', '[]'::jsonb) @> '[{"from":"b1","to":"c3","color":"red"}]'::jsonb;

-- Varianta Principală: Dxd5, Da5 / Dacă adversarul joacă 5.Nd2 [9] Cf3
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{2}', coalesce(nullif(variante#>'{2}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks}', coalesce(nullif(variante#>'{2,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,9}', coalesce(nullif(variante#>'{2,move_marks,9}', 'null'::jsonb), '{}'::jsonb), true), '{2,move_marks,9,arrows}', coalesce(variante#>'{2,move_marks,9,arrows}', '[]'::jsonb) || '[{"from":"g1","to":"f3","color":"red"}]'::jsonb, true)
 where id = '37b2c1b0-f77a-4775-978e-c72835e5f1bc' and not coalesce(variante#>'{2,move_marks,9,arrows}', '[]'::jsonb) @> '[{"from":"g1","to":"f3","color":"red"}]'::jsonb;

-- Gambitul Regelui Acceptat: clasica cu 3...g5 / Dacă adversarul joacă 3…d6 [6] g5
update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante, '{0}', coalesce(nullif(variante#>'{0}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks}', coalesce(nullif(variante#>'{0,move_marks}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,6}', coalesce(nullif(variante#>'{0,move_marks,6}', 'null'::jsonb), '{}'::jsonb), true), '{0,move_marks,6,arrows}', coalesce(variante#>'{0,move_marks,6,arrows}', '[]'::jsonb) || '[{"from":"g7","to":"g5","color":"red"}]'::jsonb, true)
 where id = '23dc09de-9621-4448-b407-c112249bf892' and not coalesce(variante#>'{0,move_marks,6,arrows}', '[]'::jsonb) @> '[{"from":"g7","to":"g5","color":"red"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'bba57c05-b731-43f2-9ab2-cd09c322c5e4';

-- Capcana Dama pe d6: câmpul de pe care nu mai poţi repara nimic [8] e6
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{8}', coalesce(nullif(move_marks#>'{8}', 'null'::jsonb), '{}'::jsonb), true), '{8,arrows}', coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e6","color":"red"}]'::jsonb, true)
 where id = 'bba57c05-b731-43f2-9ab2-cd09c322c5e4' and not coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e6","color":"red"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'de60f363-d77a-4d9a-95d6-bef8887df65f';

-- Capcana Atacul cu Patru Pioni: dezvoltarea care vine cu o mutare prea târziu [16] exd5
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{16}', coalesce(nullif(move_marks#>'{16}', 'null'::jsonb), '{}'::jsonb), true), '{16,arrows}', coalesce(move_marks#>'{16,arrows}', '[]'::jsonb) || '[{"from":"e6","to":"d5","color":"red"}]'::jsonb, true)
 where id = 'de60f363-d77a-4d9a-95d6-bef8887df65f' and not coalesce(move_marks#>'{16,arrows}', '[]'::jsonb) @> '[{"from":"e6","to":"d5","color":"red"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = 'de60f363-d77a-4d9a-95d6-bef8887df65f';

-- Capcana Atacul cu Patru Pioni: dezvoltarea care vine cu o mutare prea târziu [18] fxe6
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{18}', coalesce(nullif(move_marks#>'{18}', 'null'::jsonb), '{}'::jsonb), true), '{18,arrows}', coalesce(move_marks#>'{18,arrows}', '[]'::jsonb) || '[{"from":"f7","to":"e6","color":"red"}]'::jsonb, true)
 where id = 'de60f363-d77a-4d9a-95d6-bef8887df65f' and not coalesce(move_marks#>'{18,arrows}', '[]'::jsonb) @> '[{"from":"f7","to":"e6","color":"red"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '72cdf8cd-3da3-4eb9-823e-8ecc314a7243';

-- Capcana Calul de pe c3, singurul care păzeşte e4 [7] e5
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{7}', coalesce(nullif(move_marks#>'{7}', 'null'::jsonb), '{}'::jsonb), true), '{7,arrows}', coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e5","color":"green"}]'::jsonb, true)
 where id = '72cdf8cd-3da3-4eb9-823e-8ecc314a7243' and not coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e5","color":"green"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '72cdf8cd-3da3-4eb9-823e-8ecc314a7243';

-- Capcana Calul de pe c3, singurul care păzeşte e4 [7] c5
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{7}', coalesce(nullif(move_marks#>'{7}', 'null'::jsonb), '{}'::jsonb), true), '{7,arrows}', coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) || '[{"from":"c7","to":"c5","color":"green"}]'::jsonb, true)
 where id = '72cdf8cd-3da3-4eb9-823e-8ecc314a7243' and not coalesce(move_marks#>'{7,arrows}', '[]'::jsonb) @> '[{"from":"c7","to":"c5","color":"green"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '7261e0fd-33fa-4d92-8d5d-f136d4b9e55b';

-- Capcana Contragambitul Falkbeer: pionul greşit luat [5] exd5
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{5}', coalesce(nullif(move_marks#>'{5}', 'null'::jsonb), '{}'::jsonb), true), '{5,arrows}', coalesce(move_marks#>'{5,arrows}', '[]'::jsonb) || '[{"from":"e4","to":"d5","color":"red"}]'::jsonb, true)
 where id = '7261e0fd-33fa-4d92-8d5d-f136d4b9e55b' and not coalesce(move_marks#>'{5,arrows}', '[]'::jsonb) @> '[{"from":"e4","to":"d5","color":"red"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '9b1ed28c-0c75-4c77-b641-8665a3186c71';

-- Capcana Najdorf: nebunul pe f4 şi pionul care loveşte două piese [9] e5
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{9}', coalesce(nullif(move_marks#>'{9}', 'null'::jsonb), '{}'::jsonb), true), '{9,arrows}', coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e5","color":"green"}]'::jsonb, true)
 where id = '9b1ed28c-0c75-4c77-b641-8665a3186c71' and not coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e5","color":"green"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '9b1ed28c-0c75-4c77-b641-8665a3186c71';

-- Capcana Najdorf: nebunul pe f4 şi pionul care loveşte două piese [9] e6
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{9}', coalesce(nullif(move_marks#>'{9}', 'null'::jsonb), '{}'::jsonb), true), '{9,arrows}', coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) || '[{"from":"e7","to":"e6","color":"green"}]'::jsonb, true)
 where id = '9b1ed28c-0c75-4c77-b641-8665a3186c71' and not coalesce(move_marks#>'{9,arrows}', '[]'::jsonb) @> '[{"from":"e7","to":"e6","color":"green"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '9b1ed28c-0c75-4c77-b641-8665a3186c71';

-- Capcana Najdorf: nebunul pe f4 şi pionul care loveşte două piese [13] exf4
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{13}', coalesce(nullif(move_marks#>'{13}', 'null'::jsonb), '{}'::jsonb), true), '{13,arrows}', coalesce(move_marks#>'{13,arrows}', '[]'::jsonb) || '[{"from":"e5","to":"f4","color":"green"}]'::jsonb, true)
 where id = '9b1ed28c-0c75-4c77-b641-8665a3186c71' and not coalesce(move_marks#>'{13,arrows}', '[]'::jsonb) @> '[{"from":"e5","to":"f4","color":"green"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '81462e04-b20b-444e-92b8-4eefbcd6a731';

-- Capcana Semi-Slavă: calul pe b6, iar c5 vine peste nebun [14] dxc4
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{14}', coalesce(nullif(move_marks#>'{14}', 'null'::jsonb), '{}'::jsonb), true), '{14,arrows}', coalesce(move_marks#>'{14,arrows}', '[]'::jsonb) || '[{"from":"d5","to":"c4","color":"red"}]'::jsonb, true)
 where id = '81462e04-b20b-444e-92b8-4eefbcd6a731' and not coalesce(move_marks#>'{14,arrows}', '[]'::jsonb) @> '[{"from":"d5","to":"c4","color":"red"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '55b3bf58-a89e-4f35-a4c9-0d9be428110b';

-- Capcana Matul de pe d6: greşeala clasică din Caro-Kann [8] Cgf6
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{8}', coalesce(nullif(move_marks#>'{8}', 'null'::jsonb), '{}'::jsonb), true), '{8,arrows}', coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) || '[{"from":"g8","to":"f6","color":"red"}]'::jsonb, true)
 where id = '55b3bf58-a89e-4f35-a4c9-0d9be428110b' and not coalesce(move_marks#>'{8,arrows}', '[]'::jsonb) @> '[{"from":"g8","to":"f6","color":"red"}]'::jsonb;

update opening_traps set move_marks = coalesce(move_marks, '{}'::jsonb) where id = '55b3bf58-a89e-4f35-a4c9-0d9be428110b';

-- Capcana Matul de pe d6: greşeala clasică din Caro-Kann [10] Cdf6
update opening_traps set move_marks = jsonb_set(jsonb_set(move_marks, '{10}', coalesce(nullif(move_marks#>'{10}', 'null'::jsonb), '{}'::jsonb), true), '{10,arrows}', coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) || '[{"from":"d7","to":"f6","color":"red"}]'::jsonb, true)
 where id = '55b3bf58-a89e-4f35-a4c9-0d9be428110b' and not coalesce(move_marks#>'{10,arrows}', '[]'::jsonb) @> '[{"from":"d7","to":"f6","color":"red"}]'::jsonb;

-- Varianta 6…Nb6 (variante[9]), scrisă întreagă: textul cu Stockfish trece la Ch6 / d5 (pagina 2,
-- cu săgeţile O-O şi Cxe5), iar finalul corectat. „Da4+” era greşit: pionul de pe d7 nu se mutase.
-- Motorul (adâncime 22): 11…gxf6 12.Nxh6 Cxc4 13.O-O, apoi 13…d6 14.Da4+ Rf7 15.Dxc4
-- sau 13…Rf7 14.De2 d6 15.Dxc4 (+4,7). După 11…Cxc4 12.fxg7 Tg8 13.Nxd8 (+6,3).
update opening_lines
   set variante = jsonb_set(variante, '{9}', (variante->9) || jsonb_build_object(
     'move_explanations', jsonb_build_object(
       '11', 'În această variantă, negrul preferă să retragă nebunul pe b6. Vom profita imediat de mutarea pasivă şi vom avansa unul dintre pionii centrali: e5!',
       '13', 'Calul alege să pătrundă în teritoriul nostru (Cg4), în loc să se retragă pe câmpul de start (Cg8). Vom continua să îl sâcâim, forţându-l din nou să se mute, prin h3.',
       '15', E'Ch6 este cea mai logică mutare, fiindcă adversarul nu vrea să îşi piardă calul pe gratis. Vom avansa şi celălalt pion central, pe d5, punând sub presiune şi celălalt cal, iar acum pionii noştri sunt cu adevărat o problemă pentru negru. Deşi la prima vedere pare o mutare simplu de reperat, doar unul din zece jucători între 1000 şi 1600 ELO ajunge să o joace.\n\n---\n\nDupă d5, avem un avantaj atât de mare, încât Stockfish sugerează pentru negru mutări precum O-O sau Cxe5, un sacrificiu care l-ar ajuta să recapete măcar o parte din iniţiativă.',
       '17', 'În caz că negrul optează pentru Ca5, avem Ng5, un atac asupra damei. Nu e necesar să apărăm sau să mutăm mereu o piesă atacată, cât timp putem să generăm o ameninţare mai puternică!',
       '19', 'Negrul blochează atacul cu f6, iar noi vom sacrifica din nou nebunul de pe c4 şi vom juca exf6!'),
     'move_marks', '{
       "14": {"arrows": [{"from": "f6", "to": "g8", "color": "red"}]},
       "16": {"squares": ["c6"], "pagini": [
         {"squares": ["c6"]},
         {"arrows": [{"from": "e8", "to": "g8", "color": "red"}, {"from": "c6", "to": "e5", "color": "red"}]}]},
       "18": {"squares": ["d8"], "arrows": [{"from": "a5", "to": "c4", "color": "red"}]},
       "20": {"arrows": [{"from": "a5", "to": "c4", "color": "red"}]},
       "final": {"squares": ["d8"], "pagini": [
         {"squares": ["d8"], "arrows": [{"from": "a5", "to": "c4", "color": "red"}, {"from": "f6", "to": "g7", "color": "green"}]},
         {"arrows": [{"from": "g7", "to": "f6", "color": "red"}, {"from": "g5", "to": "h6", "color": "green"}, {"from": "a5", "to": "c4", "color": "red"}, {"from": "e1", "to": "g1", "color": "green"}]},
         {"arrows": [{"from": "d7", "to": "d6", "color": "red"}, {"from": "d1", "to": "a4", "color": "green"}, {"from": "e8", "to": "f7", "color": "red"}, {"from": "d1", "to": "e2", "color": "green"}]},
         {"arrows": [{"from": "b1", "to": "c3", "color": "green"}, {"from": "a1", "to": "d1", "color": "green"}]}]}
     }'::jsonb,
     'final_text', E'Să observăm cum, dacă negrul joacă aici Cxc4, crezând că am uitat complet de nebunul care atârnă, avem lovitura de graţie fxg7, cu care dama de pe d8 nu mai are scăpare şi trebuie să fie cedată.\n\n---\n\nCel mai bun răspuns al negrului este gxf6. Luăm atunci calul de pe h6 cu nebunul (Nxh6). Dacă negrul ne ia acum nebunul de pe c4 (Cxc4), facem întâi rocada, ca să ne scoatem regele de pe coloana e, rămasă deschisă.\n\n---\n\nCalul de pe c4 rămâne fără apărare, iar dama noastră îl recâştigă. Dacă negrul joacă d6, eliberează diagonala spre regele lui, iar Da4+ devine şah, urmat de Dxc4. Dacă negrul îşi mută regele pe f7, dama ajunge la cal prin De2.\n\n---\n\nRămânem cu o piesă în plus, iar dezvoltarea devine simplă: calul de pe b1 vine pe c3, de unde susţine pionul de pe d5, iar turele ocupă coloana e şi coloana d, în spatele pionului nostru. În ambele cazuri, regele negru ajunge pe f7 şi nu mai poate face rocada, aşa că fiecare piesă pe care o aducem în joc îl pune şi mai tare în pericol.',
     'final_arrows', '[{"from": "a5", "to": "c4", "color": "red"}, {"from": "f6", "to": "g7", "color": "green"}]'::jsonb))
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
   and variante->9->>'nume' = 'Dacă adversarul joacă 6…Nb6';

do $$
begin
  if (select variante->9->>'final_text' from opening_lines where id = '6934b8f5-a458-41d5-962e-8d6d7325a503') like '%prin şahul Da4+%' then
    raise exception 'Finalul 6…Nb6 nu s-a rescris';
  end if;
end $$;

commit;
