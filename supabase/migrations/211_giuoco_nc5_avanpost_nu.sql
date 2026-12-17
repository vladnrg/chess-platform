-- 211: Giuoco Piano (vs Nc5), 13…Cxc3, la 15.Ce5: lipsea „nu” („de unde nu ne va mai putea fi înlăturat decât…”).
do $$
declare v_i int;
begin
  select (e.o - 1)::int into v_i from opening_lines l, jsonb_array_elements(l.variante) with ordinality e(v, o)
   where l.id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and e.v->>'nume' = 'Dacă adversarul joacă 13…Cxc3'
     and e.v->'move_explanations'->>'27' like '%de unde ne va mai putea fi inlaturat%';
  if v_i is null then raise exception '211: textul s-a schimbat între timp'; end if;
  update opening_lines set variante = jsonb_set(variante, array[v_i::text, 'move_explanations', '27'],
      to_jsonb(replace(variante->v_i->'move_explanations'->>'27', 'de unde ne va mai putea fi inlaturat', 'de unde nu ne va mai putea fi inlaturat')))
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
end $$;
