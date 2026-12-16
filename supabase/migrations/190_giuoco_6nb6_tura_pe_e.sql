-- Giuoco Piano, 6…Nb6, pagina 3 a finalului: tura de pe coloana e desenată ca Ta1-e1.
-- În 189 era Tf1-e1 (plus Ta1-d1), dar tura ajunge pe f1 abia după rocadă, iar săgeata f1→e1
-- călca peste săgeata rocadei e1→g1 (biblioteca le desenează drepte, una peste alta).
-- a1→e1 se opreşte unde începe rocada; săgeata a1→d1 ar fi stat sub ea, aşa că pleacă.
update opening_lines
   set variante = jsonb_set(variante, '{9,move_marks,final,pagini,2,arrows}',
     '[{"from": "g7", "to": "f6", "color": "red"}, {"from": "g5", "to": "h6", "color": "green"}, {"from": "a5", "to": "c4", "color": "red"}, {"from": "e1", "to": "g1", "color": "green"},
       {"from": "e8", "to": "f7", "color": "red"}, {"from": "d1", "to": "e2", "color": "green"}, {"from": "e2", "to": "c4", "color": "green"},
       {"from": "b1", "to": "c3", "color": "green"}, {"from": "a1", "to": "e1", "color": "green"}]'::jsonb)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
   and variante->9->>'nume' = 'Dacă adversarul joacă 6…Nb6';
