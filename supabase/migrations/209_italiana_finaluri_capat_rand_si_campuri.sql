-- 209: Partida Italiană, după lotul 2 de finaluri (208).
-- 1) Textele din 208 au ajuns cu sfârşit de rând Windows (\r\n); le aducem la \n, ca peste tot.
-- 2) Câmpurile ţintite sau puse sub presiune numite în finalurile noi se văd pe tablă
--    (roz pe piesă, albastru pe câmp gol), cum cere scripts/verificari/campuri-tintite.mjs.

do $$
declare
  ids uuid[] := array['1c464ece-e18b-4514-891b-ba9911e98bcb', '213294aa-6847-4dd1-bc98-b588fd545427',
    '2199a3a4-1680-4820-99c7-404b6f6dbaf4', '2ca90312-d2db-404a-9601-5bc40173ea57',
    'bbaff40f-dcaa-4539-9b52-47c75254464f', 'ca609b84-f8db-43b8-91b5-6f843563c683',
    'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed']::uuid[];
  n int;
begin
  update opening_lines set final_text = replace(final_text, E'\r\n', E'\n')
   where id = any(ids) and final_text like E'%\r%';
  update middlegame_plans set final_text = replace(final_text, E'\r\n', E'\n')
   where opening_line_id = any(ids) and final_text like E'%\r%';
  update opening_lines l set variante = (
      select jsonb_agg(case when x.v->>'final_text' like E'%\r%'
                            then jsonb_set(x.v, '{final_text}', to_jsonb(replace(x.v->>'final_text', E'\r\n', E'\n')))
                            else x.v end order by x.o)
        from jsonb_array_elements(l.variante) with ordinality x(v, o))
   where id = any(ids) and variante::text like '%\\r%';

  select count(*) into n from opening_lines l
   where id = any(ids) and (coalesce(final_text, '') like E'%\r%' or variante::text like '%\\r%');
  if n > 0 then raise exception '209: au rămas % linii cu \r', n; end if;
end $$;

-- Giuoco Piano cu 4…d6 / Dacă adversarul joacă 6…Ng4: „pune presiune pe calul de pe f6” (câmp încă gol)
update opening_lines set variante = jsonb_set(variante, '{15,move_marks}', coalesce(variante->15->'move_marks', '{}'::jsonb) || '{"final":{"control":["f6"]}}'::jsonb)
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->15->>'nume' = 'Dacă adversarul joacă 6…Ng4';

-- Blackburne Shilling, linia principală: dama şi nebunul ţintesc f7
update opening_lines set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"final":{"squares":["f7"]}}'::jsonb
  where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f';

-- Blackburne Shilling / 5…Cf6 şi 6…c5: nebunul de pe c4 ţinteşte f7
update opening_lines set variante = jsonb_set(jsonb_set(variante,
    '{1,move_marks}', coalesce(variante->1->'move_marks', '{}'::jsonb) || '{"final":{"squares":["f7"]}}'::jsonb),
    '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"final":{"squares":["f7"]}}'::jsonb)
  where id = 'bbaff40f-dcaa-4539-9b52-47c75254464f'
    and variante->1->>'nume' = 'Dacă adversarul joacă 5…Cf6' and variante->2->>'nume' = 'Dacă adversarul joacă 6…c5';

-- Giuoco Pianissimo (continuare): calul de pe c4 ţinteşte a5 şi d6
update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"final":{"squares":["a5","d6"]}}'::jsonb
  where id::text like '1642d023-%' and opening_line_id = '1c464ece-e18b-4514-891b-ba9911e98bcb';

-- Apărarea Ungară (continuare): calul de pe c4 ţinteşte a5 şi e5
update middlegame_plans set move_marks = coalesce(move_marks, '{}'::jsonb) || '{"final":{"squares":["a5","e5"]}}'::jsonb
  where id::text like '9d8d4c1c-%' and opening_line_id = 'e016a9f3-c2d0-46ca-9f7c-25fe06c94eed';

-- Gambitul Evans / 6…exd4: dama de pe c3 ţinteşte g7
update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', coalesce(variante->2->'move_marks', '{}'::jsonb) || '{"final":{"squares":["g7"]}}'::jsonb)
  where id = '2199a3a4-1680-4820-99c7-404b6f6dbaf4' and variante->2->>'nume' = 'Dacă adversarul joacă 6…exd4';

-- Când adversarul joacă 3…d6 / 4…Cf6: dama ţinteşte calul de pe d5
update opening_lines set variante = jsonb_set(variante, '{0,move_marks}', coalesce(variante->0->'move_marks', '{}'::jsonb) || '{"final":{"squares":["d5"]}}'::jsonb)
  where id = '213294aa-6847-4dd1-bc98-b588fd545427' and variante->0->>'nume' = 'Dacă adversarul joacă 4…Cf6';
