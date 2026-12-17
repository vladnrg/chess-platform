-- Termenul din reguli-text: „apasă pe X” se scrie „pune presiune pe X” (finalul 6…Ng4, migrarea 206).
update opening_lines
set variante = (
  select jsonb_agg(case when v->>'nume' = 'Dacă adversarul joacă 6…Ng4'
    then jsonb_set(v, '{final_text}', to_jsonb(replace(v->>'final_text', 'şi apasă pe calul de pe f6', 'şi pune presiune pe calul de pe f6')))
    else v end order by o)
  from jsonb_array_elements(variante) with ordinality x(v, o))
where variation_name = 'Giuoco Piano cu 4…d6'
  and variante::text like '%şi apasă pe calul de pe f6%';
