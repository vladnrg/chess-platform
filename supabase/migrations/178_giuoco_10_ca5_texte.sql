-- ============================================================
-- Giuoco Piano, varianta „10…Ca5” (2026-12-15): textele utilizatorului, câte
-- un balon pe 19, 21, 23, 25 (cheile 20, 22, 24, 26 scoase), şi finalul lui.
-- Motorul (adâncime 22):
--   după Da4+ doar Cc6 (0,00) şi c6 (−0,62) ţin; restul pierd material;
--   după Tfe1: Te8? Txe8 e mat; f6 (−0,64) şi b6 (−0,74) sunt primele;
--   după b6, Te5 e prima mutare (+0,66), apoi Dd7 şi Tae1.
-- Marcaje: la Da4+ c4 şi b3 roz (atacate de cal), c6 / Cc6 roşii; finalul
-- are două pagini, fiecare cu săgeţile ei (move_marks.final.pagini).
-- ============================================================

do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_i int;
  v_19 text := E'Negrul poate să încerce să fie mai agresiv prin Ca5, atacându-ne nebunul și dama.\n\nPutem să evităm totuși ușor pericolul prin Da4+, care forțează unul dintre răspunsurile c6 sau Cc6.';
  v_21 text := 'Adversarul alege c6. Vom schimba nebunul pe calul de pe d5.';
  v_23 text := 'Negrul joacă Dxd5, iar noi facem rocada.';
  v_25 text := 'Negrul răspunde în oglindă, iar noi vom ocupa coloana e cu Tfe1.';
  v_final text := E'Observă cum negrul nu ne poate oglindi și cu ultima mutare, dat fiind că turele sale nu sunt încă conectate. Din acest motiv, negrul va fi nevoit să joace mutări precum f6 sau b6 pentru a evita atacul dublu pe care îl pregătim chiar la următoarea mutare prin Te5!\n\n---\n\nÎn caz de b6, vom juca Te5 oricum, iar după ce dama negrului se mută, ne putem dubla turele pe coloana e prin Tae1, cu o poziție dominantă. Ulterior, putem juca Ce4 și Dc2 pentru a pune la cale un atac decisiv asupra regelui negrului.';
begin
  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line and e.v ->> 'nume' = 'Dacă adversarul joacă 10…Ca5';
  if v_i is null then raise exception '178: varianta 10…Ca5 nu s-a găsit'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '20' - '22' - '24' - '26')
             || jsonb_build_object('19', v_19, '21', v_21, '23', v_23, '25', v_25)),
           array[v_i::text, 'move_marks'],
           coalesce(variante -> v_i -> 'move_marks', '{}'::jsonb) || '{
             "20": {
               "squares": ["c4", "b3"],
               "arrows": [
                 {"from": "c7", "to": "c6", "color": "red"},
                 {"from": "a5", "to": "c6", "color": "red"}
               ]
             },
             "final": {
               "pagini": [
                 {
                   "squares": ["d5", "a5"],
                   "arrows": [
                     {"from": "f8", "to": "e8", "color": "red"},
                     {"from": "f7", "to": "f6", "color": "red"},
                     {"from": "b7", "to": "b6", "color": "red"},
                     {"from": "e1", "to": "e5", "color": "green"}
                   ]
                 },
                 {
                   "arrows": [
                     {"from": "b7", "to": "b6", "color": "red"},
                     {"from": "e1", "to": "e5", "color": "green"},
                     {"from": "a1", "to": "e1", "color": "green"},
                     {"from": "d2", "to": "e4", "color": "green"},
                     {"from": "a4", "to": "c2", "color": "green"}
                   ]
                 }
               ]
             }
           }'::jsonb),
           array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'final_arrows'], '[
             {"from": "f7", "to": "f6", "color": "red"},
             {"from": "b7", "to": "b6", "color": "red"},
             {"from": "e1", "to": "e5", "color": "green"},
             {"from": "a1", "to": "e1", "color": "green"},
             {"from": "d2", "to": "e4", "color": "green"},
             {"from": "a4", "to": "c2", "color": "green"}
           ]'::jsonb)
   where id = v_line
     and variante -> v_i ->> 'final_text' like 'Calul adversarului de pe a5 stă pe margine%';
  if not found then raise exception '178: finalul variantei 10…Ca5 nu mai e cel vechi'; end if;

  raise notice '178: varianta 10…Ca5 cu textele utilizatorului.';
end $$;
