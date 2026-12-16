-- Aceeaşi poziţie, acelaşi răspuns al nostru (cerut pe 2026-12-17).
--
-- Viena cu fianchetto: după 5…Cf6/5…d6, linia principală juca 6.d3, iar varianta
-- 4…Cf6 juca 6.O-O. Stockfish (adâncime 24): 6.O-O +0,24, 6.d3 −0,03. Linia
-- principală trece la 6.O-O O-O 7.d3 şi ajunge după mutarea 7 exact la poziţia de
-- dinainte (7.d3 rămâne bună, +0,18), aşa că restul liniei şi continuarea nu se schimbă.
--
-- Colle vs Indian: după 5…O-O/5…d6, linia principală juca 6.Cbd2, iar varianta
-- 4…d6 juca 6.c3. Stockfish le dă practic la fel (+0,12 şi +0,23); rămâne Cbd2,
-- mutarea Colle-ului. Cu ea, varianta 4…d6 ar fi linia principală în altă ordine,
-- deci se scoate (regula variantelor dublate), cu o frază în linia principală.
do $$
declare v jsonb; n int;
begin
  -- Viena
  update opening_lines set
    moves_uci = replace(moves_uci, 'g1e2 g8f6 d2d3 e8g8 e1g1', 'g1e2 g8f6 e1g1 e8g8 d2d3'),
    move_explanations = move_explanations
      || jsonb_build_object('9', E'Adversarul îşi termină dezvoltarea.\n\nNe punem regele la adăpost prin rocadă.')
      || jsonb_build_object('11', E'Adversarul face şi el rocada.\n\nUn pas mic, care ne apără pionul de e4 şi ne deschide nebunul de pe c1.')
  where id = '96f1dfe8-f215-4a8a-8f60-bf7eade644e0'
    and moves_uci like 'e2e4 e7e5 b1c3 b8c6 g2g3 f8c5 f1g2 d7d6 g1e2 g8f6 d2d3 e8g8 e1g1 %'
    and move_explanations->>'9' = E'Adversarul îşi termină dezvoltarea.\n\nUn pas mic, care ne aperă pionul de e4 şi ne deschide nebunul de pe c1.'
    and move_explanations->>'11' = E'Adversarul efectuează rocada.\n\nFacem şi noi rocada. Acum amândoi regii sunt la adăpost.';
  if not found then raise exception 'Viena: linia principală s-a schimbat între timp'; end if;

  -- Colle
  select variante into v from opening_lines where id = 'cb9a5ea6-d2c3-4dc8-acaa-4e2b7b9c9ef9';
  n := jsonb_array_length(v);
  select v - (o - 1)::int into v from jsonb_array_elements(v) with ordinality e(x, o)
    where x->>'nume' = 'Dacă adversarul joacă 4…d6';
  if jsonb_array_length(v) <> n - 1 then raise exception 'Colle: varianta 4…d6 nu e acolo'; end if;
  update opening_lines set
    variante = v,
    move_explanations = jsonb_set(move_explanations, '{9}', to_jsonb(
      E'Adversarul pregăteşte e5. Aceeaşi poziţie apare şi dacă joacă întâi d6 şi abia apoi face rocada.\n\nCalul iese, sprijinind e4.'::text))
  where id = 'cb9a5ea6-d2c3-4dc8-acaa-4e2b7b9c9ef9'
    and studii is null
    and move_explanations->>'9' = E'Adversarul pregăteşte e5.\n\nCalul iese, sprijinind e4.';
  if not found then raise exception 'Colle: textul de la 5…d6 s-a schimbat între timp'; end if;
end $$;
