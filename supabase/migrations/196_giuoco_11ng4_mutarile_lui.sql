-- 196: Giuoco Piano, varianta 11…Ng4 (v22). În editor, linia s-a schimbat din greşeală de la
-- 15. încolo (15.f3 Cd6 16.Cc3 … 22.Dc4+ Rh8, continuarea motorului). Textele utilizatorului
-- de la cheile 27, 29 şi 31 descriu linia scrisă de el: 15.Cc3 Cxc3 16.Tae1+ Ce4 17.f3, cu
-- f3 la capăt („jucăm în sfârşit f3, recuperând calul”). Linia lui revine, cu textele lui
-- neatinse; fiecare mutare e prima sau a doua alegere a lui Stockfish (adâncime 16), +4,5 la final.
-- Notele lui pentru Claude, scrise fără [ ], sunt preluate pe tablă şi scoase din text:
--  * cheia 25 „(Ilustreaza Dxg4, f3 cu sageti).”  -> la 14.O-O: săgeţi Dxg4 (roşie) şi f3 (verde);
--  * cheia 27 „Ilustreaza secventa de mutari de mai sus prin sageti, fa highlight pe f2.”
--    -> la 15.Cc3: Dxg4, f3, Txf3 (săgeţi) şi f2 roz. A doua Txf3 (tura noastră f1-f3) nu se
--    desenează: s-ar suprapune peste săgeata f2-f3.
do $$
declare
  g constant uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v jsonb;
  t25 text;
  t27 text;
begin
  select variante->21 into v from public.opening_lines where id = g;
  if v->>'nume' <> 'Dacă adversarul joacă 11…Ng4' then raise exception '196: varianta 22 nu e 11…Ng4'; end if;
  if v->>'moves_uci' not like '% d8g5 e1g1 h8f8 f2f3 e4d6 b1c3 %' then
    raise exception '196: mutările variantei s-au schimbat între timp: %', v->>'moves_uci';
  end if;
  t25 := v->'move_explanations'->>'25';
  t27 := v->'move_explanations'->>'27';
  if t25 not like E'%rocada. \n\n(Ilustreaza Dxg4, f3 cu sageti).' or t27 not like E'%\n\nIlustreaza secventa de mutari de mai sus prin sageti, fa highlight pe f2.' then
    raise exception '196: notele din texte nu mai sunt cele aşteptate';
  end if;

  update public.opening_lines
     set variante = jsonb_set(variante, '{21}', (v
       || jsonb_build_object(
            'moves_uci', 'e2e4 e7e5 g1f3 b8c6 f1c4 f8c5 c2c3 g8f6 d2d4 e5d4 c3d4 c5b4 c1d2 f6e4 d2b4 c6b4 c4f7 e8f7 d1b3 d7d5 b3b4 c8g4 f3e5 f7e6 e5g4 d8g5 e1g1 h8f8 b1c3 e4c3 a1e1 c3e4 f2f3',
            'move_explanations', (v->'move_explanations') || jsonb_build_object(
              '25', replace(t25, E' \n\n(Ilustreaza Dxg4, f3 cu sageti).', ''),
              '27', replace(t27, E'\n\nIlustreaza secventa de mutari de mai sus prin sageti, fa highlight pe f2.', '')),
            'move_marks', coalesce(v->'move_marks', '{}'::jsonb) || '{
              "26": {"arrows": [{"from": "g5", "to": "g4", "color": "red"}, {"from": "f2", "to": "f3", "color": "green"}]},
              "28": {"squares": ["f2"], "arrows": [{"from": "g5", "to": "g4", "color": "red"}, {"from": "f2", "to": "f3", "color": "green"}, {"from": "f8", "to": "f3", "color": "red"}]}
            }'::jsonb)
     ) - 'final_text' - 'final_arrows')
   where id = g;
end $$;
