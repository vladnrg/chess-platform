-- Giuoco Piano, varianta 6…Nb6 (Studiul 2), textele utilizatorului din 2026-12-16,
-- plus linia prelungită cu 9…Ca5 10.Ng5 f6 11.exf6 (verificată cu motorul, adâncime 22:
-- 10.Ng5 +4,60 şi 11.exf6 +4,33 sunt cele mai bune; după 11…Cxc4 12.fxg7 Tg8 13.Nxd8 +6,25,
-- dama se pierde; cel mai bun răspuns e 11…gxf6 12.Nxh6 Cxc4 13.O-O d6 14.Da4+ Rf7 15.Dxc4).
-- Regula „aceleaşi mutări, acelaşi text”: Nb6 / e5 în toate variantele Studiului 2,
-- Cg4 / h3 în 8…Cxf2 şi 8…d5 (v4 din Studiul 1 îşi păstrează textul utilizatorului).
-- „Nivel mediu” / „la nivelul nostru” devin intervalul exact: cifrele din variante s-au
-- măsurat pe Chess.com, rapid+blitz, 1000–1600 (migrarea 148); capitolele de practică
-- s-au construit din partidele de 1000–2000 (migrarea 131).
begin;

update opening_lines
   set variante = (
     select jsonb_agg(
       case
         when i - 1 = 9 then
           v || jsonb_build_object(
             'moves_uci', 'e2e4 e7e5 g1f3 b8c6 f1c4 f8c5 c2c3 g8f6 d2d4 e5d4 c3d4 c5b6 e4e5 f6g4 h2h3 g4h6 d4d5 c6a5 c1g5 f7f6 e5f6',
             'move_explanations', jsonb_build_object(
               '11', 'În această variantă, negrul preferă să retragă nebunul pe b6. Vom profita imediat de mutarea pasivă şi vom avansa unul dintre pionii centrali: e5!',
               '13', 'Calul alege să pătrundă în teritoriul nostru (Cg4), în loc să se retragă pe câmpul de start (Cg8). Vom continua să îl sâcâim, forţându-l din nou să se mute, prin h3.',
               '15', 'Ch6 este singura mutare logică, fiindcă adversarul nu vrea să îşi piardă calul pe gratis. Vom avansa şi celălalt pion central, pe d5, punând sub presiune şi celălalt cal, iar acum pionii noştri sunt cu adevărat o problemă pentru negru. Deşi la prima vedere pare o mutare simplu de reperat, doar unul din zece jucători între 1000 şi 1600 ELO ajunge să o joace.',
               '17', 'Avem un avantaj atât de mare în această poziţie, încât Stockfish sugerează pentru negru mutări precum O-O sau Cxe5, un sacrificiu care l-ar ajuta să recapete măcar o parte din iniţiativă. În caz că negrul optează pentru Ca5, avem Ng5, un atac asupra damei. Nu e necesar să apărăm sau să mutăm mereu o piesă atacată, cât timp putem să generăm o ameninţare mai puternică!',
               '19', 'Negrul blochează atacul cu f6, iar noi vom sacrifica din nou nebunul de pe c4 şi vom juca exf6!'),
             'move_marks', '{"16": {"squares": ["c6"]}, "18": {"squares": ["d8"]}, "final": {"squares": ["d8"]}}'::jsonb,
             'final_text', 'Să observăm cum, dacă negrul joacă aici Cxc4, crezând că am uitat complet de nebunul care atârnă, avem lovitura de graţie fxg7, cu care dama de pe d8 nu mai are scăpare şi trebuie să fie cedată. Cel mai bun răspuns al negrului este gxf6. Luăm atunci calul de pe h6 cu nebunul (Nxh6), iar dacă negrul ne ia nebunul de pe c4 (Cxc4), facem rocada şi îl recâştigăm prin şahul Da4+, urmat de Dxc4. Rămânem cu o piesă în plus, iar dezvoltarea devine simplă: calul de pe b1 vine pe c3, de unde susţine pionul de pe d5, iar turele ocupă coloana e, rămasă deschisă, şi coloana d, în spatele pionului nostru. După şahul de pe a4, regele negru pierde dreptul la rocadă, aşa că fiecare piesă pe care o aducem în joc îl pune şi mai tare în pericol.',
             'final_arrows', '[{"from": "a5", "to": "c4", "color": "red"}, {"from": "f6", "to": "g7", "color": "green"}]'::jsonb)
         when i - 1 between 10 and 15 then
           jsonb_set(v, '{move_explanations}',
             ((v->'move_explanations') - '12')
             || jsonb_build_object('11', 'În această variantă, negrul preferă să retragă nebunul pe b6. Vom profita imediat de mutarea pasivă şi vom avansa unul dintre pionii centrali: e5!')
             || case when i - 1 in (14, 15) then jsonb_build_object('13',
                  'Calul alege să pătrundă în teritoriul nostru (Cg4), în loc să se retragă pe câmpul de start (Cg8). Vom continua să îl sâcâim, forţându-l din nou să se mute, prin h3.')
                else '{}'::jsonb end)
         else v
       end order by i)
     from jsonb_array_elements(variante) with ordinality as e(v, i))
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
   and variante->9->>'nume' = 'Dacă adversarul joacă 6…Nb6'
   and variante->10->>'nume' = 'Dacă adversarul joacă 7…Ce4'
   and variante->14->>'nume' = 'Dacă adversarul joacă 8…Cxf2'
   and variante->15->>'nume' = 'Dacă adversarul joacă 8…d5'
   and variante->15->'moves_uci' is not null;

-- „Nivel mediu” → intervalul exact (Chess.com, rapid+blitz, 1000–1600).
update opening_lines set variante = replace(replace(replace(replace(variante::text,
    'dar la nivel mediu o găsesc doar 3% dintre jucători.', 'dar o găsesc doar 3% dintre jucătorii între 1000 şi 1600 ELO.'),
    'O găsesc doar 9% dintre jucătorii de nivel mediu.', 'O găsesc doar 9% dintre jucătorii între 1000 şi 1600 ELO.'),
    'La nivel mediu, doar 7% dintre jucători împing pionul aici.', 'Între 1000 şi 1600 ELO, doar 7% dintre jucători împing pionul aici.'),
    'o joacă doar 8% dintre jucătorii de nivel mediu.', 'o joacă doar 8% dintre jucătorii între 1000 şi 1600 ELO.')::jsonb
 where variante::text like '%nivel mediu%' or variante::text like '%La nivel mediu%';

-- „La nivelul nostru” în capitolele de practică → partidele din care au fost construite (1000–2000).
update opening_lines set intro = replace(intro, 'răspunsuri obişnuite la nivelul nostru.', 'răspunsuri obişnuite pentru jucătorii între 1000 şi 2000 ELO.')
 where intro like '%răspunsuri obişnuite la nivelul nostru.%';

do $$
begin
  if exists (select 1 from opening_lines where variante::text ~* 'nivel(ul)? mediu' or intro ~* 'la nivelul nostru') then
    raise exception 'A rămas o formulare „nivel mediu” / „la nivelul nostru”';
  end if;
  if (select jsonb_array_length(variante) from opening_lines where id = '6934b8f5-a458-41d5-962e-8d6d7325a503') <> 26 then
    raise exception 'Giuoco Piano nu mai are 26 de variante';
  end if;
end $$;

commit;
