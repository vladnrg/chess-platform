-- 216: ultimele două mutări numite fără săgeată, găsite de sageti-de-final.mjs după 214.
-- Giuoco cu 4…d6 / 8…Cge7: „trebuie să apere cu Df8” e pe prima pagină a finalului, deci
-- săgeata c8-f8 apare şi acolo. Când adversarul joacă 3…d6 / 5…Ch6: Dxa8+, mutarea cu care
-- luăm tura dacă dama lui acoperă pe d7.
do $$
begin
  update opening_lines set
      variante = jsonb_set(jsonb_set(variante, '{8,final_arrows}', (variante->8->'final_arrows') || '[{"from":"c8","to":"f8","color":"red"}]'::jsonb),
                 '{8,move_marks,final,pagini,0,arrows}', (variante->8->'move_marks'->'final'->'pagini'->0->'arrows') || '[{"from":"c8","to":"f8","color":"red"}]'::jsonb)
   where id = '36abf5fd-28be-447d-a930-a18376a3111e' and variante->8->>'nume' = 'Dacă adversarul joacă 8…Cge7'
     and jsonb_array_length(variante->8->'move_marks'->'final'->'pagini'->0->'arrows') = 3;
  if not found then raise exception '216: 8…Cge7 s-a schimbat'; end if;

  update opening_lines set variante = jsonb_set(variante, '{1,final_arrows}', (variante->1->'final_arrows') || '[{"from":"c6","to":"a8","color":"green"}]'::jsonb)
   where id = '213294aa-6847-4dd1-bc98-b588fd545427' and variante->1->>'nume' = 'Dacă adversarul joacă 5…Ch6'
     and jsonb_array_length(variante->1->'final_arrows') = 4;
  if not found then raise exception '216: 5…Ch6 s-a schimbat'; end if;
end $$;
