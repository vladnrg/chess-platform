-- 197: Giuoco Piano, 11…Ng4 (v22). Utilizatorul a scurtat varianta în editor până la 16…Ce4
-- (fără 17.f3) şi a cerut ca finalul să arate textul de la ultima mutare, cu f3 desenat
-- cu săgeata aurie a mutării de jucat. Textul de la cheia 31 (16…Ce4 / 17.f3) trece, neschimbat,
-- în final; săgeata f2-f3 are culoarea nouă „gold”.
do $$
declare
  g constant uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v jsonb;
begin
  select variante->21 into v from public.opening_lines where id = g;
  if v->>'nume' <> 'Dacă adversarul joacă 11…Ng4' or v->>'moves_uci' not like '% a1e1 c3e4' then
    raise exception '197: varianta 11…Ng4 nu se mai termină cu 16…Ce4: %', v->>'moves_uci';
  end if;
  if coalesce(v->'move_explanations'->>'31', '') not like 'Ce4 blocheaza sahul, dar jucam in sfarsit f3%' or coalesce(v->>'final_text', '') <> '' then
    raise exception '197: textul de la 16…Ce4 sau finalul nu mai sunt cele aşteptate';
  end if;

  update public.opening_lines
     set variante = jsonb_set(variante, '{21}', v
       || jsonb_build_object(
            'final_text', v->'move_explanations'->>'31',
            'final_arrows', '[{"from": "f2", "to": "f3", "color": "gold"}]'::jsonb,
            'move_explanations', (v->'move_explanations') - '31'))
   where id = g;
end $$;
