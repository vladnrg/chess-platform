-- Giuoco Piano, Studiul 2 („Negrul joacă 6…Nb6”): regula „aceleaşi mutări, acelaşi text”.
-- Cg4 / h3 (variantele 6…Nb6, 8…Cxf2, 8…d5) preia fraza utilizatorului din varianta 9…Te8;
--   restul de acolo („Ultimele câteva mutări ne-au îmbunătăţit…”) e despre altă poziţie şi rămâne acolo.
-- Ca5 / Nd3 (varianta 7…Cg8) preia textul utilizatorului din varianta 9…Ch5, cu h7 roz ca acolo
--   (nebunul de pe d3 vede h7: e4, f5, g6 sunt libere, verificat pe tablă).
-- Balonul = mutarea adversarului (cheia k) + a noastră (k+1): se scrie k, se şterge k+1.
begin;

update opening_lines
   set variante = (
     select jsonb_agg(
       case
         when i - 1 in (9, 14, 15) then
           jsonb_set(v, '{move_explanations}',
             ((v->'move_explanations') - '14') || jsonb_build_object('13',
               'Calul nu va sta mult pe g4, fiindcă imediat îl alungăm cu h3.'))
         when i - 1 = 11 then
           jsonb_set(
             jsonb_set(v, '{move_explanations}',
               ((v->'move_explanations') - '16') || jsonb_build_object('15',
                 'Negrul mută calul pe marginea tablei şi contraatacă nebunul de pe c4. Nu ne deranjează să îl retragem, fiindcă mutarea aceasta face oricum parte din plan. Punem astfel presiune pe pionul de pe h7.')),
             '{move_marks}', coalesce(v->'move_marks', '{}'::jsonb) || '{"16": {"squares": ["h7"]}}'::jsonb)
         else v
       end order by i)
     from jsonb_array_elements(variante) with ordinality as e(v, i))
 where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
   and variante->9->>'nume' = 'Dacă adversarul joacă 6…Nb6'
   and variante->11->>'nume' = 'Dacă adversarul joacă 7…Cg8'
   and variante->14->>'nume' = 'Dacă adversarul joacă 8…Cxf2'
   and variante->15->>'nume' = 'Dacă adversarul joacă 8…d5';

commit;
