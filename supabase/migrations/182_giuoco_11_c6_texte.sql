-- ============================================================
-- Giuoco Piano, varianta „11…c6” (2026-12-15).
--   21 (c6 / Tfe1): textul utilizatorului („variatelor” → „variantelor”); e7
--      nu mai e numit, deci nu mai e roz.
--   23 (O-O / Ce4) şi 25 (b5 / Nd3): regula nouă a utilizatorului — aceleaşi
--      mutări ca într-o variantă deja lucrată, deci acelaşi text: rocada
--      negrului din linia principală („Negrul ne copiază…”) + Ce4 din linia
--      principală, cu săgeţile e4→c5 / e4→g5; b5 / Nd3 întocmai. După 12…O-O
--      poziţia e chiar cea din linia principală după 12…c6 (Ce4 +0,24, prima).
--   Finalul: aceeaşi poziţie ca la capătul liniei principale, deci textul şi
--      marcajele de acolo (c5 roz, a5 roşu, a4 verde), după fraza care spune
--      că s-a ajuns acolo pe alt drum.
-- Varianta „7…Cxe4”, 25 (c6 / Tfe1): aceleaşi mutări ca mai sus, deci textul
--   utilizatorului, adaptat: acolo pe d5 e un pion, iar Tfe1 atacă a doua oară
--   calul de pe e4 (roz).
-- ============================================================

do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_i int;
  v_j int;
  v_21 text := 'c6 are rolul de a-i adăuga un apărător în plus calului de pe d5. Continuăm cu Tfe1, în stilul variantelor prezentate anterior.';
  v_23 text := 'Negrul ne copiază și își adăpostește regele la rândul său. Ne vom centraliza calul prin Ce4, de unde își poate continua călătoria spre c5 sau g5, ambele fiind câmpuri atractive.';
  v_25 text := 'b5 ne atacă nebunul, dar planul nostru era oricum să ne redirecționăm piesele către flancul regelui. Nd3 e cel mai natural răspuns.';
  v_final text := E'Am ajuns în aceeași poziție ca în linia principală, doar pe alt drum.\n\nMaterialul este egal în urma deschiderii, dar piesele noastre sunt mai active. Pionul izolat de pe d4 trebuie protejat și oferă oportunitatea unui avanpost pe c5 pentru calul aflat acum pe e4. În cazul unei ofensive pe flanc a negrului cu a5, răspundem cu încredere cu a4.';
  v_cxe4 text := 'c6 are rolul de a-i adăuga un apărător în plus pionului de pe d5. Continuăm cu Tfe1, atacând încă o dată calul de pe e4.';
begin
  select (e.ord - 1)::int into v_i
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line and e.v ->> 'nume' = 'Dacă adversarul joacă 11…c6';
  select (e.ord - 1)::int into v_j
    from public.opening_lines l
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where l.id = v_line and e.v ->> 'nume' = 'Dacă adversarul joacă 7…Cxe4';
  if v_i is null or v_j is null then raise exception '182: variantele nu s-au găsit'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(jsonb_set(jsonb_set(variante,
           array[v_i::text, 'move_explanations'],
           ((variante -> v_i -> 'move_explanations') - '22' - '24' - '26')
             || jsonb_build_object('21', v_21, '23', v_23, '25', v_25)),
           array[v_i::text, 'move_marks'], '{
             "24": {
               "arrows": [
                 {"from": "e4", "to": "c5", "color": "green"},
                 {"from": "e4", "to": "g5", "color": "green"}
               ]
             },
             "final": {"squares": ["c5"]}
           }'::jsonb),
           array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'final_arrows'], '[
             {"from": "a7", "to": "a5", "color": "red"},
             {"from": "a2", "to": "a4", "color": "green"}
           ]'::jsonb)
   where id = v_line
     and variante -> v_i -> 'move_explanations' ->> '23' = 'Rocada adversarului.'
     and variante -> v_i ->> 'final_text' like 'Am ajuns în aceeaşi poziţie ca în linia principală%';
  if not found then raise exception '182: varianta 11…c6 nu mai e cea veche'; end if;

  update public.opening_lines
     set variante = jsonb_set(jsonb_set(variante,
           array[v_j::text, 'move_explanations'],
           ((variante -> v_j -> 'move_explanations') - '26') || jsonb_build_object('25', v_cxe4)),
           array[v_j::text, 'move_marks'],
           coalesce(variante -> v_j -> 'move_marks', '{}'::jsonb) || '{"26": {"squares": ["e4"]}}'::jsonb)
   where id = v_line
     and variante -> v_j -> 'move_explanations' ->> '25' = 'Adversarul întăreşte pionul de pe d5.';
  if not found then raise exception '182: varianta 7…Cxe4 nu mai e cea veche'; end if;

  raise notice '182: 11…c6 cu textele utilizatorului şi cele preluate; 7…Cxe4 la c6 / Tfe1.';
end $$;
