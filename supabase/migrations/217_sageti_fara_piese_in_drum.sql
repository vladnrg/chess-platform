-- 217: săgeţile nu trec prin piese (regula din 2026-12-17). Piesa din drum se mută întâi,
-- cu săgeata ei, pe aceeaşi tablă. Lista vine din scripts/verificari/sageti-prin-piese.mjs.
do $$
declare
  rosu_d8c8 jsonb := '[{"from":"d8","to":"c8","color":"red"}]';
begin
  -- Giuoco cu 4…d6 / 8…Cge7, pagina 2: dama neagră pleacă de pe d8 pe c8 (ca pe pagina 1), apoi f8 / e8.
  update opening_lines set variante = jsonb_set(variante, '{8,move_marks,final,pagini,1,arrows}',
         rosu_d8c8 || (variante->8->'move_marks'->'final'->'pagini'->1->'arrows'))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->8->>'nume' = 'Dacă adversarul joacă 8…Cge7'
     and not (variante->8->'move_marks'->'final'->'pagini'->1->'arrows' @> rosu_d8c8);
  if not found then raise exception '217: 8…Cge7'; end if;

  -- Giuoco cu 4…d6 / 9…Nxf3: dama pleacă de pe d1 (Dd2, ca în liniile Stockfish), abia apoi Tag1.
  update opening_lines set variante = jsonb_set(variante, '{11,final_arrows}',
         (variante->11->'final_arrows') || '[{"from":"d1","to":"d2","color":"green"}]'::jsonb)
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->11->>'nume' = 'Dacă adversarul joacă 9…Nxf3'
     and variante->11->'final_arrows' @> '[{"from":"a1","to":"g1"}]' and variante->11->'move_marks'->'final' is null;
  if not found then raise exception '217: 9…Nxf3'; end if;

  -- Giuoco vs Nc5, linia principală, la 10.Db3, pagina 2: „dacă calul de pe d5 se retrage” — întâi
  -- calul pleacă (pe f6), abia apoi nebunul ia pe f7.
  update opening_lines set move_marks = jsonb_set(move_marks, '{18,pagini,1,arrows}',
         '[{"from":"d5","to":"f6","color":"red"}]'::jsonb || (move_marks->'18'->'pagini'->1->'arrows'))
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and move_marks->'18'->'pagini'->1->'arrows' @> '[{"from":"c4","to":"f7"}]';
  if not found then raise exception '217: Giuoco vs Nc5, cheia 18'; end if;

  -- Giuoco vs Nc5 / 7…Ce4, finalul: Dxb2+ trece prin e5, unde stă calul luat de tura noastră.
  -- Pagina 3 arată tot şirul (Txe5, Df6+, Tf5, Dxb2+, De2); dezvoltarea trece pe pagina 4.
  update opening_lines set variante = jsonb_set(jsonb_set(variante,
         '{9,final_text}', to_jsonb(replace(variante->9->>'final_text', ' După schimbul de dame pe e2,', E'\n\n---\n\nDupă schimbul de dame pe e2,'))),
         '{9,move_marks,final,pagini}', (variante->9->'move_marks'->'final'->'pagini') - 2 || '[
           {"arrows":[{"from":"e1","to":"e5","color":"green"},{"from":"d8","to":"f6","color":"red"},{"from":"e5","to":"f5","color":"green"},{"from":"f6","to":"b2","color":"red"},{"from":"g4","to":"e2","color":"green"}]},
           {"arrows":[{"from":"f2","to":"e2","color":"green"},{"from":"b1","to":"c3","color":"green"},{"from":"a1","to":"d1","color":"green"},{"from":"a1","to":"c1","color":"green"}]}]'::jsonb)
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and variante->9->>'nume' = 'Dacă adversarul joacă 7…Ce4'
     and variante->9->>'final_text' like '%(Dxb2+), iar noi propunem schimbul damelor cu De2. După schimbul de dame pe e2,%'
     and jsonb_array_length(variante->9->'move_marks'->'final'->'pagini') = 3;
  if not found then raise exception '217: 7…Ce4'; end if;

  -- London, Linia Clasică / 2…Cc6, la 3.Nf4: textul spune că pionul c NU mai poate juca c5 (calul îi
  -- stă în faţă); săgeata c7-c5 arăta o mutare imposibilă, prin cal, şi se scoate.
  update opening_lines set variante = jsonb_set(variante, '{0,move_marks,4,arrows}',
         '[{"from":"e2","to":"e3","color":"green"}]'::jsonb)
   where id = 'ff6881b7-305f-4fc7-865f-525e321c0ac5' and variante->0->>'nume' = 'Dacă adversarul joacă 2…Cc6'
     and variante->0->'move_marks'->'4'->'arrows' = '[{"to":"c5","from":"c7","color":"red"},{"to":"e3","from":"e2","color":"green"}]'::jsonb;
  if not found then raise exception '217: London 2…Cc6'; end if;
end $$;
