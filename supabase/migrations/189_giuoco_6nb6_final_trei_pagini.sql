-- Giuoco Piano, varianta 6…Nb6 (variante[9]): finalul pe trei pagini, cu textele utilizatorului.
-- Pagina 2: „facem prima dată rocada (O-O), ca să ne ferim de De7+”.
-- Pagina 3: scoase paragrafele cu d6 / Da4+ şi Rf7 / De2, alipită pagina 4; „în spatele pionului
-- nostru” tăiat, „În ambele cazuri” scos (nu mai sunt două cazuri în text).
-- Săgeţile paginii 3 le păstrează pe ale paginii 2 (textul continuă aceeaşi secvenţă) şi adaugă
-- Rf7, De2 / Dxc4, Cc3, tura pe coloana e (Tf1-e1) şi tura pe coloana d (Ta1-d1).
-- Motorul (adâncime 22), după 13.O-O: 13…d6 14.Da4+ Rf7 15.Dxc4 (−4,69) sau 13…Rf7 14.De2 d6 15.Dxc4 (−4,80).
update opening_lines
   set variante = jsonb_set(jsonb_set(variante,
     '{9,final_text}',
     to_jsonb(E'Să observăm cum, dacă negrul joacă aici Cxc4, crezând că am uitat complet de nebunul care atârnă, avem lovitura de graţie fxg7, cu care dama de pe d8 nu mai are scăpare şi trebuie să fie cedată.\n\n---\n\nCel mai bun răspuns al negrului este gxf6. Luăm atunci calul de pe h6 cu nebunul (Nxh6). Dacă negrul ne ia apoi nebunul de pe c4 (Cxc4), facem prima dată rocada (O-O), ca să ne ferim de De7+.\n\n---\n\nCalul de pe c4 rămâne fără apărare, iar dama noastră îl recâştigă. Rămânem cu o piesă în plus, iar dezvoltarea devine simplă: calul de pe b1 vine pe c3, de unde susţine pionul de pe d5, iar turele ocupă coloana e şi coloana d. Regele negru ajunge pe f7 şi nu mai poate face rocada, aşa că fiecare piesă pe care o aducem în joc îl pune şi mai tare în pericol.'::text)),
     '{9,move_marks,final}',
     '{"squares": ["d8"], "pagini": [
        {"squares": ["d8"], "arrows": [{"from": "a5", "to": "c4", "color": "red"}, {"from": "f6", "to": "g7", "color": "green"}]},
        {"arrows": [{"from": "g7", "to": "f6", "color": "red"}, {"from": "g5", "to": "h6", "color": "green"}, {"from": "a5", "to": "c4", "color": "red"}, {"from": "e1", "to": "g1", "color": "green"}]},
        {"arrows": [{"from": "g7", "to": "f6", "color": "red"}, {"from": "g5", "to": "h6", "color": "green"}, {"from": "a5", "to": "c4", "color": "red"}, {"from": "e1", "to": "g1", "color": "green"},
                    {"from": "e8", "to": "f7", "color": "red"}, {"from": "d1", "to": "e2", "color": "green"}, {"from": "e2", "to": "c4", "color": "green"},
                    {"from": "b1", "to": "c3", "color": "green"}, {"from": "f1", "to": "e1", "color": "green"}, {"from": "a1", "to": "d1", "color": "green"}]}]}'::jsonb)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
   and variante->9->>'nume' = 'Dacă adversarul joacă 6…Nb6';

do $$
begin
  if (select variante->9->>'final_text' from opening_lines where id = '6934b8f5-a458-41d5-962e-8d6d7325a503') not like '%ca să ne ferim de De7+%' then
    raise exception 'Finalul 6…Nb6 nu s-a rescris';
  end if;
end $$;
