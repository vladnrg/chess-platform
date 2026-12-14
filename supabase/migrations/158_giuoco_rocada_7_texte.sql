-- ============================================================
-- 158 · Giuoco Piano, varianta „Dacă adversarul face rocada la mutarea 7":
--       textele utilizatorului şi săgeţile de final
--
-- Cerut pe 2026-12-14. Balonul lipeşte explicaţia mutării adversarului de a
-- ta; textul nou stă pe semi-mutarea adversarului (13, 15, 17), iar cea de
-- după (14, 16, 18) se scoate, ca să nu apară după el.
--
-- Finalul numeşte mutările care urmează, deci se văd şi ca săgeţi: roşu
-- pentru răspunsul negrului (d5), verde pentru ale tale (Ne2/Nb3, Cc3, a3).
-- Verificat cu Stockfish (adâncime 24): după 10.O-O cea mai bună e 10…d5
-- (+1,1 pentru alb); după d5, Ne2 şi Nb3 dau +0,7, iar mutările calului de
-- pe f6 pierd mai mult (Cd5 +1,8, Ch5/Cg4 +3).
-- ============================================================

do $$
declare
  v_line uuid;
  v_i int;
  v_13 text := 'Adversarul face rocada de data aceasta, luând decizia să menţină tensiunea dintre cei doi nebuni. În cazul acesta, noi vom fi cei care capturează pe b4.';
  v_15 text := 'Negrul va recaptura cu calul. Noi vom ataca celălalt cal cu e5.';
  v_17 text := 'În loc să retragă calul, negrul ne leagă pionul de rege cu tura. Vom face rocada, pentru a reiniţia ameninţarea de captură a calului.';
  v_final text := E'Calul este din nou ameninţat şi nu are un câmp bun pe care să se mute.\n\n'
    || E'Cea mai bună mutare pentru negru este să contraatace nebunul nostru de câmpuri albe cu d5, iar noi va trebui să îl retragem pe e2 sau b3.\n\n'
    || 'Ulterior, putem continua cu Cc3, aducând o nouă piesă în joc. De asemenea, putem juca a3 pentru a forţa cea mai activă piesă a negrului să se retragă. După toate aceste mutări, rămânem cu un mic avantaj.';
  v_sageti jsonb := '[
    {"from": "d7", "to": "d5", "color": "red"},
    {"from": "c4", "to": "e2"},
    {"from": "c4", "to": "b3"},
    {"from": "b1", "to": "c3"},
    {"from": "a2", "to": "a3"}
  ]'::jsonb;
begin
  select l.id, (e.ord - 1)::int into v_line, v_i
    from public.opening_lines l
    join public.courses c on c.id = l.course_id
    cross join lateral jsonb_array_elements(l.variante) with ordinality as e(v, ord)
   where c.slug = 'italian-game' and l.variation_code = 'A'
     and e.v ->> 'nume' = 'Dacă adversarul face rocada la mutarea 7';

  if v_line is null then
    raise exception '158: varianta „Dacă adversarul face rocada la mutarea 7" din Giuoco Piano nu s-a găsit';
  end if;

  update public.opening_lines
     set variante = jsonb_set(
           jsonb_set(
             jsonb_set(
               variante,
               array[v_i::text, 'move_explanations'],
               ((variante -> v_i -> 'move_explanations') - '14' - '16' - '18')
                 || jsonb_build_object('13', v_13, '15', v_15, '17', v_17)),
             array[v_i::text, 'final_text'], to_jsonb(v_final)),
           array[v_i::text, 'final_arrows'], v_sageti)
   where id = v_line;

  -- Dovada.
  perform 1 from public.opening_lines
   where id = v_line
     and variante -> v_i -> 'move_explanations' ->> '13' = v_13
     and variante -> v_i -> 'move_explanations' ->> '15' = v_15
     and variante -> v_i -> 'move_explanations' ->> '17' = v_17
     and not (variante -> v_i -> 'move_explanations' ?| array['14', '16', '18'])
     and variante -> v_i ->> 'final_text' = v_final
     and variante -> v_i -> 'final_arrows' = v_sageti;
  if not found then
    raise exception '158: textele nu s-au scris cum trebuia';
  end if;
  raise notice '158: varianta % din capitolul %, texte şi săgeţi înlocuite', v_i, v_line;
end $$;
