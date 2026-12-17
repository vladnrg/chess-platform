-- Partida Italiană, finalurile: lotul 1 (Giuoco cu 4…d6 şi două finaluri din Giuoco vs Nc5).
-- Finalurile spun concret ce urmează (ameninţarea, furculiţa, materialul câştigat) şi dau
-- 2–3 idei de continuare din liniile Stockfish (adâncime 20), cu săgeţi pentru fiecare mutare
-- numită: verde pentru noi, roşu pentru adversar (cerut pe 2026-12-17).
-- Se scrie doar unde textul vechi e încă acolo (altfel s-a editat între timp).
do $$
declare n int := 0;
begin

  -- Giuoco Piano (vs Nc5) · Dacă adversarul joacă 12…a5
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Pionul de pe d5 nu poate lua calul: e legat de rege de dama noastră de pe b3. Adversarul ia deci cu tura (Txe4).

Atunci Ce5+ dă şah şi atacă în acelaşi timp pionul de pe c6, pe care nu-l mai apără nimic. După ce regele pleacă, putem lua pionul cu Cxc6, care atacă şi dama de pe d8. Şi mai puternic e însă f3: tura de pe e4 e alungată, iar adversarul o dă de obicei pe calul nostru (Txe5 dxe5), aşa că rămânem cu o calitate în plus.

Mai departe, tura de pe a1 vine pe e1, iar dama se aşază pe c3 sau d3.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"e8","to":"e4","color":"red"},{"from":"f3","to":"e5","color":"green"},{"from":"e5","to":"c6","color":"green"},{"from":"f2","to":"f3","color":"green"},{"from":"a1","to":"e1","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and v->>'nume' = $t$Dacă adversarul joacă 12…a5$t$ and coalesce(v->>'final_text', '') = $t$Adversarul a împins pionii de pe flancul damei şi i-a slăbit. După ce ia înapoi pe e4, calul nostru de pe f3 sare pe e5, cu şah.$t$) e
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano (vs Nc5)$t$, $t$Dacă adversarul joacă 12…a5$t$; end if;
  n := n + 1;

  -- Giuoco Piano (vs Nc5) · Dacă adversarul joacă 13…Cxc3
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Calul de pe e5 e cea mai bună piesă de pe tablă: niciun pion al adversarului nu-l mai poate alunga, fiindcă pionul de pe f a dispărut, iar cel de pe d a trecut deja de d6.

Adversarul îşi aduce de obicei dama pe d6 sau c7. Noi mutăm tura de pe a1 pe e1, apoi o ridicăm pe e3, de unde poate trece spre flancul regelui. Împingem şi pionul h până pe h5, ca să câştigăm spaţiu lângă regele lui.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"d8","to":"d6","color":"red"},{"from":"a1","to":"e1","color":"green"},{"from":"e1","to":"e3","color":"green"},{"from":"h2","to":"h4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '6934b8f5-a458-41d5-962e-8d6d7325a503' and v->>'nume' = $t$Dacă adversarul joacă 13…Cxc3$t$ and coalesce(v->>'final_text', '') = $t$Calul de pe e5 stă foarte bine, iar regele adversarului e departe de piesele lui. Adu turele pe coloana e şi pe coloana b.$t$) e
  where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano (vs Nc5)$t$, $t$Dacă adversarul joacă 13…Cxc3$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · linia principală (opening_lines)
  update opening_lines set final_text = $t$Linia principală se încheie cu doi pioni în centru, pe d4 şi e4, şi cu regele nostru la adăpost, în timp ce regele adversarului stă încă pe e8.

Dacă adversarul ia calul de pe c3 (Nxc3), luăm înapoi cu pionul b, iar centrul devine şi mai solid. Urmează Te1 şi, după ce adversarul îşi scoate calul pe f6, Ng5, care îl leagă de damă. Dacă nebunul se retrage pe a5, sărim cu calul pe d5, în centrul tablei. Dacă ia calul de pe f3, luăm înapoi cu dama.$t$, final_arrows = $t$[{"from":"b4","to":"c3","color":"red"},{"from":"b2","to":"c3","color":"green"},{"from":"f1","to":"e1","color":"green"},{"from":"c1","to":"g5","color":"green"},{"from":"c3","to":"d5","color":"green"}]$t$::jsonb
  where id = '36abf5fd-28be-447d-a930-a18376a3111e' and coalesce(final_text, '') = $t$Avem doi pioni în centru, pe d4 şi e4, şi piesele uşoare aproape gata. Urmează Ne3 sau Db3, care ţinteşte pionii de pe b7 şi f7.$t$;
  if not found then raise exception 'Finalul s-a schimbat între timp: % · linia principală', $t$Giuoco Piano cu 4…d6$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 7…Cf6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Nebunul nostru de pe h4 leagă calul de pe f6 de damă, iar centrul nostru, cu pionii pe d4 şi e4, e mai mare decât al adversarului.

Adversarul schimbă de obicei pe f3 (Nxf3). Luăm înapoi cu pionul g (gxf3), nu cu dama: dama trebuie să rămână pe d3, ca să apere pionul de pe d4. Dacă adversarul rupe legătura cu g5, nebunul se retrage pe g3. După ce schimbă şi pe c3, tura noastră vine pe b1, cu ochii pe pionul de pe b7.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"g4","to":"f3","color":"red"},{"from":"g2","to":"f3","color":"green"},{"from":"g7","to":"g5","color":"red"},{"from":"h4","to":"g3","color":"green"},{"from":"a1","to":"b1","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 7…Cf6$t$ and coalesce(v->>'final_text', '') = $t$Centrul nostru, cu pionii pe d4 şi e4, e mai mare decât al adversarului. Urmează Cd5 sau e5, cu joc activ.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 7…Cf6$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 7…Nxc3+
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem perechea de nebuni şi un centru mare, iar pionul de pe h3 atacă nebunul de pe g4.

Dacă nebunul se retrage pe h5, împingem e5: pionul atacă calul de pe f6 şi deschide centrul. După dxe5, aducem nebunul pe a3, de unde controlează diagonala până la f8: regele adversarului nu mai poate face rocada mică. Dacă nebunul ia calul (Nxf3), luăm înapoi cu dama şi continuăm cu Ng5, care leagă calul de pe f6.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"g4","to":"h5","color":"red"},{"from":"e4","to":"e5","color":"green"},{"from":"c1","to":"a3","color":"green"},{"from":"g4","to":"f3","color":"red"},{"from":"d1","to":"f3","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 7…Nxc3+$t$ and coalesce(v->>'final_text', '') = $t$Avem doi nebuni şi un centru mare. Dacă nebunul de pe g4 ia calul, luăm înapoi cu dama, care ţinteşte şi pionul de pe f7.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 7…Nxc3+$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 7…h6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Nebunul de pe f7 dă şah. Regele adversarului nu-l poate lua, fiindcă îl apără dama de pe b3, aşa că trebuie să se mute.

Cel mai bine pentru el e Rf8. Luăm atunci calul de pe g8 (Nxg8), iar după Txg8 luăm înapoi nebunul de pe f3 (gxf3): rămânem cu un pion în plus, iar regele lui a pierdut rocada. Dacă regele merge pe d7, De6 e mat.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"e8","to":"f8","color":"red"},{"from":"f7","to":"g8","color":"green"},{"from":"h8","to":"g8","color":"red"},{"from":"g2","to":"f3","color":"green"},{"from":"b3","to":"e6","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 7…h6$t$ and coalesce(v->>'final_text', '') = $t$Regele adversarului trebuie să se mute. După Rf8, luăm calul cu Nxg8, iar după Txg8 luăm nebunul de pe f3 cu gxf3. Câştigăm material.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 7…h6$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 6…Nb6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Pionul de pe g4 alungă nebunul de pe h5. Dacă adversarul îl sacrifică pe calul lui (Cxg4 hxg4 Nxg4), primeşte doar doi pioni pentru o piesă.

Cel mai bine nebunul se retrage pe g6. Atunci Ng5 leagă calul de pe f6 de damă. După h6, nebunul se retrage pe h4 şi păstrează legătura, iar tura vine pe e1, în spatele pionului de pe e4.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"h5","to":"g6","color":"red"},{"from":"e3","to":"g5","color":"green"},{"from":"h7","to":"h6","color":"red"},{"from":"g5","to":"h4","color":"green"},{"from":"f1","to":"e1","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 6…Nb6$t$ and coalesce(v->>'final_text', '') = $t$Nebunul de pe h5 e alungat, iar noi avem un centru mare, cu pionii pe d4 şi e4. Pionii de pe g4 şi h3 ne slăbesc puţin regele, dar ne dau spaţiu pe flancul regelui. Dacă adversarul joacă Ng6, răspundem cu Ng5.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 6…Nb6$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 7…h6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Pionul de pe e5 atacă calul de pe f6, care trebuie să plece.

Cel mai bine calul sare pe e4. Răspundem cu e6: pionul ameninţă să ia pe f7, iar dacă adversarul face rocada, luăm cu şah (exf7+). Dacă adversarul ia pionul de pe e5 (dxe5), luăm înapoi cu calul, care ajunge în centru. Dacă se retrage pe h7, aducem dama pe e2 şi tura pe d1.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"f6","to":"e4","color":"red"},{"from":"e5","to":"e6","color":"green"},{"from":"d6","to":"e5","color":"red"},{"from":"f3","to":"e5","color":"green"},{"from":"d1","to":"e2","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 7…h6$t$ and coalesce(v->>'final_text', '') = $t$Calul de pe f6 trebuie să plece, iar pionii noştri din centru împing piesele adversarului înapoi. Avem mult spaţiu. Dacă adversarul joacă Ce4, răspundem cu e6.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 7…h6$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 7…Cf6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Am luat pionul de pe c5 în trecere (dxc6). Dacă adversarul nu-l ia înapoi, de exemplu cu Tb8, împingem pionul pe c7, unde atacă în acelaşi timp dama şi tura.

Cel mai bine ia înapoi cu pionul b (bxc6). Urmează f3, care alungă nebunul de pe g4, apoi schimbăm nebunii pe e6 şi pe d4, iar calul vine pe a4, cu ochii pe câmpul c5. Pionii adversarului rămân împrăştiaţi şi greu de apărat.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"b7","to":"c6","color":"red"},{"from":"f2","to":"f3","color":"green"},{"from":"e3","to":"d4","color":"green"},{"from":"c3","to":"a4","color":"green"},{"from":"c6","to":"c7","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 7…Cf6$t$ and coalesce(v->>'final_text', '') = $t$Nebunul adversarului de pe d4 a rămas fără pionul care îl sprijinea. Avem avantajul: schimbă pe d4 şi caută pionii slabi rămaşi în tabăra lui.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 7…Cf6$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 7…Cge7
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Calul de pe f7 atacă dama de pe d8 şi pionul de pe h6, iar nebunul de pe c4 îl apără.

Cel mai bine adversarul ia calul cu tura (Txf7). Luăm înapoi cu nebunul, cu şah (Nxf7+): am câştigat o calitate şi un pion. După Rh7, aducem nebunul de pe c1 pe e3, iar cel de pe f7 se întoarce pe c4. Dacă adversarul nu ia calul, câştigăm şi mai mult: după d5, de exemplu, luăm dama (Cxd8).$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"f8","to":"f7","color":"red"},{"from":"c4","to":"f7","color":"green"},{"from":"c1","to":"e3","color":"green"},{"from":"f7","to":"d8","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 7…Cge7$t$ and coalesce(v->>'final_text', '') = $t$Calul de pe f7 atacă dama, iar nebunul de pe c4 îl sprijină şi ţinteşte regele de pe g8. Câştigăm material. Dacă adversarul joacă Txf7, răspundem cu Nxf7+.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 7…Cge7$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 8…Df6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem o piesă în plus pentru un pion.

Adversarul îşi scoate de obicei calul pe e7. Dama noastră trece atunci pe b4, de unde atacă pionii de pe d6 şi b7. Calul de pe d4 se retrage pe f3, lângă rege, unde închide şi drumul damei adversarului spre f2, iar tura vine pe e1.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"g8","to":"e7","color":"red"},{"from":"a4","to":"b4","color":"green"},{"from":"d4","to":"f3","color":"green"},{"from":"f1","to":"e1","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 8…Df6$t$ and coalesce(v->>'final_text', '') = $t$Avem o piesă în plus pentru un pion. Avem grijă la pionul de pe f2, pe care îl ţinteşte dama adversarului, şi termină scoaterea pieselor. Dacă adversarul joacă Ce7, răspundem cu Tfe1.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 8…Df6$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 8…Cge7
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Am recuperat nebunul şi avem un pion în plus. Regele adversarului stă pe g8, iar tura de pe h8 e închisă şi nu poate intra în joc.

Dacă adversarul propune schimbul damelor cu Dc8, ne retragem dama pe f3: de acolo ameninţă mat pe f7 (Df7#), aşa că adversarul trebuie să apere cu Df8. Împingem atunci d5 şi alungăm calul de pe c6. Dacă dama lui merge pe e8, De6+ dă şah.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"d8","to":"c8","color":"red"},{"from":"g4","to":"f3","color":"green"},{"from":"f3","to":"f7","color":"green"},{"from":"c8","to":"f8","color":"red"},{"from":"d4","to":"d5","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 8…Cge7$t$ and coalesce(v->>'final_text', '') = $t$Am recuperat nebunul şi avem un pion în plus, iar regele adversarului stă pe g8 cu tura închisă pe h8. Urmează Cc3 şi atacul pe flancul regelui.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 8…Cge7$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 8…Nxf3
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Am dat doi pioni, dar avem perechea de nebuni, iar tura de pe b1 atacă pionul de pe b7.

Adversarul nu-l poate apăra comod: după Tc8 sau Cge7, luăm pionul (Txb7) şi recuperăm unul dintre pioni. Dacă îl apără cu Tb8, luăm în schimb pionul de pe a7 cu nebunul (Nxa7). Urmează h3, ca regele nostru să aibă un câmp de scăpare, şi Nb5, care atacă calul de pe c6.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"b1","to":"b7","color":"green"},{"from":"a8","to":"c8","color":"red"},{"from":"e3","to":"a7","color":"green"},{"from":"h2","to":"h3","color":"green"},{"from":"c4","to":"b5","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 8…Nxf3$t$ and coalesce(v->>'final_text', '') = $t$Am dat doi pioni, dar avem doi nebuni, iar piesele adversarului încă n-au ieşit. Turele noastre stau pe coloane deschise; urmează Txb7 sau Db3, cu atac.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 8…Nxf3$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 8…h6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem perechea de nebuni şi un centru solid, cu pionii pe d4 şi e4. Poziţia e liniştită, aşa că nu ne grăbim.

Turele vin pe d1 şi e1, în spatele pionilor din centru, iar h3 îi face regelui un câmp de scăpare. Pe flancul damei, b4 câştigă spaţiu. Mai târziu, d5 alungă calul de pe c6.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"a1","to":"d1","color":"green"},{"from":"f1","to":"e1","color":"green"},{"from":"h2","to":"h3","color":"green"},{"from":"b2","to":"b4","color":"green"},{"from":"d4","to":"d5","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 8…h6$t$ and coalesce(v->>'final_text', '') = $t$Avem doi nebuni şi un centru solid, cu pionii pe d4 şi e4. Urmează Tad1 sau Tfe1, iar la momentul potrivit d5 sau e5.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 8…h6$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 9…Nxf3
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem perechea de nebuni şi un centru mare, iar tura de pe g1 stă pe coloana deschisă, în faţa regelui adversarului.

Dacă adversarul îşi întoarce calul pe f6, împingem f4 şi apoi f5: pionul de pe f5 le ia pieselor adversarului câmpurile e6 şi g6. Urmează Tg2, ca şi cealaltă tură să vină pe coloana g.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"h5","to":"f6","color":"red"},{"from":"f3","to":"f4","color":"green"},{"from":"f4","to":"f5","color":"green"},{"from":"g1","to":"g2","color":"green"},{"from":"a1","to":"g1","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 9…Nxf3$t$ and coalesce(v->>'final_text', '') = $t$Avem doi nebuni şi un centru mare, iar tura de pe g1 ţinteşte regele adversarului pe coloana deschisă. Aducem şi dama spre flancul regelui. Dacă adversarul joacă Cf6, răspundem cu f4.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 9…Nxf3$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 9…De7
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Pionul de pe e5 atacă calul de pe f6.

Cel mai bine calul sare pe e4. Răspundem cu Cd5: calul nostru atacă dama de pe e7 şi nebunul de pe b6. După ce dama se retrage, aducem dama noastră pe e2 şi calul pe f4. Dacă adversarul sacrifică pe g4 (Cxg4 hxg4), primeşte doar un pion pentru cal.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"f6","to":"e4","color":"red"},{"from":"c3","to":"d5","color":"green"},{"from":"d1","to":"e2","color":"green"},{"from":"d5","to":"f4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 9…De7$t$ and coalesce(v->>'final_text', '') = $t$Calul de pe f6 trebuie să plece, iar pionii noştri din centru câştigă spaţiu. Urmează Cd5, care loveşte în dama de pe e7.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 9…De7$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 5…Nb6
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem un pion în plus, damele au dispărut, iar regele adversarului nu mai poate face rocada.

Dacă regele vine pe e7 şi atacă nebunul, îl retragem pe d5, în centru. Apoi scoatem calul de pe b1 pe d2 şi facem rocada. Dacă nebunul adversarului vine pe g4, Ng5+ dă şah. Fără dame, pionul în plus contează mult.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"d8","to":"e7","color":"red"},{"from":"f7","to":"d5","color":"green"},{"from":"b1","to":"d2","color":"green"},{"from":"e1","to":"g1","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 5…Nb6$t$ and coalesce(v->>'final_text', '') = $t$Avem un pion în plus, iar regele adversarului nu mai poate face rocada. Fără dame pe tablă, pionul în plus contează mult: scoate restul pieselor şi du regele spre centru. Dacă adversarul joacă Cf6, răspundem cu Cbd2.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 5…Nb6$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 6…Cxe5
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Am luat dama cu şah. Adversarul trebuie să ia înapoi cu regele (Rxd8); dacă ia nebunul de pe f7, rămânem cu dama în plus.

După Rxd8 avem un pion în plus, iar regele lui nu mai poate face rocada. Împingem a4, care ameninţă a5 şi alungarea nebunului de pe b6, apoi f3, care apără pionul de pe e4. Scoatem calul pe d2 şi câştigăm spaţiu cu h4.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"e7","to":"d8","color":"red"},{"from":"a2","to":"a4","color":"green"},{"from":"f2","to":"f3","color":"green"},{"from":"b1","to":"d2","color":"green"},{"from":"h2","to":"h4","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 6…Cxe5$t$ and coalesce(v->>'final_text', '') = $t$Avem un pion în plus, damele dispar, iar regele adversarului a rămas în centru. Ne retragem nebunul de pe f7 şi scoate restul pieselor. Dacă adversarul joacă Rxd8, răspundem cu Cd2.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 6…Cxe5$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 6…Ng4
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Pionul de pe d6 al adversarului a rămas singur: niciun pion nu-l mai poate apăra.

Dacă adversarul schimbă pe f3, luăm înapoi cu nebunul (Nxf3). După Cf6, nebunul de pe c1 vine pe g5 şi apasă pe calul de pe f6, iar tura de pe f1 trece pe d1, în faţa pionului slab. Dacă nebunul adversarului se retrage pe e6, Nb5+ dă şah.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"g4","to":"f3","color":"red"},{"from":"e2","to":"f3","color":"green"},{"from":"c1","to":"g5","color":"green"},{"from":"f1","to":"d1","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 6…Ng4$t$ and coalesce(v->>'final_text', '') = $t$Pionul de pe d6 al adversarului e singur şi slab. Schimbă caii când putem, apoi ţinteşte pionul cu turele. Dacă adversarul joacă Nxf3, răspundem cu Nxf3.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 6…Ng4$t$; end if;
  n := n + 1;

  -- Giuoco Piano cu 4…d6 · Dacă adversarul joacă 7…Cxd8
  update opening_lines set variante = jsonb_set(jsonb_set(variante, array[(e.o - 1)::text, 'final_text'], to_jsonb($t$Avem un pion în plus, iar damele au dispărut de pe tablă.

Calul de pe e5 trece pe c4, de unde atacă nebunul de pe b6. Aducem apoi nebunul de pe c1 pe e3, ca să-l schimbăm pe al adversarului, şi scoatem calul de pe b1 pe a3 sau d2. Fără dame, regele nostru poate rămâne în centru, aproape de pioni.$t$::text)), array[(e.o - 1)::text, 'final_arrows'], $t$[{"from":"d8","to":"e6","color":"red"},{"from":"e5","to":"c4","color":"green"},{"from":"c1","to":"e3","color":"green"},{"from":"b1","to":"a3","color":"green"}]$t$::jsonb)
  from (select o from opening_lines, jsonb_array_elements(variante) with ordinality x(v, o) where id = '36abf5fd-28be-447d-a930-a18376a3111e' and v->>'nume' = $t$Dacă adversarul joacă 7…Cxd8$t$ and coalesce(v->>'final_text', '') = $t$Avem un pion în plus, iar damele au dispărut de pe tablă. Scoate calul de pe b1 şi nebunul de pe c1, apoi du regele spre centru. Dacă adversarul joacă Cd7, răspundem cu Cc4.$t$) e
  where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if not found then raise exception 'Finalul s-a schimbat între timp: % · %', $t$Giuoco Piano cu 4…d6$t$, $t$Dacă adversarul joacă 7…Cxd8$t$; end if;
  n := n + 1;

  if n <> 20 then raise exception 'Aşteptam 20 finaluri, am scris %', n; end if;
end $$;
