-- Introducerea capitolelor 5–7 din Partida Italiană (cerut pe 2026-12-22):
-- „Când adversarul joacă 3…h6”, „Când adversarul joacă 3…d6” şi
-- „Capcana 3…Cd4 (Blackburne Shilling)” primesc explicaţia scurtă de după
-- fraza cu procentul, ca primele patru capitole (intro_extra).
--
-- Textul vechi din `intro` se scoate: repeta fraza generată („Când adversarul
-- joacă 3…h6.”, nivelul de rating) şi „Deschidem cu e4”, care e deja la prima
-- mutare. Era scris de mine, nu de utilizator. Textele vechi, pentru arhivă:
--   P1: După cele două răspunsuri de carte, 3…Nc5 şi 3…Cf6, e mutarea pe care o
--       vom întâlni cel mai des aici. 3…h6 nu e o greşeală gravă, dar e o mutare
--       pierdută, iar noi o pedepsim deschizând centrul imediat. […]
--   P2: O mutare solidă, dar pasivă, pe care o vom întâlni des. […] Iar cel mai
--       des face, chiar la mutarea următoare, o greşeală care costă un pion.
--   P3: O mutare pe care o vom întâlni din când în când, jucată cu un scop:
--       adversarul speră să-i luăm pionul de pe e5. Aici învăţăm să nu muşcăm
--       momeala şi cum să-l pedepsim pentru timpul pierdut. […]
--
-- Verificat cu Stockfish (adâncime 18): după 3…Cd4 albul are +1,28 cu 4.Cxd4;
-- după 4.Cxe5? Dg5 negrul stă mai bine (−0,66 pentru alb). După 3…h6, 4.d4 e
-- mutarea cea mai bună (+0,78).
do $m$
declare
  curs uuid := (select id from public.courses where slug = 'italian-game');
  n int;
begin
  update public.opening_lines set
    intro = null,
    intro_extra = 'Vom vedea cum pedepsim o mutare care nu dezvoltă nicio piesă: adversarul vrea doar să ne ia câmpul g5. Avem un timp în plus, aşa că deschidem centrul imediat cu d4, fără să-l mai pregătim cu c3.'
   where course_id = curs and variation_code = 'P1' and intro like 'Când adversarul joacă 3…h6.%' and intro_extra is null;
  get diagnostics n = row_count;
  if n <> 1 then raise exception 'P1: % rânduri', n; end if;

  update public.opening_lines set
    intro = null,
    intro_extra = 'Vom vedea cum profităm de o mutare solidă, dar pasivă, care îi închide adversarului nebunul de pe f8. Pregătim d4 cu c3, iar dacă adversarul îşi scoate nebunul pe g4, dama noastră iese pe b3 şi atacă deodată pionii de pe b7 şi f7.'
   where course_id = curs and variation_code = 'P2' and intro like 'Când adversarul joacă 3…d6.%' and intro_extra is null;
  get diagnostics n = row_count;
  if n <> 1 then raise exception 'P2: % rânduri', n; end if;

  update public.opening_lines set
    intro = null,
    intro_extra = 'Pionul de pe e5 pare liber, dar dacă îl luăm cu calul, adversarul răspunde cu 4…Dg5 şi atacă deodată calul şi pionul de pe g2. Vom învăţa să nu muşcăm momeala: schimbăm calul de pe d4 şi îl pedepsim pe adversar pentru timpul pierdut.'
   where course_id = curs and variation_code = 'P3' and intro like 'Să vedem capcana 3…Cd4.%' and intro_extra is null;
  get diagnostics n = row_count;
  if n <> 1 then raise exception 'P3: % rânduri', n; end if;
end
$m$;
