-- 213: Giuoco Piano cu 4…d6, linia principală, la 7.Cc3 (nota utilizatorului de la 6…Nb4+):
-- drumul ipotetic al calului de pe g8, pe f6 şi apoi pe e4, în roşu. Nota rămâne în text
-- până termină capitolul (cursul n-o arată); doar săgeţile se pun acum.
update opening_lines
   set move_marks = coalesce(move_marks, '{}'::jsonb) || jsonb_build_object('12',
         coalesce(move_marks->'12', '{}'::jsonb) || '{"arrows":[{"from":"g8","to":"f6","color":"red"},{"from":"f6","to":"e4","color":"red"}]}'::jsonb)
 where id = '36abf5fd-28be-447d-a930-a18376a3111e'
   and split_part(moves_uci, ' ', 13) = 'b1c3';
