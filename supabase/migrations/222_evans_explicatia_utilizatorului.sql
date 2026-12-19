-- 222: introducerea Gambitului Evans primeşte textul utilizatorului (2026-12-19), în locul
-- propunerii din 221. S-au adăugat doar diacriticele.
do $$
declare v_n integer;
begin
  update public.opening_lines l set intro_extra =
    'Planul implică sacrificarea pionului b cu 4.b4 ca să câştigăm un centru puternic şi o dezvoltare rapidă a pieselor.'
    from public.courses c
   where c.id = l.course_id and c.slug = 'italian-game' and l.variation_code = 'E'
     and l.intro_extra like 'Este un gambit: sacrificăm pionul b%';
  get diagnostics v_n = row_count;
  if v_n <> 1 then raise exception 'Gambitul Evans: % rânduri', v_n; end if;
end;
$$;
