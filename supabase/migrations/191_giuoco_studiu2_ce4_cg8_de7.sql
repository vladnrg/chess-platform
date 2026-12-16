-- Giuoco Piano, Studiul 2: trei variante după 6…Nb6 7.e5, cu textele utilizatorului (2026-12-16).
-- Toate mutările noi şi afirmaţiile trecute prin motor (adâncime 20–24).
--
-- 7…Ce4 (variante[10]): linia prelungită până la poziţia din analiza utilizatorului:
--   10…Ce7 11.Te1 h6 12.Dd3 Nxd4+ 13.Dxd4 hxg5 14.Cxg5 Cg6 15.Dg4 Cxe5 (fiecare mutare pe locul 1–2 la motor).
--   Corectate faţă de textele primite: după 8.Nd5 calul se poate apăra cu f5 (−1,9, mai bine decât Cxf2, −2,7);
--   după 10.Ng5, De8 e la fel de bună ca Ce7 (−3,88 / −3,87); după 16.Dh5 negrul nu e silit să dea dama:
--   16…Df6+ 17.Rg3 Dg6 schimbă damele (+4,4). Cea mai bună e 16.Txe5 (+6,6), spusă utilizatorului.
-- 7…Cg8 (variante[11]): după 10…dxe5, O-O e cea mai bună (+3,6); apoi bxa5 (+3,7). Te1 imediat lasă Cg4
--   (+2,2), iar după bxa5 Nxa5 tura de pe e1 şi calul de pe c3 ar sta în bătaia nebunului de pe a5. Ng5 rămâne bună.
-- 7…De7 (variante[12]): 8…Cg4 9.h3 în loc de 9.Cc3, cerut de utilizator (h3 +3,6, Cc3 +4,2 la adâncime 22),
--   apoi 9…d5 10.exd6 Dxd6 11.hxg4: toate primele mutări ale motorului.

update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante,
  '{10,moves_uci}', to_jsonb('e2e4 e7e5 g1f3 b8c6 f1c4 f8c5 c2c3 g8f6 d2d4 e5d4 c3d4 c5b6 e4e5 f6e4 c4d5 e4f2 e1f2 e8g8 c1g5 c6e7 h1e1 h7h6 d1d3 b6d4 d3d4 h6g5 f3g5 e7g6 d4g4 g6e5'::text)),
  '{10,move_explanations}', ((variante->10->'move_explanations') - '14' - '16' - '18') || jsonb_build_object(
    '13', E'Calul sare pe e4, o mutare aparent activă, dar care nu ameninţă practic nimic din poziţia noastră.\n\nCentralizăm nebunul prin Nd5. Aceasta e o mutare pe care o joacă doar 8% dintre jucătorii între 1000 şi 1600 ELO.',
    '15', 'Calul nu are unde să fugă, iar singurul mod de a-l proteja este f5. Cxf2 îi aduce negrului măcar un pion în schimbul calului. Vom juca Rxf2, bineînţeles.',
    '17', 'Negrul acceptă că are o piesă în minus şi îşi pune regele la adăpost prin rocadă. Atacăm dama prin Ng5, neoferind timp adversarului să se consolideze.',
    '19', 'De observat că negrul nu poate bloca atacul nebunului cu f6, fiindcă pionul este legat de rege de către nebunul nostru de câmpuri albe. De aceea, negrul joacă Ce7, o mutare extrem de pasivă, dar printre cele mai bune pe care le are, alături de retragerea damei pe e8 (De8). Ducem tura pe coloana e (Te1), în spatele pionului de pe e5.',
    '21', 'Negrul atacă nebunul de pe g5 cu h6. În loc să îl retragem, ducem dama pe d3, pe diagonala spre h7. Dacă negrul ia nebunul (hxg5), calul nostru ia înapoi (Cxg5) şi ameninţăm mat pe h7.',
    '23', 'Cu şahul Nxd4+, negrul ne scoate dama de pe diagonala spre h7. Luăm nebunul cu dama (Dxd4).',
    '25', 'Abia acum negrul ia nebunul de pe g5. Luăm înapoi cu calul (Cxg5), iar în faţa regelui negru nu mai rămâne niciun pion pe coloana h.',
    '27', 'Negrul aduce calul pe g6, de unde apără regele şi atacă pionul de pe e5. Ducem dama pe g4, aproape de regele negru.')),
  '{10,move_marks}', '{
    "16": {"arrows": [{"from": "f7", "to": "f5", "color": "red"}]},
    "18": {"squares": ["d8"]},
    "20": {"arrows": [{"from": "d8", "to": "e8", "color": "red"}]},
    "22": {"squares": ["g5"], "control": ["h7"], "arrows": [{"from": "h6", "to": "g5", "color": "red"}, {"from": "f3", "to": "g5", "color": "green"}]},
    "28": {"squares": ["e5"]},
    "final": {"control": ["h7"], "pagini": [
      {"control": ["h7"], "arrows": [{"from": "g4", "to": "h5", "color": "green"}, {"from": "h5", "to": "h7", "color": "green"}]},
      {"control": ["h7"], "arrows": [{"from": "g4", "to": "h5", "color": "green"}, {"from": "h5", "to": "h7", "color": "green"}, {"from": "d8", "to": "f6", "color": "red"}, {"from": "f6", "to": "g6", "color": "red"}]}]}
  }'::jsonb),
  '{10,final_text}', to_jsonb(E'Calul negru ia pionul de pe e5 şi ne atacă dama. Ducem dama pe h5, de unde ameninţă mat pe h7 (Dh7#), cu sprijinul calului de pe g5.\n\n---\n\nNegrul are o singură apărare bună: Df6+, urmat de Dg6, cu schimbul damelor. Orice altă mutare îl costă dama sau partida.'::text)),
  '{10,final_arrows}', '[{"from": "g4", "to": "h5", "color": "green"}, {"from": "h5", "to": "h7", "color": "green"}]'::jsonb)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
   and variante->10->>'nume' = 'Dacă adversarul joacă 7…Ce4';

update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante,
  '{11,move_explanations}', ((variante->11->'move_explanations') - '14' - '18') || jsonb_build_object(
    '13', 'Calul se retrage pe câmpul de start, pe g8. Atacăm şi celălalt cal cu d5.',
    '17', 'Adversarul încearcă să lupte pentru controlul centrului cu d6, dar nu a luat în calcul că şi-a lăsat calul fără câmpuri sigure. b4 garantează câştigarea calului.')),
  '{11,move_marks,final}', '{"squares": ["d8"], "pagini": [
      {"arrows": [{"from": "d6", "to": "e5", "color": "red"}, {"from": "e1", "to": "g1", "color": "green"}, {"from": "b4", "to": "a5", "color": "green"}]},
      {"squares": ["d8"], "arrows": [{"from": "d6", "to": "e5", "color": "red"}, {"from": "e1", "to": "g1", "color": "green"}, {"from": "b4", "to": "a5", "color": "green"}, {"from": "c1", "to": "g5", "color": "green"}]}]}'::jsonb),
  '{11,final_text}', to_jsonb(E'Putem spune că deschiderea a fost un succes. În cazul în care negrul decide să ne ia pionul din centru cu dxe5, nu ne grăbim să luăm înapoi cu Cxe5. Ne punem mai întâi regele la adăpost prin O-O, iar apoi luăm calul prins pe a5 (bxa5).\n\n---\n\nDupă aceea, ne putem continua liniştit dezvoltarea pieselor de pe partea damei, începând cu Ng5, care pune presiune şi aici pe dama negrului.'::text)),
  '{11,final_arrows}', '[{"from": "d6", "to": "e5", "color": "red"}, {"from": "e1", "to": "g1", "color": "green"}, {"from": "b4", "to": "a5", "color": "green"}]'::jsonb)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
   and variante->11->>'nume' = 'Dacă adversarul joacă 7…Cg8';

update opening_lines set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante,
  '{12,moves_uci}', to_jsonb('e2e4 e7e5 g1f3 b8c6 f1c4 f8c5 c2c3 g8f6 d2d4 e5d4 c3d4 c5b6 e4e5 d8e7 e1g1 f6g4 h2h3 d7d5 e5d6 e7d6 h3g4'::text)),
  '{12,move_explanations}', ((variante->12->'move_explanations') - '14' - '16' - '18') || jsonb_build_object(
    '13', 'Negrul joacă o mutare aparent sofisticată (De7), legându-ne pionul de rege, astfel încât nu putem captura calul de pe f6. Facem rocada şi reiniţiem ameninţarea exf6.',
    '15', 'Calul pleacă de pe f6 şi atacă pionul de pe e5. Îl sâcâim, ca şi până acum, prin h3.',
    '17', 'Negrul nu retrage calul, ci împinge pionul pe d5 şi ne atacă nebunul. Luăm pionul din trecere: pionul nostru de pe e5 îl ia pe cel de pe d5 şi ajunge pe d6.',
    '19', 'Dama negrului ia pionul de pe d6, iar nebunul nostru nu mai e atacat. Acum luăm calul rămas pe g4 (hxg4).')),
  '{12,move_marks}', '{
    "14": {"arrows": [{"from": "e5", "to": "f6", "color": "green"}]},
    "18": {"squares": ["c4"]},
    "final": {"squares": ["c6"]}
  }'::jsonb),
  '{12,final_text}', to_jsonb('Am câştigat un cal întreg. Dacă negrul face rocada, împingem d5 şi îi alungăm şi calul de pe c6.'::text)),
  '{12,final_arrows}', '[{"from": "e8", "to": "g8", "color": "red"}, {"from": "d4", "to": "d5", "color": "green"}]'::jsonb)
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
   and variante->12->>'nume' = 'Dacă adversarul joacă 7…De7';

do $$
declare v jsonb;
begin
  select variante into v from opening_lines where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
  if v->10->>'final_text' not like '%Df6+%' or v->11->>'final_text' not like '%bxa5%' or v->12->>'moves_uci' not like '%h2h3 d7d5%' then
    raise exception 'Variantele 7…Ce4 / 7…Cg8 / 7…De7 nu s-au rescris';
  end if;
end $$;
