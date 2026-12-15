-- După migrarea 183, „Presiune pe b2 și d4” a devenit „pune presiune pe b2 și d4”, iar regula
-- culorilor cere ca un câmp pus sub presiune, cu piesă pe el, să fie roz pe tablă.
-- Sistemul Londra (Linia Clasică) şi Caro-Kann (Varianta Avans): b2 şi d4 roz în balonul cu Db6.
-- Plus ultima propoziţie fără verb dintr-o capcană: „Acelaşi rezultat.”
begin;

update opening_lines
   set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"16": {"squares": ["b2", "d4"]}}'::jsonb
 where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and not (coalesce(move_marks, '{}'::jsonb) ? '16');

update opening_lines
   set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"13": {"squares": ["b2", "d4"]}}'::jsonb
 where id = '0ad89339-545b-4c60-bf91-b377f2ef47f1' and not (coalesce(move_marks, '{}'::jsonb) ? '13');

update opening_traps
   set move_explanations = jsonb_set(move_explanations, '{12}',
         to_jsonb(replace(move_explanations->>'12', 'Acelaşi rezultat.', 'Rezultatul ar fi fost acelaşi.')))
 where id = '9b1ed28c-0c75-4c77-b641-8665a3186c71';

commit;
