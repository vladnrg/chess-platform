-- 215: Giuoco Piano cu 4…d6: notele utilizatorului pentru tablă, preluate deja (213, 214), se scot din text.
do $$
begin
  update opening_lines set final_text = replace(final_text, $j$ 

(Te rog sa ilustrezi si mutarile negrului prezentate in textul de mai sus. Nu mai ilustra Cd5 fiindca este o mutare logica oricum.)$j$, '') where id = '36abf5fd-28be-447d-a930-a18376a3111e' and final_text like '%' || $j$ 

(Te rog sa ilustrezi si mutarile negrului prezentate in textul de mai sus. Nu mai ilustra Cd5 fiindca este o mutare logica oricum.)$j$;
  if not found then raise exception '215: nota din finalul principal lipseşte'; end if;
  update opening_lines set move_explanations = jsonb_set(move_explanations, '{11}', to_jsonb(replace(move_explanations->>'11', $j$

Ilustreaza mutarile ipotetice calului de pe g8 cu sageti: pe f6, iar mai apoi pe e4.$j$, '')))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and move_explanations->>'11' like '%' || $j$

Ilustreaza mutarile ipotetice calului de pe g8 cu sageti: pe f6, iar mai apoi pe e4.$j$;
  if not found then raise exception '215: nota de la 6…Nb4+ lipseşte'; end if;
  update opening_lines set variante = jsonb_set(variante, '{0,final_text}', to_jsonb(replace(variante->0->>'final_text', $j$

(Ilustreaza Txb7 ca mutare ipotetica dupa Nxc3 - pe asta nu ai reprezentat-o)$j$, '')))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->0->>'nume' = 'Dacă adversarul joacă 7…Cf6' and variante->0->>'final_text' like '%' || $j$

(Ilustreaza Txb7 ca mutare ipotetica dupa Nxc3 - pe asta nu ai reprezentat-o)$j$;
  if not found then raise exception '215: nota din 7…Cf6 lipseşte'; end if;
  update opening_lines set variante = jsonb_set(variante, '{1,final_text}', to_jsonb(replace(variante->1->>'final_text', $j$

(Ilustreaza dxe5 pentru negru si Ng5 pentru nebunul nostru).$j$, '')))
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->1->>'nume' = 'Dacă adversarul joacă 7…Nxc3+' and variante->1->>'final_text' like '%' || $j$

(Ilustreaza dxe5 pentru negru si Ng5 pentru nebunul nostru).$j$;
  if not found then raise exception '215: nota din 7…Nxc3+ lipseşte'; end if;
end $$;
