-- Giuoco Piano (vs Nc5): varianta „Dacă adversarul joacă 12…c6” se scoate.
-- E varianta 7…Cxe4 cu mutările negrului în altă ordine (c6 înainte de Rg8):
-- poziţiile se întâlnesc după 13…Rg8, iar noi jucăm aceleaşi mutări (Cc3, Tfe1).
-- Singurul lucru în plus era 14…a5 15.Db3. Între 1000 şi 1600 ELO, 12…c6 e
-- jucată de cam 1 din 10 jucători; restul joacă 12…Rg8, adică varianta 7…Cxe4.
-- Ordinea cealaltă se pomeneşte în 7…Cxe4, la 12…Rg8 (cerut pe 2026-12-17).
do $$
declare
  v jsonb;
  t text;
  n int;
begin
  select variante into v from opening_lines where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
  if v->23->>'nume' <> 'Dacă adversarul joacă 12…c6' then
    raise exception 'Varianta 24 nu mai e 12…c6: %', v->23->>'nume';
  end if;
  if v->16->>'nume' <> 'Dacă adversarul joacă 7…Cxe4' then
    raise exception 'Varianta 17 nu mai e 7…Cxe4: %', v->16->>'nume';
  end if;
  t := v->16->'move_explanations'->>'23';
  if t not like 'Regele adversarului se indeparteaza de pericol (Rg8).%' or t like '%Tfe1%'
     or coalesce(v->16->'move_explanations'->>'24', '') <> '' then
    raise exception 'Textul de la 12…Rg8 din 7…Cxe4 s-a schimbat: %', t;
  end if;

  v := jsonb_set(v, '{16,move_explanations,23}',
    to_jsonb(rtrim(t) || E'\n\nDacă negrul joacă întâi c6 şi abia apoi Rg8, răspundem la fel: Cc3, apoi Tfe1.'));
  n := jsonb_array_length(v);
  v := v - 23;
  update opening_lines set variante = v where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';

  if jsonb_array_length(v) <> n - 1 then
    raise exception 'Aşteptam % variante, sunt %', n - 1, jsonb_array_length(v);
  end if;
end $$;
