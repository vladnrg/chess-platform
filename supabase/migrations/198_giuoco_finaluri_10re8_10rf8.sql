-- 198: Giuoco Piano, finalurile scrise de utilizator în editor la 10…Re8 (v19) şi 10…Rf8 (v20).
-- Notele lui pentru Claude, scrise fără [ ], sunt desenate pe tablă şi scoase din text.
--  * 10…Re8, după 18.Tc1: „(Ilustreaza mutarile c6, d6, Nf5, Te1, Cd6)”. Ale negrului cu roşu
--    (c6, d6, Nf5), ale noastre cu verde (Te1, Cd6). Stockfish, adâncime 20: 18…c6 e singura
--    mutare care ţine egalitatea (0,0; celelalte pierd cel puţin un pion), cum scrie textul.
--  * 10…Rf8, după 14…Rf8: „Ilustreaza te rog mutarile viitoare ale calului nostru si fa-i highlight
--    campului c7.” Drumul calului Ca3, Cb5, Cxc7 cu verde, c7 roz. Ca3 e prima alegere a motorului.
do $$
declare
  g constant uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  n19 constant text := E'\n\n(Ilustreaza mutarile c6, d6, Nf5, Te1, Cd6)';
  n20 constant text := E'\n\nIlustreaza te rog mutarile viitoare ale calului nostru si fa-i highlight campului c7.';
  v19 jsonb;
  v20 jsonb;
begin
  select variante->18, variante->19 into v19, v20 from public.opening_lines where id = g;
  if v19->>'nume' <> 'Dacă adversarul joacă 10…Re8' or v20->>'nume' <> 'Dacă adversarul joacă 10…Rf8' then
    raise exception '198: variantele 19 şi 20 nu mai sunt 10…Re8 şi 10…Rf8';
  end if;
  if right(v19->>'final_text', length(n19)) <> n19 or right(v20->>'final_text', length(n20)) <> n20 then
    raise exception '198: finalurile s-au schimbat între timp';
  end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(variante,
       '{18}', v19 || jsonb_build_object(
         'final_text', left(v19->>'final_text', length(v19->>'final_text') - length(n19)),
         'final_arrows', '[{"from": "c7", "to": "c6", "color": "red"}, {"from": "d7", "to": "d6", "color": "red"},
                           {"from": "c8", "to": "f5", "color": "red"}, {"from": "c1", "to": "e1", "color": "green"},
                           {"from": "b5", "to": "d6", "color": "green"}]'::jsonb)),
       '{19}', v20 || jsonb_build_object(
         'final_text', left(v20->>'final_text', length(v20->>'final_text') - length(n20)),
         'final_arrows', '[{"from": "b1", "to": "a3", "color": "green"}, {"from": "a3", "to": "b5", "color": "green"},
                           {"from": "b5", "to": "c7", "color": "green"}]'::jsonb,
         'move_marks', coalesce(v20->'move_marks', '{}'::jsonb) || '{"final": {"squares": ["c7"]}}'::jsonb))
   where id = g;
end $$;
