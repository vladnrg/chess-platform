-- Giuoco Piano (vs Nc5), balonul 12…Rg8 / 13.Cc3 din 7…Cxe4 şi 13…Cxc3.
-- O pagină a editorului deschisă de dinainte de migrările 201–202 (variante scoase)
-- a salvat textul de la 12…a5 / 13.Db3 pe numărul vechi al variantei 12…a5, adică
-- în 13…Cxc3; preluarea automată l-a dus apoi şi în 7…Cxe4 (acelaşi balon). Se pune
-- înapoi textul utilizatorului din 7…Cxe4, cu fraza adăugată în migrarea 201.
-- Editorul refuză de acum salvarea dintr-o pagină cu lista de variante veche.
do $$
declare v jsonb; t constant text := E'Regele adversarului se indeparteaza de pericol (Rg8).\nDezvoltam calul si incercam sa obtinem controlul asupra centrului.\n\nDacă negrul joacă întâi c6 şi abia apoi Rg8, răspundem la fel: Cc3, apoi Tfe1.';
  gresit constant text := E'Adversarul atacă dama cu pionul.\n\nDama se retrage pe b3 şi monitorizeaza pionul de pe d5.';
begin
  select variante into v from opening_lines where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
  if v->15->>'nume' <> 'Dacă adversarul joacă 7…Cxe4' or v->23->>'nume' <> 'Dacă adversarul joacă 13…Cxc3'
     or v->15->'move_explanations'->>'23' <> gresit or v->23->'move_explanations'->>'23' <> gresit then
    raise exception 'Baloanele s-au schimbat între timp';
  end if;
  v := jsonb_set(v, '{15,move_explanations,23}', to_jsonb(t));
  v := jsonb_set(v, '{23,move_explanations,23}', to_jsonb(t));
  update opening_lines set variante = v where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
end $$;
