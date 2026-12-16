-- Variantele dublate se scot (regula din 2026-12-17): în fiecare pereche jucăm
-- aceleaşi mutări, iar poziţiile se întâlnesc; rămâne varianta care o cuprinde pe
-- cealaltă, cu o frază despre ordinea scoasă, la mutarea unde se întâlnesc.
-- 12 variante, în 12 capitole. 10…Rf8 din Giuoco Piano rămâne, la cererea lui.
create or replace function pg_temp.scoate_varianta(v jsonb, nume text) returns jsonb language plpgsql as $f$
declare i int;
begin
  select (o - 1)::int into i from jsonb_array_elements(v) with ordinality e(x, o) where x->>'nume' = nume;
  if i is null then raise exception 'Nu găsesc varianta „%”', nume; end if;
  return v - i;
end $f$;
create or replace function pg_temp.adauga(t text, fraza text, fel text) returns text language plpgsql as $f$
declare p int;
begin
  if t is null or t = '' then raise exception 'Text gol unde trebuia fraza: %', fraza; end if;
  if fel = 'fin' then return rtrim(t) || E'\n\n' || fraza; end if;
  p := strpos(t, E'\n\n');
  if p = 0 then return rtrim(t) || ' ' || fraza; end if;
  return rtrim(substr(t, 1, p - 1)) || ' ' || fraza || substr(t, p);
end $f$;
do $$
declare v jsonb; t text; n int;
begin

  -- Giuoco Piano (vs Nc5): scot 11…c6, rămâne linia principală
  select variante into v from opening_lines where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 11…c6$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: Giuoco Piano (vs Nc5)'; end if;
  update opening_lines set variante = v where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
  update middlegame_plans set move_explanations = jsonb_set(move_explanations, '{4}', to_jsonb(pg_temp.adauga(move_explanations->>'4', $t$Dacă negrul face întâi c6 şi abia apoi rocada, ajungem la aceeaşi poziţie şi continuăm la fel, cu Ce4.$t$, 'fin')))
  where opening_line_id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and move_explanations->>'4' not like $t$%Dacă negrul face întâi c6 şi a%$t$;
  if not found then raise exception 'Continuarea, Giuoco Piano (vs Nc5): fraza nu s-a scris'; end if;

  -- Varianta e3: Rubinstein: scot 5.Cf3, rămâne linia principală
  select variante into v from opening_lines where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3';
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 5.Cf3$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: Varianta e3: Rubinstein'; end if;
  update opening_lines set variante = v where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3';
  update opening_lines set move_explanations = jsonb_set(move_explanations, '{10}', to_jsonb(pg_temp.adauga(move_explanations->>'10', $t$Aceeaşi poziţie apare şi dacă albul scoate întâi calul pe f3 şi abia apoi nebunul pe d3.$t$, 'p1')))
  where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3' and move_explanations->>'10' not like $t$%Aceeaşi poziţie apare şi dacă %$t$;
  if not found then raise exception 'Linia principală, Varianta e3: Rubinstein: fraza nu s-a scris'; end if;

  -- Varianta Simetrică (c5 negru): scot 3…g6, rămâne 4…g6
  select variante into v from opening_lines where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6';
  n := jsonb_array_length(v);
  select (o - 1)::int into n from jsonb_array_elements(v) with ordinality e(x, o) where x->>'nume' = $t$Dacă adversarul joacă 4…g6$t$;
  t := v->n->'move_explanations'->>'9';
  if t like $t$%Aceeaşi poziţie apare şi dacă %$t$ then raise exception 'Fraza e deja acolo: Varianta Simetrică (c5 negru)'; end if;
  v := jsonb_set(v, array[n::text, 'move_explanations', '9'], to_jsonb(pg_temp.adauga(t, $t$Aceeaşi poziţie apare şi dacă joacă întâi g6 şi Ng7, iar calul pe f6 abia apoi.$t$, 'p1')));
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 3…g6$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: Varianta Simetrică (c5 negru)'; end if;
  update opening_lines set variante = v where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6';

  -- Engleză vs Indiană a Regelui: scot 3…d6, rămâne 4…d6
  select variante into v from opening_lines where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450';
  n := jsonb_array_length(v);
  select (o - 1)::int into n from jsonb_array_elements(v) with ordinality e(x, o) where x->>'nume' = $t$Dacă adversarul joacă 4…d6$t$;
  t := v->n->'move_explanations'->>'7';
  if t like $t$%Aceeaşi poziţie apare şi dacă %$t$ then raise exception 'Fraza e deja acolo: Engleză vs Indiană a Regelui'; end if;
  v := jsonb_set(v, array[n::text, 'move_explanations', '7'], to_jsonb(pg_temp.adauga(t, $t$Aceeaşi poziţie apare şi dacă joacă întâi d6 şi abia apoi Cf6.$t$, 'p1')));
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 3…d6$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: Engleză vs Indiană a Regelui'; end if;
  update opening_lines set variante = v where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450';

  -- vs Caro-Kann (d5, c6): scot 3…Cf6, rămâne 4…e6
  select variante into v from opening_lines where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0';
  n := jsonb_array_length(v);
  select (o - 1)::int into n from jsonb_array_elements(v) with ordinality e(x, o) where x->>'nume' = $t$Dacă adversarul joacă 4…e6$t$;
  t := v->n->'move_explanations'->>'9';
  if t like $t$%Aceeaşi poziţie apare şi dacă %$t$ then raise exception 'Fraza e deja acolo: vs Caro-Kann (d5, c6)'; end if;
  v := jsonb_set(v, array[n::text, 'move_explanations', '9'], to_jsonb(pg_temp.adauga(t, $t$Aceeaşi poziţie apare şi dacă scoate calul de la început, iar Ng4 şi e6 vin după.$t$, 'p1')));
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 3…Cf6$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: vs Caro-Kann (d5, c6)'; end if;
  update opening_lines set variante = v where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0';

  -- vs Setup Francez (d5, e6): scot 3…Cf6, rămâne 4…Cf6
  select variante into v from opening_lines where id = '255b2643-bbd3-4d0b-a894-7fc7f68ca847';
  n := jsonb_array_length(v);
  select (o - 1)::int into n from jsonb_array_elements(v) with ordinality e(x, o) where x->>'nume' = $t$Dacă adversarul joacă 4…Cf6$t$;
  t := v->n->'move_explanations'->>'7';
  if t like $t$%Aceeaşi poziţie apare şi dacă %$t$ then raise exception 'Fraza e deja acolo: vs Setup Francez (d5, e6)'; end if;
  v := jsonb_set(v, array[n::text, 'move_explanations', '7'], to_jsonb(pg_temp.adauga(t, $t$Aceeaşi poziţie apare şi dacă joacă întâi Cf6 şi abia apoi Cc6.$t$, 'p1')));
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 3…Cf6$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: vs Setup Francez (d5, e6)'; end if;
  update opening_lines set variante = v where id = '255b2643-bbd3-4d0b-a894-7fc7f68ca847';

  -- Viena cu fianchetto: g3: scot 3…Cf6, rămâne 4…Cf6
  select variante into v from opening_lines where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0';
  n := jsonb_array_length(v);
  select (o - 1)::int into n from jsonb_array_elements(v) with ordinality e(x, o) where x->>'nume' = $t$Dacă adversarul joacă 4…Cf6$t$;
  t := v->n->'move_explanations'->>'7';
  if t like $t$%Aceeaşi poziţie apare şi dacă %$t$ then raise exception 'Fraza e deja acolo: Viena cu fianchetto: g3'; end if;
  v := jsonb_set(v, array[n::text, 'move_explanations', '7'], to_jsonb(pg_temp.adauga(t, $t$Aceeaşi poziţie apare şi dacă joacă întâi Cf6 şi abia apoi Nc5.$t$, 'p1')));
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 3…Cf6$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: Viena cu fianchetto: g3'; end if;
  update opening_lines set variante = v where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0';

  -- Varianta Dragon (g6): scot 7.f3, rămâne linia principală
  select variante into v from opening_lines where id = '94b36630-0118-428f-a5fe-eb1db9102b77';
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 7.f3$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: Varianta Dragon (g6)'; end if;
  update opening_lines set variante = v where id = '94b36630-0118-428f-a5fe-eb1db9102b77';
  update opening_lines set move_explanations = jsonb_set(move_explanations, '{16}', to_jsonb(pg_temp.adauga(move_explanations->>'16', $t$Aceeaşi poziţie apare şi dacă albul joacă f3 de la început, iar Dd2 şi rocada mare vin după.$t$, 'p1')))
  where id = '94b36630-0118-428f-a5fe-eb1db9102b77' and move_explanations->>'16' not like $t$%Aceeaşi poziţie apare şi dacă %$t$;
  if not found then raise exception 'Linia principală, Varianta Dragon (g6): fraza nu s-a scris'; end if;

  -- Varianta Clasică (Nf5): scot 7.h5, rămâne linia principală
  select variante into v from opening_lines where id = '70abe751-e636-4b73-8388-c6400978633d';
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 7.h5$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: Varianta Clasică (Nf5)'; end if;
  update opening_lines set variante = v where id = '70abe751-e636-4b73-8388-c6400978633d';
  update opening_lines set move_explanations = jsonb_set(move_explanations, '{16}', to_jsonb(pg_temp.adauga(move_explanations->>'16', $t$Aceeaşi poziţie apare şi dacă adversarul împinge întâi h5 şi abia apoi scoate calul pe f3.$t$, 'p1')))
  where id = '70abe751-e636-4b73-8388-c6400978633d' and move_explanations->>'16' not like $t$%Aceeaşi poziţie apare şi dacă %$t$;
  if not found then raise exception 'Linia principală, Varianta Clasică (Nf5): fraza nu s-a scris'; end if;

  -- Varianta Avans: scot 4.Nd3, rămâne 5.Nd3
  select variante into v from opening_lines where id = '0ad89339-545b-4c60-bf91-b377f2ef47f1';
  n := jsonb_array_length(v);
  select (o - 1)::int into n from jsonb_array_elements(v) with ordinality e(x, o) where x->>'nume' = $t$Dacă adversarul joacă 5.Nd3$t$;
  t := v->n->'move_explanations'->>'10';
  if t like $t$%Aceeaşi poziţie apare şi dacă %$t$ then raise exception 'Fraza e deja acolo: Varianta Avans'; end if;
  v := jsonb_set(v, array[n::text, 'move_explanations', '10'], to_jsonb(pg_temp.adauga(t, $t$Aceeaşi poziţie apare şi dacă joacă întâi Nd3 şi abia apoi Cf3.$t$, 'p1')));
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 4.Nd3$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: Varianta Avans'; end if;
  update opening_lines set variante = v where id = '0ad89339-545b-4c60-bf91-b377f2ef47f1';

  -- Atacul cu Patru Pioni: c4, f4: scot 6.Cc3, rămâne 6.Cf3
  select variante into v from opening_lines where id = '1c4b08da-030d-4239-b4c3-7cc5f1acad00';
  n := jsonb_array_length(v);
  select (o - 1)::int into n from jsonb_array_elements(v) with ordinality e(x, o) where x->>'nume' = $t$Dacă adversarul joacă 6.Cf3$t$;
  t := v->n->'move_explanations'->>'12';
  if t like $t$%Aceeaşi poziţie apare şi dacă %$t$ then raise exception 'Fraza e deja acolo: Atacul cu Patru Pioni: c4, f4'; end if;
  v := jsonb_set(v, array[n::text, 'move_explanations', '12'], to_jsonb(pg_temp.adauga(t, $t$Aceeaşi poziţie apare şi dacă joacă întâi Cc3 şi abia apoi Cf3.$t$, 'p1')));
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 6.Cc3$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: Atacul cu Patru Pioni: c4, f4'; end if;
  update opening_lines set variante = v where id = '1c4b08da-030d-4239-b4c3-7cc5f1acad00';

  -- Varianta Fianchetto (vs g6): scot 3…Cf6, rămâne 4…Cd7
  select variante into v from opening_lines where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a';
  n := jsonb_array_length(v);
  select (o - 1)::int into n from jsonb_array_elements(v) with ordinality e(x, o) where x->>'nume' = $t$Dacă adversarul joacă 4…Cd7$t$;
  t := v->n->'move_explanations'->>'13';
  if t like $t$%Aceeaşi aşezare apare şi când %$t$ then raise exception 'Fraza e deja acolo: Varianta Fianchetto (vs g6)'; end if;
  v := jsonb_set(v, array[n::text, 'move_explanations', '13'], to_jsonb(pg_temp.adauga(t, $t$Aceeaşi aşezare apare şi când adversarul face întâi Cf6 şi rocada, iar d6 şi Cbd7 abia apoi.$t$, 'p1')));
  n := jsonb_array_length(v);
  v := pg_temp.scoate_varianta(v, $t$Dacă adversarul joacă 3…Cf6$t$);
  if jsonb_array_length(v) <> n - 1 then raise exception 'Numărătoare greşită: Varianta Fianchetto (vs g6)'; end if;
  update opening_lines set variante = v where id = '16cfa14a-12e5-43ba-8ae2-d397f849099a';
end $$;
