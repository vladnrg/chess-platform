-- 195: Giuoco Piano, varianta 10…Rf8 (v20), cu textele utilizatorului din 10…Re8 (v19).
--  * 11…De7 / 12.Dxe7+ (cheia 21): textul început în editor („Acceptam ofer”, salvat neterminat),
--    completat cu a doua frază de la 10…Re8. Poziţia diferă (aici 11.Dxb4 dă şah), deci
--    prima frază rămâne a lui, cea despre şah.
--  * 12…Rxe7 / 13.O-O (cheia 23): aceeaşi poziţie pe tablă ca în 10…Re8 (regele vine pe e7
--    de pe f8, nu de pe e8): textul de acolo, cum îl preia de acum editorul.
do $$
declare
  g constant uuid := '6934b8f5-a458-41d5-962e-8d6d7325a503';
  v19 jsonb;
  v20 jsonb;
begin
  select variante->18->'move_explanations', variante->19->'move_explanations' into v19, v20 from public.opening_lines where id = g;
  if v20->>'21' is distinct from E'Adversarul acoperă şahul cu dama şi ne propune schimbul.\n\nAcceptam ofer' then
    raise exception '195: textul de la 11…De7 din 10…Rf8 s-a schimbat între timp: %', v20->>'21';
  end if;
  if v20->>'23' is distinct from E'Regele ia înapoi.\n\nFacem rocada.' or v19->>'23' is null then
    raise exception '195: textele de la 12…Rxe7 nu mai sunt cele aşteptate';
  end if;

  update public.opening_lines
     set variante = jsonb_set(variante, '{19,move_explanations}',
           (variante->19->'move_explanations')
             || jsonb_build_object('21', E'Adversarul acoperă şahul cu dama şi ne propune schimbul.\n\nVom accepta, forţând regele să se mute din nou.',
                                   '23', v19->>'23'))
   where id = g;
end $$;
