-- Aceeaşi poziţie (aceeaşi tablă după mutarea adversarului, acelaşi răspuns al nostru),
-- atinsă în variante diferite: textul variantei iniţiale (cea dinainte în capitol).
-- Când adversarul a ajuns acolo cu altă ultimă mutare, prima frază (despre mutarea lui)
-- rămâne a variantei, iar explicaţia mutării noastre se ia din varianta iniţială.
do $$
declare v jsonb; n int := 0;
begin

  -- Varianta e3: Rubinstein, varianta 1, cheia 10
  select variante into v from opening_lines where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3';
  if coalesce(v->0->'move_explanations'->>'10', '') <> 'Adversarul scoate nebunul.

Lovim în pionul de pe d4.'
     or coalesce(v->0->'move_explanations'->>'11', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Varianta e3: Rubinstein', 1, 10;
  end if;
  v := jsonb_set(v, '{0,move_explanations,10}', to_jsonb('Albul îşi termină dezvoltarea.

A doua lovitură, de partea cealaltă. Atacăm pionul de d4, adică temelia centrului alb. În Nimzo nu ţinem poziţia închisă la nesfârşit: o deschidem în clipa în care piesele noastre sunt gata.'::text)) #- '{0,move_explanations,11}';
  update opening_lines set variante = v where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3';
  n := n + 1;

  -- Varianta e3: Rubinstein, varianta 1, cheia 12
  select variante into v from opening_lines where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3';
  if coalesce(v->0->'move_explanations'->>'12', '') <> 'Adversarul face rocada.

Schimbăm pionii.'
     or coalesce(v->0->'move_explanations'->>'13', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Varianta e3: Rubinstein', 1, 12;
  end if;
  v := jsonb_set(v, '{0,move_explanations,12}', to_jsonb('Albul face rocada.

Schimbăm în centru.'::text)) #- '{0,move_explanations,13}';
  update opening_lines set variante = v where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3';
  n := n + 1;

  -- Varianta e3: Rubinstein, varianta 1, cheia 14
  select variante into v from opening_lines where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3';
  if coalesce(v->0->'move_explanations'->>'14', '') <> 'Adversarul ia înapoi cu pionul e.

Luăm pionul de pe c4.'
     or coalesce(v->0->'move_explanations'->>'15', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Varianta e3: Rubinstein', 1, 14;
  end if;
  v := jsonb_set(v, '{0,move_explanations,14}', to_jsonb('Albul reia cu pionul de pe e. Coloana e i s-a golit, iar pionul de d4 a rămas fără vecinul din stânga. Mai are unul, pe c4; peste o mutare nu-l va mai avea nici pe acela.

Al doilea schimb, şi cel care încheie socoteala. Acum albul n-are niciun pion nici pe coloana c, nici pe e, iar cel de pe d4 rămâne singur: nu-l poate apăra niciun pion, oricât ar vrea. E ce se numeşte un pion izolat, şi va fi ţinta noastră pentru tot restul partidei. Îl mai şi obligăm să mute nebunul a doua oară.'::text)) #- '{0,move_explanations,15}';
  update opening_lines set variante = v where id = '308290bb-fbb2-4b22-b0ba-797ad4d18fd3';
  n := n + 1;

  -- Giuoco Piano cu 4…d6, varianta 5, cheia 11
  select variante into v from opening_lines where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if coalesce(v->4->'move_explanations'->>'11', '') <> 'Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Facem rocada.'
     or coalesce(v->4->'move_explanations'->>'12', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Giuoco Piano cu 4…d6', 5, 11;
  end if;
  v := jsonb_set(v, '{4,move_explanations,11}', to_jsonb('Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Continuăm cu rocada.'::text)) #- '{4,move_explanations,12}';
  update opening_lines set variante = v where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  n := n + 1;

  -- Giuoco Piano cu 4…d6, varianta 6, cheia 11
  select variante into v from opening_lines where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if coalesce(v->5->'move_explanations'->>'11', '') <> 'Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Ne punem regele la adăpost prin rocadă.'
     or coalesce(v->5->'move_explanations'->>'12', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Giuoco Piano cu 4…d6', 6, 11;
  end if;
  v := jsonb_set(v, '{5,move_explanations,11}', to_jsonb('Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Continuăm cu rocada.'::text)) #- '{5,move_explanations,12}';
  update opening_lines set variante = v where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  n := n + 1;

  -- Giuoco Piano cu 4…d6, varianta 8, cheia 11
  select variante into v from opening_lines where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if coalesce(v->7->'move_explanations'->>'11', '') <> 'Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Facem rocada.'
     or coalesce(v->7->'move_explanations'->>'12', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Giuoco Piano cu 4…d6', 8, 11;
  end if;
  v := jsonb_set(v, '{7,move_explanations,11}', to_jsonb('Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Continuăm cu rocada.'::text)) #- '{7,move_explanations,12}';
  update opening_lines set variante = v where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  n := n + 1;

  -- Giuoco Piano cu 4…d6, varianta 9, cheia 11
  select variante into v from opening_lines where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if coalesce(v->8->'move_explanations'->>'11', '') <> 'Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Ne punem regele la adăpost prin rocadă.'
     or coalesce(v->8->'move_explanations'->>'12', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Giuoco Piano cu 4…d6', 9, 11;
  end if;
  v := jsonb_set(v, '{8,move_explanations,11}', to_jsonb('Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Continuăm cu rocada.'::text)) #- '{8,move_explanations,12}';
  update opening_lines set variante = v where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  n := n + 1;

  -- Giuoco Piano cu 4…d6, varianta 11, cheia 11
  select variante into v from opening_lines where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if coalesce(v->10->'move_explanations'->>'11', '') <> 'Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Facem rocada.'
     or coalesce(v->10->'move_explanations'->>'12', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Giuoco Piano cu 4…d6', 11, 11;
  end if;
  v := jsonb_set(v, '{10,move_explanations,11}', to_jsonb('Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Continuăm cu rocada.'::text)) #- '{10,move_explanations,12}';
  update opening_lines set variante = v where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  n := n + 1;

  -- Giuoco Piano cu 4…d6, varianta 12, cheia 11
  select variante into v from opening_lines where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  if coalesce(v->11->'move_explanations'->>'11', '') <> 'Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Ne punem regele la adăpost prin rocadă.'
     or coalesce(v->11->'move_explanations'->>'12', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Giuoco Piano cu 4…d6', 12, 11;
  end if;
  v := jsonb_set(v, '{11,move_explanations,11}', to_jsonb('Ca în studiul cu 6…Nb6 din Giuoco Piano, nebunul se retrage fără şah. Diferenţa: pionul de pe d6 ne opreşte acum împingerea e5, aşa că ne scoatem întâi piesele.

Continuăm cu rocada.'::text)) #- '{11,move_explanations,12}';
  update opening_lines set variante = v where id = '36abf5fd-28be-447d-a930-a18376a3111e';
  n := n + 1;

  -- Varianta Simetrică (c5 negru), varianta 3, cheia 9
  select variante into v from opening_lines where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6';
  if coalesce(v->2->'move_explanations'->>'9', '') <> 'Adversarul face la fel.

Continuăm cu rocada.'
     or coalesce(v->2->'move_explanations'->>'10', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Varianta Simetrică (c5 negru)', 3, 9;
  end if;
  v := jsonb_set(v, '{2,move_explanations,9}', to_jsonb('Adversarul face la fel.

Ne punem regele la adăpost prin rocadă.'::text)) #- '{2,move_explanations,10}';
  update opening_lines set variante = v where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6';
  n := n + 1;

  -- Varianta Simetrică (c5 negru), varianta 3, cheia 11
  select variante into v from opening_lines where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6';
  if coalesce(v->2->'move_explanations'->>'11', '') <> 'Adversarul efectuează rocada.

Lovim în centru şi deschidem jocul.'
     or coalesce(v->2->'move_explanations'->>'12', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Varianta Simetrică (c5 negru)', 3, 11;
  end if;
  v := jsonb_set(v, '{2,move_explanations,11}', to_jsonb('Adversarul îşi pune regele la adăpost prin rocadă. Poziţia e simetrică: cine trece primul în centru ia iniţiativa.

Lovim în centru şi deschidem jocul.'::text)) #- '{2,move_explanations,12}';
  update opening_lines set variante = v where id = '94b8d936-b8c3-4502-8a2e-3e703608cce6';
  n := n + 1;

  -- vs Caro-Kann (d5, c6), varianta 3, cheia 9
  select variante into v from opening_lines where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0';
  if coalesce(v->2->'move_explanations'->>'9', '') <> 'Adversarul scoate calul.

Atacăm nebunul de pe g4.'
     or coalesce(v->2->'move_explanations'->>'10', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'vs Caro-Kann (d5, c6)', 3, 9;
  end if;
  v := jsonb_set(v, '{2,move_explanations,9}', to_jsonb('Adversarul scoate calul.

Atacăm nebunul cu pionul.'::text)) #- '{2,move_explanations,10}';
  update opening_lines set variante = v where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0';
  n := n + 1;

  -- vs Caro-Kann (d5, c6), varianta 3, cheia 11
  select variante into v from opening_lines where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0';
  if coalesce(v->2->'move_explanations'->>'11', '') <> 'Nebunul se retrage pe h5.

Calul vine pe d2 şi sprijină e4.'
     or coalesce(v->2->'move_explanations'->>'12', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'vs Caro-Kann (d5, c6)', 3, 11;
  end if;
  v := jsonb_set(v, '{2,move_explanations,11}', to_jsonb('Nebunul se retrage, dar rămâne pe aceeaşi diagonală.

Calul vine pe d2 şi pregăteşte e4.'::text)) #- '{2,move_explanations,12}';
  update opening_lines set variante = v where id = '15cb1e33-b0b8-4282-b77b-d9daf86866f0';
  n := n + 1;

  -- Viena cu fianchetto: g3, varianta 2, cheia 7
  select variante into v from opening_lines where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0';
  if coalesce(v->1->'move_explanations'->>'7', '') <> 'În loc de d6, adversarul scoate calul.

Scoatem calul pe e2.'
     or coalesce(v->1->'move_explanations'->>'8', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Viena cu fianchetto: g3', 2, 7;
  end if;
  v := jsonb_set(v, '{1,move_explanations,7}', to_jsonb('În loc de d6, adversarul scoate calul.

Scoatem calul pe e2, ca să putem împinge pionul f.'::text)) #- '{1,move_explanations,8}';
  update opening_lines set variante = v where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0';
  n := n + 1;

  -- Viena cu fianchetto: g3, varianta 2, cheia 9
  select variante into v from opening_lines where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0';
  if coalesce(v->1->'move_explanations'->>'9', '') <> 'Adversarul apără pionul de pe e5.

Continuăm cu rocada.'
     or coalesce(v->1->'move_explanations'->>'10', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Viena cu fianchetto: g3', 2, 9;
  end if;
  v := jsonb_set(v, '{1,move_explanations,9}', to_jsonb('Adversarul apără pionul de pe e5.

Ne punem regele la adăpost prin rocadă.'::text)) #- '{1,move_explanations,10}';
  update opening_lines set variante = v where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0';
  n := n + 1;

  -- Viena cu fianchetto: g3, varianta 2, cheia 11
  select variante into v from opening_lines where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0';
  if coalesce(v->1->'move_explanations'->>'11', '') <> 'Adversarul atacă calul de pe e2.

Atacăm nebunul cu pionul.'
     or coalesce(v->1->'move_explanations'->>'12', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Viena cu fianchetto: g3', 2, 11;
  end if;
  v := jsonb_set(v, '{1,move_explanations,11}', to_jsonb('Adversarul atacă calul de pe e2.

Atacăm nebunul de pe g4.'::text)) #- '{1,move_explanations,12}';
  update opening_lines set variante = v where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0';
  n := n + 1;

  -- vs Setup Sicilian (c5, Cc6), varianta 2, cheia 5
  select variante into v from opening_lines where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b';
  if coalesce(v->1->'move_explanations'->>'5', '') <> 'Adversarul scoate calul.

Continuăm cu rocada.'
     or coalesce(v->1->'move_explanations'->>'6', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'vs Setup Sicilian (c5, Cc6)', 2, 5;
  end if;
  v := jsonb_set(v, '{1,move_explanations,5}', to_jsonb('Adversarul scoate calul.

Facem rocada şi ne punem regele la adăpost.'::text)) #- '{1,move_explanations,6}';
  update opening_lines set variante = v where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b';
  n := n + 1;

  -- Varianta Dragon (g6), varianta 3, cheia 16
  select variante into v from opening_lines where id = '94b36630-0118-428f-a5fe-eb1db9102b77';
  if coalesce(v->2->'move_explanations'->>'16', '') <> 'Rocada mare a adversarului.

Lovim imediat în centru, înainte să pornească atacul adversarului.'
     or coalesce(v->2->'move_explanations'->>'17', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Varianta Dragon (g6)', 3, 16;
  end if;
  v := jsonb_set(v, '{2,move_explanations,16}', to_jsonb('Adversarul face rocada mare.

Jucăm spargerea din inima Dragonului. Pare că ne dăm centrul, dar în schimb ne deschidem diagonala nebunului de g7 şi coloana c, adică exact drumurile spre regele lui.'::text)) #- '{2,move_explanations,17}';
  update opening_lines set variante = v where id = '94b36630-0118-428f-a5fe-eb1db9102b77';
  n := n + 1;

  -- Varianta Dragon (g6), varianta 3, cheia 18
  select variante into v from opening_lines where id = '94b36630-0118-428f-a5fe-eb1db9102b77';
  if coalesce(v->2->'move_explanations'->>'18', '') <> 'Adversarul schimbă caii.

Luăm înapoi cu pionul b şi întărim pionul de pe d5.'
     or coalesce(v->2->'move_explanations'->>'19', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Varianta Dragon (g6)', 3, 18;
  end if;
  v := jsonb_set(v, '{2,move_explanations,18}', to_jsonb('Albul ne ia calul, ca să scape de apărătorul rupturii şi ca să ne oblige să ne stricăm structura de pioni.

Reluăm cu pionul de pe b7, nu cu cel de pe d7, şi asta e alegerea care încheie deschiderea. Uită-te ce se schimbă: coloana b rămâne fără niciun pion de-al nostru, iar tura de pe a8 ajunge pe b8 dintr-o singură mutare. Regele alb stă pe c1, adică la o coloană distanţă. Pionul mutat pe c6 nu ne strică nimic, ba chiar ne sprijină pionul de d5. În Dragon aşa se socoteşte: nu ne uităm dacă pionii arată frumos, ci dacă ne deschid drumul spre regele advers.'::text)) #- '{2,move_explanations,19}';
  update opening_lines set variante = v where id = '94b36630-0118-428f-a5fe-eb1db9102b77';
  n := n + 1;

  -- Engleză vs Indiană a Regelui, varianta 1, cheia 9
  select variante into v from opening_lines where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450';
  if coalesce(v->0->'move_explanations'->>'9', '') <> 'Adversarul face rocada.

Facem rocada.'
     or coalesce(v->0->'move_explanations'->>'10', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Engleză vs Indiană a Regelui', 1, 9;
  end if;
  v := jsonb_set(v, '{0,move_explanations,9}', to_jsonb('Adversarul face rocada.

Facem şi noi rocada. Acum amândoi regii sunt la adăpost.'::text)) #- '{0,move_explanations,10}';
  update opening_lines set variante = v where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450';
  n := n + 1;

  -- Engleză vs Indiană a Regelui, varianta 3, cheia 9
  select variante into v from opening_lines where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450';
  if coalesce(v->2->'move_explanations'->>'9', '') <> 'Adversarul efectuează rocada.

Continuăm cu rocada.'
     or coalesce(v->2->'move_explanations'->>'10', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Engleză vs Indiană a Regelui', 3, 9;
  end if;
  v := jsonb_set(v, '{2,move_explanations,9}', to_jsonb('Adversarul efectuează rocada.

Facem şi noi rocada. Acum amândoi regii sunt la adăpost.'::text)) #- '{2,move_explanations,10}';
  update opening_lines set variante = v where id = '85f69ee7-ca6e-4c72-be52-4b1885d69450';
  n := n + 1;

  -- Tarrasch (Cf6), varianta 1, cheia 10
  select variante into v from opening_lines where id = '07bb5d3e-c78d-4766-81ba-e05f3d0229a1';
  if coalesce(v->0->'move_explanations'->>'10', '') <> 'Adversarul sprijină pionul de pe d4.

Încă o piesă ţinteşte d4.'
     or coalesce(v->0->'move_explanations'->>'11', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Tarrasch (Cf6)', 1, 10;
  end if;
  v := jsonb_set(v, '{0,move_explanations,10}', to_jsonb('Adversarul sprijină pionul de pe d4.

Mai îndreptăm o piesă spre d4. Adunăm presiune pe punctul pe care vrem să-l dărâmăm.'::text)) #- '{0,move_explanations,11}';
  update opening_lines set variante = v where id = '07bb5d3e-c78d-4766-81ba-e05f3d0229a1';
  n := n + 1;

  -- Atacul cu Patru Pioni: c4, f4, varianta 2, cheia 16
  select variante into v from opening_lines where id = '1c4b08da-030d-4239-b4c3-7cc5f1acad00';
  if coalesce(v->1->'move_explanations'->>'16', '') <> 'Adversarul ia înapoi cu dama.

Facem rocada.'
     or coalesce(v->1->'move_explanations'->>'17', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Atacul cu Patru Pioni: c4, f4', 2, 16;
  end if;
  v := jsonb_set(v, '{1,move_explanations,16}', to_jsonb('Adversarul ia înapoi cu dama.

Continuăm cu rocada.'::text)) #- '{1,move_explanations,17}';
  update opening_lines set variante = v where id = '1c4b08da-030d-4239-b4c3-7cc5f1acad00';
  n := n + 1;

  -- vs Setup Francez (d5, e6), varianta 3, cheia 9
  select variante into v from opening_lines where id = '255b2643-bbd3-4d0b-a894-7fc7f68ca847';
  if coalesce(v->2->'move_explanations'->>'9', '') <> 'Adversarul schimbă pionii.

Luăm înapoi cu calul.'
     or coalesce(v->2->'move_explanations'->>'10', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'vs Setup Francez (d5, e6)', 3, 9;
  end if;
  v := jsonb_set(v, '{2,move_explanations,9}', to_jsonb('Adversarul schimbă pionii.

Luăm înapoi cu calul, care atacă acum calul de pe c6.'::text)) #- '{2,move_explanations,10}';
  update opening_lines set variante = v where id = '255b2643-bbd3-4d0b-a894-7fc7f68ca847';
  n := n + 1;

  -- vs Setup Francez (d5, e6), varianta 3, cheia 11
  select variante into v from opening_lines where id = '255b2643-bbd3-4d0b-a894-7fc7f68ca847';
  if coalesce(v->2->'move_explanations'->>'11', '') <> 'Adversarul atacă calul cu pionul.

Schimbăm calul pe calul de pe c6.'
     or coalesce(v->2->'move_explanations'->>'12', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'vs Setup Francez (d5, e6)', 3, 11;
  end if;
  v := jsonb_set(v, '{2,move_explanations,11}', to_jsonb('Adversarul alungă calul cu pionul.

Schimbăm calul pe calul de pe c6.'::text)) #- '{2,move_explanations,12}';
  update opening_lines set variante = v where id = '255b2643-bbd3-4d0b-a894-7fc7f68ca847';
  n := n + 1;

  -- Varianta Clasică (Nf5), varianta 3, cheia 16
  select variante into v from opening_lines where id = '70abe751-e636-4b73-8388-c6400978633d';
  if coalesce(v->2->'move_explanations'->>'16', '') <> 'Adversarul îşi pune nebunul în faţa celui al nostru.

Schimbăm nebunii.'
     or coalesce(v->2->'move_explanations'->>'17', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Varianta Clasică (Nf5)', 3, 16;
  end if;
  v := jsonb_set(v, '{2,move_explanations,16}', to_jsonb('Adversarul vrea să schimbe nebunii cu Nd3.

Schimbăm! Simplificăm și eliminăm o piesă activă adversă. Obținem o egalitate bună.'::text)) #- '{2,move_explanations,17}';
  update opening_lines set variante = v where id = '70abe751-e636-4b73-8388-c6400978633d';
  n := n + 1;

  -- Varianta Clasică (Nf5), varianta 3, cheia 18
  select variante into v from opening_lines where id = '70abe751-e636-4b73-8388-c6400978633d';
  if coalesce(v->2->'move_explanations'->>'18', '') <> 'Adversarul ia înapoi cu dama.

Deschidem drumul nebunului de pe f8.'
     or coalesce(v->2->'move_explanations'->>'19', '') <> '' then
    raise exception 'Textul s-a schimbat între timp: % varianta % cheia %', 'Varianta Clasică (Nf5)', 3, 18;
  end if;
  v := jsonb_set(v, '{2,move_explanations,18}', to_jsonb('Adversarul recapturează cu dama. Avem o structură solidă şi jucăm de la egal.

Acum putem închide cu ...e6. Nebunul de c8 e deja schimbat, deci pionul ăsta nu mai blochează pe nimeni. Asta e toată diferenţa faţă de Franceză.'::text)) #- '{2,move_explanations,19}';
  update opening_lines set variante = v where id = '70abe751-e636-4b73-8388-c6400978633d';
  n := n + 1;

  -- Linia principală: două fraze greşite, una copiată mai sus în varianta 7.h5.
  update opening_lines set move_explanations = jsonb_set(move_explanations, '{18}',
    to_jsonb(replace(move_explanations->>'18', ', joaca de la egal', ' şi jucăm de la egal')))
  where id = '70abe751-e636-4b73-8388-c6400978633d' and move_explanations->>'18' like '%, joaca de la egal%';
  if not found then raise exception 'Clasică: fraza cu „joaca de la egal” nu mai e acolo'; end if;
  update opening_lines set move_explanations = jsonb_set(move_explanations, '{5}',
    to_jsonb(replace(move_explanations->>'5', 'Adversarul îşi pregăteşte şi el fianchetto-ul.', 'Adversarul îşi face loc pentru nebunul de pe c8.')))
  where id = '0a7ebc6f-331c-419a-98d5-bb5e39efb72b' and move_explanations->>'5' like 'Adversarul îşi pregăteşte şi el fianchetto-ul.%';
  if not found then raise exception 'Setup Sicilian: fraza de la d6 nu mai e acolo'; end if;

  if n <> 27 then raise exception 'Aşteptam 27 texte, am scris %', n; end if;
end $$;
