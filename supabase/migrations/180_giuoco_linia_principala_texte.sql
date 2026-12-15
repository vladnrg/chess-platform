-- ============================================================
-- Giuoco Piano, linia principală, după 10.Db3 (2026-12-15): textele
-- utilizatorului pentru mutările lipite din `middlegame_plans` (cheile sunt ale
-- planului, de la 0 = 10…Cce7): câte un balon pe 0, 2, 4, 6 (cheile 1, 3, 5, 7
-- scoase), plus finalul lui. Varianta „11…c6” preia singură balonul 0 (moşteneşte
-- semi-mutările de dinaintea despărţirii).
-- Motorul (adâncime 22):
--   după 10…Cce7, O-O e la egalitate cu prima mutare (+0,18);
--   după 12.Tfe1, Txe7 NU e o ameninţare: negrul ia înapoi cu Cxe7 (calul de pe
--   d5), iar albul pierde calitatea; doar Dxe7? Nxd5 ar câştiga (+3,5). De aceea
--   textul spune „punând presiune pe calul de pe e7”, nu „ameninţând Txe7”;
--   după 12…c6, Ce4 e prima mutare (+0,24);
--   după 13…b5, Nd3 e a treia (+0,30; Nf1 +0,43), deci „cel mai natural”, nu
--   „cel mai bun”;
--   finalul: a5 e a treia mutare a negrului (−0,38 faţă de −0,34), iar a4 e
--   cel mai bun răspuns (+0,31). Câmpul c5 nu mai poate fi atacat de niciun
--   pion negru (pionul b e pe b5, cel de pe d a dispărut): avanpost.
-- Marcaje: la Ce4 săgeţi verzi e4→c5 şi e4→g5; la final c5 roz, a7→a5 roşu,
-- a2→a4 verde (doar acestea, cum a cerut).
-- ============================================================

do $$
declare
  v_line uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v_0 text := 'Adversarul joacă Cce7 și își protejează suficient calul de pe d5. Vom face rocada mică (O-O).';
  v_2 text := 'Negrul ne copiază și își adăpostește regele la rândul său. Jucăm Tfe1, ocupând coloana e și punând presiune pe calul de pe e7.';
  v_4 text := 'Negrul adaugă un alt apărător pentru calul de pe d5 cu c6. Ne vom centraliza calul prin Ce4, de unde își poate continua călătoria spre c5 sau g5, ambele fiind câmpuri atractive.';
  v_6 text := 'b5 ne atacă nebunul, dar planul nostru era oricum să ne redirecționăm piesele către flancul regelui. Nd3 e cel mai natural răspuns.';
  v_final text := 'Materialul este egal în urma deschiderii, dar piesele noastre sunt mai active. Pionul izolat de pe d4 trebuie protejat și oferă oportunitatea unui avanpost pe c5 pentru calul aflat acum pe e4. În cazul unei ofensive pe flanc a negrului cu a5, răspundem cu încredere cu a4.';
begin
  update public.middlegame_plans
     set move_explanations = (move_explanations - '1' - '3' - '5' - '7')
           || jsonb_build_object('0', v_0, '2', v_2, '4', v_4, '6', v_6),
         move_marks = coalesce(move_marks, '{}'::jsonb) || '{
           "5": {
             "arrows": [
               {"from": "e4", "to": "c5", "color": "green"},
               {"from": "e4", "to": "g5", "color": "green"}
             ]
           },
           "final": {"squares": ["c5"]}
         }'::jsonb,
         final_text = v_final,
         final_arrows = '[
           {"from": "a7", "to": "a5", "color": "red"},
           {"from": "a2", "to": "a4", "color": "green"}
         ]'::jsonb
   where opening_line_id = v_line
     and moves_uci = 'c6e7 e1g1 e8g8 f1e1 c7c6 d2e4 b7b5 c4d3'
     and move_explanations ->> '0' like 'Adversarul apără calul de pe d5%';
  if not found then raise exception '180: continuarea liniei principale nu mai e cea veche'; end if;

  raise notice '180: linia principală Giuoco Piano cu textele utilizatorului.';
end $$;
