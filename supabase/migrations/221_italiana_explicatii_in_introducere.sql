-- 221: explicaţia scurtă din introducerea capitolelor de teorie ale Partidei Italiene (2026-12-19).
-- Doar Apărarea celor doi cai avea una (textul utilizatorului, migrarea 135); celelalte cinci
-- se opreau la fraza generată cu procentul. Textele sunt propunerile mele, în stilul lui;
-- le poate schimba oricând. Nu repetă „Deschidem cu e4”, care e deja la prima mutare.
-- Se completează doar unde câmpul e încă gol.

do $$
declare
  v_curs uuid;
  v_n integer;
begin
  select id into v_curs from public.courses where slug = 'italian-game';
  if v_curs is null then raise exception 'cursul italian-game lipseşte'; end if;

  update public.opening_lines set intro_extra =
    'Vom explora planul cel mai direct: pregătim d4 cu c3 şi construim un centru de pioni pe e4 şi d4, care împinge piesele adversarului înapoi.'
   where course_id = v_curs and variation_code = 'A' and intro_extra is null;
  get diagnostics v_n = row_count;
  if v_n <> 1 then raise exception 'Giuoco Piano: % rânduri', v_n; end if;

  update public.opening_lines set intro_extra =
    'Vom vedea ce se întâmplă când adversarul răspunde la 4.c3 cu d6, în loc să scoată calul pe f6. Planul nostru rămâne acelaşi: împingem pionul pe d4 şi luăm centrul.'
   where course_id = v_curs and variation_code = 'A2' and intro_extra is null;
  get diagnostics v_n = row_count;
  if v_n <> 1 then raise exception 'Giuoco Piano cu 4…d6: % rânduri', v_n; end if;

  update public.opening_lines set intro_extra =
    'Aici alegem varianta lentă: împingem pionul doar până pe d3 şi nu deschidem jocul devreme. Ne dezvoltăm piesele în linişte, ducem calul de pe b1 prin d2 spre f1, iar lupta adevărată începe în jocul de mijloc.'
   where course_id = v_curs and variation_code = 'D' and intro_extra is null;
  get diagnostics v_n = row_count;
  if v_n <> 1 then raise exception 'Giuoco Pianissimo: % rânduri', v_n; end if;

  update public.opening_lines set intro_extra =
    'Este un gambit: sacrificăm pionul b cu 4.b4. Dacă adversarul îl ia, câştigăm timp alungând nebunul cu c3, apoi construim cu d4 un centru puternic, cu piesele dezvoltate înaintea lui.'
   where course_id = v_curs and variation_code = 'E' and intro_extra is null;
  get diagnostics v_n = row_count;
  if v_n <> 1 then raise exception 'Gambitul Evans: % rânduri', v_n; end if;

  update public.opening_lines set intro_extra =
    'Adversarul alege mutarea prudentă 3…Ne7, care evită luptele ascuţite. Răspundem la fel de liniştit, cu d3 şi c3, şi ne pregătim pentru un joc de mijloc lung.'
   where course_id = v_curs and variation_code = 'C' and intro_extra is null;
  get diagnostics v_n = row_count;
  if v_n <> 1 then raise exception 'Apărarea Ungară: % rânduri', v_n; end if;
end;
$$;
