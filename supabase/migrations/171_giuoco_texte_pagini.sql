-- ============================================================
-- 171 · Giuoco Piano: textele utilizatorului din 2026-12-15 şi prima explicaţie
--       pe două pagini
--
-- • Cheia 2 (Cf3), în ambele linii principale care o aveau: „…şi atacăm
--   pionul de pe e5”.
-- • Linia principală (vs Nc5), cheia 15 (d5): „…scăpa imediat de presiunea
--   creată de noi”.
-- • Linia principală, cheia 18 (Db3): ruptă în două pagini cu paragraful
--   „---”; fraza „Deschiderea s-a încheiat…” se taie. Pagina 2 are săgeţile
--   ei (move_marks.18.pagini[1]): Nxf7+ şi Da4+ verzi, Cce7, Ca5 şi Ne6 roşii.
-- • Varianta „10…Ne6”: un singur balon pe 19, 21 şi 23 (textele
--   utilizatorului), cu c6, a5 şi a5 + d5 roz; finalul numeşte Db6 şi rocada,
--   cu săgeţi (motorul: după Dc5, Db6 şi Cf4 dau −1,54, apoi O-O).
-- ============================================================

do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_d6 uuid;
  v_i int;
  v_2 text := 'Acum dezvoltăm o piesă prin Cf3 și atacăm pionul de pe e5.';
  v_15 text := 'Adversarul lovește în centru, singurul mod prin care poate scăpa imediat de presiunea creată de noi.';
  v_18 text := E'Dama se dezvoltă cu două amenințări concomitente: țintește, pe de o parte, calul de pe d5 și, în al doilea rând, obligă nebunul de pe c8 să monitorizeze în continuare pionul de pe b7.\n\n---\n\nDe asemenea, dacă calul de pe d5 se retrage, nebunul va putea captura pe f7 cu șah.\n\nNegrul are trei apărări: Cce7, o mutare pasivă prin care nu pierde material; Ca5, care alungă dama. După Da4+ Cc6 Db3 poziția se repetă; și Ne6, prin care dă pionul de pe b7 în schimbul dezvoltării.';
  v_19 text := 'Prin Ne6, negrul apără cu suficiente piese calul său de pe d5, dar pierde din vedere că prin această mutare pionul de pe b7 şi-a pierdut singurul apărător. Îl vom captura pe acesta cu dama fără să ne temem că îi deschidem coloana turei de pe a8. Negrul are de rezolvat o nouă problemă: calul de pe c6 este acum sub atac.';
  v_21 text := 'Ca5 este o mişcare care ar fi fost mai precisă cu o mutare în urmă. Acum retragem dama pe b5, ameninţând să capturăm calul pe gratis dacă adversarul joacă imprecis.';
  v_23 text := 'c6 este singura soluţie care îl face pe negru să nu piardă material imediat. Dc5 este continuarea noastră, care păstrează dama activă, exercitând presiune pe ambii cai.';
  v_final text := 'Ai un pion în plus, iar dama ta atacă doi cai deodată. Adversarul se poate apăra cu Db6, care propune schimbul damelor; tu faci rocada şi îţi termini dezvoltarea.';
begin
  select l.id into v_d6
    from public.opening_lines l join public.courses c on c.id = l.course_id
   where c.slug = 'italian-game' and l.variation_name = 'Giuoco Piano cu 4…d6';
  if v_d6 is null then raise exception '171: linia Giuoco Piano cu 4…d6 nu s-a găsit'; end if;

  update public.opening_lines
     set move_explanations = jsonb_set(move_explanations, '{2}', to_jsonb(v_2))
   where id in (v_line, v_d6)
     and move_explanations ->> '2' like 'Acum dezvoltăm o piesă prin Cf3.%';
  if (select count(*) from public.opening_lines where id in (v_line, v_d6) and move_explanations ->> '2' = v_2) <> 2 then
    raise exception '171: cheia 2 nu s-a schimbat în ambele linii';
  end if;

  update public.opening_lines
     set move_explanations = move_explanations || jsonb_build_object('15', v_15, '18', v_18),
         move_marks = coalesce(move_marks, '{}'::jsonb) || jsonb_build_object('18', jsonb_build_object(
           'squares', '["d5", "b7"]'::jsonb,
           'pagini', '[null, {"arrows": [
             {"from": "c4", "to": "f7", "color": "green"},
             {"from": "c6", "to": "e7", "color": "red"},
             {"from": "c6", "to": "a5", "color": "red"},
             {"from": "b3", "to": "a4", "color": "green"},
             {"from": "c8", "to": "e6", "color": "red"}
           ]}]'::jsonb))
   where id = v_line;

  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line and e.v ->> 'nume' = 'Dacă adversarul joacă 10…Ne6';
  if v_i is null then raise exception '171: varianta 10…Ne6 nu s-a găsit'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '20' - '22' - '24')
             || jsonb_build_object('19', v_19, '21', v_21, '23', v_23)),
           array[v_i::text, 'move_marks'],
           coalesce(variante -> v_i -> 'move_marks', '{}'::jsonb) || '{
             "20": {"squares": ["c6"]},
             "22": {"squares": ["a5"]},
             "24": {"squares": ["a5", "d5"]}
           }'::jsonb),
           array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'final_arrows'], '[
             {"from": "d8", "to": "b6", "color": "red"},
             {"from": "e1", "to": "g1", "color": "green"}
           ]'::jsonb)
   where id = v_line;

  raise notice '171: Giuoco Piano actualizat (Cf3, d5, Db3 pe două pagini, 10…Ne6).';
end $$;
