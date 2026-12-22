-- Partida Italiană (2026-12-22):
-- 1. Introducerile capitolelor 5–7 primesc formularea utilizatorului (doar
--    diacritice adăugate: „mutării”, „să”, „câmpul”, „oferă”, „aşa că”, „capcană”,
--    „încerca”, „atârnă”, „împreună”, „încercării”).
-- 2. Primele trei mutări (1.e4, 1…e5 2.Cf3, 2…Cc6 3.Nc4) sunt aceeaşi poziţie în
--    toate capitolele. Utilizatorul le-a scris textul în Giuoco Piano şi Giuoco
--    Piano cu 4…d6; Giuoco Pianissimo, Gambitul Evans şi capitolele 5–7 aveau
--    încă textele vechi, scrise de mine. Primesc textul lui (regula „aceeaşi
--    poziţie, acelaşi text”). Variantele lor nu au texte proprii pe aceste chei.
do $m$
declare
  curs uuid := (select id from public.courses where slug = 'italian-game');
  sursa jsonb;
  n int;
begin
  update public.opening_lines set intro_extra = 'Ideea mutării h6 este să nu ne lase să ocupăm câmpul g5. Ne oferă în schimb un tempo important, aşa că, de această dată, vom lovi imediat centrul cu d4.'
   where course_id = curs and variation_code = 'P1' and intro_extra like 'Vom vedea cum pedepsim%';
  get diagnostics n = row_count; if n <> 1 then raise exception 'P1: %', n; end if;

  update public.opening_lines set intro_extra = 'Mutarea d6 este una solidă, dar pasivă, deoarece îi închide negrului nebunul de pe f8. Vom pregăti expansiunea în centru cu c3, pentru a juca mai apoi d4.'
   where course_id = curs and variation_code = 'P2' and intro_extra like 'Vom vedea cum profităm%';
  get diagnostics n = row_count; if n <> 1 then raise exception 'P2: %', n; end if;

  update public.opening_lines set intro_extra = 'Aceasta este o capcană pe care negrul o poate încerca. Pionul de pe e5 pare că atârnă, dar dacă îl luăm cu calul, adversarul răspunde cu 4…Dg5 şi atacă deodată calul şi pionul de pe g2. Vom parcurge împreună cea mai bună modalitate de combatere a încercării negrului.'
   where course_id = curs and variation_code = 'P3' and intro_extra like 'Pionul de pe e5 pare liber%';
  get diagnostics n = row_count; if n <> 1 then raise exception 'P3: %', n; end if;

  select jsonb_build_object('0', move_explanations->'0', '1', move_explanations->'1', '3', move_explanations->'3')
    into sursa from public.opening_lines where course_id = curs and variation_code = 'A';
  if sursa->>'0' <> 'Deschidem cu e4 și preluăm controlul centrului.' then raise exception 'textul sursă s-a schimbat'; end if;

  update public.opening_lines set move_explanations = move_explanations || sursa
   where course_id = curs and variation_code in ('D', 'E', 'P1', 'P2', 'P3')
     and moves_uci::text like 'e2e4 e7e5 g1f3 b8c6 f1c4 %'
     and move_explanations->>'1' = 'Adversarul răspunde simetric.' || chr(10) || chr(10) || 'Atacăm pionul de pe e5 şi ne dezvoltăm.';
  get diagnostics n = row_count; if n <> 5 then raise exception 'primele mutări: % capitole', n; end if;
end
$m$;
