-- Giuoco Piano, explicaţia de la Db3 (cheia 18), pagina a doua: cele trei
-- apărări ale negrului, fiecare pe rândul ei, cu liniuţă (cerut pe 2026-12-15).
-- Rândurile care încep cu „- ” se afişează ca listă în balon.
do $$
declare
  v_vechi text := E'Negrul are trei apărări: Cce7, o mutare pasivă prin care nu pierde material; Ca5, care alungă dama. După Da4+ Cc6 Db3 poziția se repetă; și Ne6, prin care dă pionul de pe b7 în schimbul dezvoltării.';
  v_nou text := E'Negrul are trei apărări:\n- Cce7, o mutare pasivă prin care nu pierde material;\n- Ca5, care alungă dama. După Da4+ Cc6 Db3 poziția se repetă;\n- Ne6, prin care dă pionul de pe b7 în schimbul dezvoltării.';
  v_linii int;
  v_variante int := 0;
  r record;
  v_i int;
  v_var jsonb;
begin
  -- Linia principală.
  update opening_lines
     set move_explanations = jsonb_set(move_explanations, '{18}',
           to_jsonb(replace(move_explanations->>'18', v_vechi, v_nou)))
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503'
     and position(v_vechi in move_explanations->>'18') > 0;
  get diagnostics v_linii = row_count;
  if v_linii <> 1 then
    raise exception '173: textul vechi de la Db3 nu e în linia principală (% rânduri)', v_linii;
  end if;

  -- Variantele care au o copie proprie a textului (dacă există vreuna).
  for r in select id, variante from opening_lines where variante is not null loop
    v_var := r.variante;
    for v_i in 0 .. jsonb_array_length(v_var) - 1 loop
      if position(v_vechi in coalesce(v_var->v_i->'move_explanations'->>'18', '')) > 0 then
        v_var := jsonb_set(v_var, array[v_i::text, 'move_explanations', '18'],
                   to_jsonb(replace(v_var->v_i->'move_explanations'->>'18', v_vechi, v_nou)));
        v_variante := v_variante + 1;
      end if;
    end loop;
    if v_var is distinct from r.variante then
      update opening_lines set variante = v_var where id = r.id;
    end if;
  end loop;

  raise notice '173: Db3 cu listă (linia principală + % copii în variante).', v_variante;
end $$;
