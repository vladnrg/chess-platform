-- 218: săgeţile nici nu se opresc pe o piesă de aceeaşi culoare (completat pe 2026-12-17), decât
-- dacă piesa pleacă sau e luată, cu săgeata ei. Lista vine din scripts/verificari/sageti-prin-piese.mjs.
do $$
begin
  -- Giuoco cu 4…d6 / 6…Ng4, finalul: Tfd1 cât stă dama pe d1. Dama pleacă întâi pe c2, mutarea
  -- damei din liniile Stockfish (…Ne2, Cd2, …Dc2, apoi Tad1).
  update opening_lines set variante = jsonb_set(jsonb_set(variante,
         '{15,final_arrows}', (variante->15->'final_arrows') || '[{"from":"d1","to":"c2","color":"green"}]'::jsonb),
         '{15,move_marks,final,pagini,0,arrows}', (variante->15->'move_marks'->'final'->'pagini'->0->'arrows') || '[{"from":"d1","to":"c2","color":"green"}]'::jsonb)
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->15->>'nume' = 'Dacă adversarul joacă 6…Ng4'
     and variante->15->'move_marks'->'final'->'pagini'->0->'arrows' @> '[{"from":"f1","to":"d1"}]'
     and not (variante->15->'final_arrows' @> '[{"from":"d1","to":"c2"}]');
  if not found then raise exception '218: 6…Ng4'; end if;

  -- Giuoco vs Nc5 / 12…a5, pagina 2: f3 cât stă calul pe f3. Calul pleacă întâi pe e5 (Ce5+), ca pe pagina 1.
  update opening_lines set variante = jsonb_set(variante, '{22,move_marks,final,pagini,1,arrows}',
         '[{"from":"f3","to":"e5","color":"green"}]'::jsonb || (variante->22->'move_marks'->'final'->'pagini'->1->'arrows'))
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->22->>'nume' = 'Dacă adversarul joacă 12…a5'
     and not (variante->22->'move_marks'->'final'->'pagini'->1->'arrows' @> '[{"from":"f3","to":"e5"}]');
  if not found then raise exception '218: 12…a5'; end if;

  -- Trei săgeţi arătau mutarea care s-ar fi putut juca în locul celei de pe tablă, deci se opreau
  -- pe piesa care tocmai s-a mutat acolo; textul spune alternativa, săgeata se scoate.
  -- Giuoco vs Nc5 / rocada la mutarea 8, la 10.O-O: Te8 (calul stă deja pe e8).
  update opening_lines set variante = jsonb_set(variante, '{2,move_marks,18}', (variante->2->'move_marks'->'18') - 'arrows')
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->2->>'nume' = 'Dacă adversarul face rocada la mutarea 8'
     and variante->2->'move_marks'->'18'->'arrows' = '[{"to":"e8","from":"f8","color":"red"}]'::jsonb;
  if not found then raise exception '218: rocada la mutarea 8'; end if;
  update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', (variante->2->'move_marks') - '18')
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->2->'move_marks'->'18' = '{}'::jsonb;

  -- Nimzo, Dc2 Clasică / 6.bxc3: Dxc3 (pionul a luat deja pe c3).
  update opening_lines set variante = jsonb_set(variante, '{2,move_marks}', (variante->2->'move_marks') - '11')
   where id = '9b342dbf-a480-4b73-9c4a-3e8651f94971' and variante->2->>'nume' = 'Dacă adversarul joacă 6.bxc3'
     and variante->2->'move_marks'->'11' = '{"arrows":[{"to":"c3","from":"c2","color":"red"}]}'::jsonb;
  if not found then raise exception '218: Nimzo 6.bxc3'; end if;

  -- Caro-Kann, capcana „Matul de pe d6”, la Cd6#: Cdf6 (calul de pe g8 stă deja pe f6).
  update opening_traps set move_marks = move_marks - '10'
   where id = '55b3bf58-a89e-4f35-a4c9-0d9be428110b'
     and move_marks->'10' = '{"arrows":[{"to":"f6","from":"d7","color":"red"}]}'::jsonb;
  if not found then raise exception '218: capcana Caro-Kann'; end if;
end $$;
