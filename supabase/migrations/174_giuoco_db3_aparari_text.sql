-- Giuoco Piano, Db3 (cheia 18), pagina a doua: textul utilizatorului pentru
-- cele trei apărări (2026-12-15). Introducerea stă în paragraful ei, lista sub ea.
do $$
declare
  v_vechi text := E'Negrul are trei apărări:\n- Cce7, o mutare pasivă prin care nu pierde material;\n- Ca5, care alungă dama. După Da4+ Cc6 Db3 poziția se repetă;\n- Ne6, prin care dă pionul de pe b7 în schimbul dezvoltării.';
  v_nou text := E'Negrul are trei apărări posibile:\n\n- Cce7, o mutare pasivă, dar prin care nu pierde material;\n- Ca5, care alungă dama. După Da4+ Cc6 Db3, poziția se repetă;\n- Ne6, prin care dă pionul de pe b7, dar câștigă tempo în dezvoltare.';
  v_linii int;
begin
  update opening_lines
     set move_explanations = jsonb_set(move_explanations, '{18}',
           to_jsonb(replace(move_explanations->>'18', v_vechi, v_nou)))
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
     and position(v_vechi in move_explanations->>'18') > 0;
  get diagnostics v_linii = row_count;
  if v_linii <> 1 then
    raise exception '174: textul de la Db3 nu e cel din migrarea 173 (% rânduri)', v_linii;
  end if;
  raise notice '174: Db3, apărările cu textul utilizatorului.';
end $$;
