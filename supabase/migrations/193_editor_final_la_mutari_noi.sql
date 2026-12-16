-- 193: când mutările unei variante se schimbă în editor, finalul vechi (textul,
-- săgeţile şi marcajele lui) se şterge: descria poziţia de la capătul vechi.
-- Cerut de utilizator pe 2026-12-16, după ce varianta 10…Re8 din Giuoco Piano
-- a rămas, prelungită, cu finalul poziţiei de dinainte.

create or replace function public.editor_mutari(p_linie uuid, p_varianta int, p_mutari text)
returns void language plpgsql security definer set search_path = public as $$
declare
  m text := btrim(regexp_replace(coalesce(p_mutari, ''), '\s+', ' ', 'g'));
  lung int;
  deschidere text;
  n0 int;
  plan_id uuid;
  plan_vechi text;
  rest text;
  vechi text;
  i int := p_varianta - 1;
begin
  if not public.este_editor() then raise exception 'Doar editorii pot modifica mutările cursurilor'; end if;
  if m !~ '^[a-h][1-8][a-h][1-8][qrbn]?( [a-h][1-8][a-h][1-8][qrbn]?)*$' then raise exception 'Mutări scrise greşit'; end if;
  lung := array_length(string_to_array(m, ' '), 1);

  if p_varianta > 0 then
    select btrim(variante->i->>'moves_uci') into vechi from public.opening_lines where id = p_linie;
    update public.opening_lines
       set variante = jsonb_set(variante, array[i::text],
             case when vechi is distinct from m
                  -- Capăt nou: finalul de la capătul vechi pleacă.
                  then (variante->i) - 'final_text' - 'final_arrows'
                         || jsonb_build_object('move_marks', public.editor_taie_chei(variante->i->'move_marks', lung) - 'final')
                  else (variante->i)
                         || jsonb_build_object('move_marks', public.editor_taie_chei(variante->i->'move_marks', lung))
             end
             || jsonb_build_object('moves_uci', m,
                                   'move_explanations', public.editor_taie_chei(variante->i->'move_explanations', lung)))
     where id = p_linie and jsonb_array_length(coalesce(variante, '[]'::jsonb)) > i;
    if not found then raise exception 'Varianta % nu există în capitolul acesta', p_varianta; end if;
    return;
  end if;

  select btrim(moves_uci) into deschidere from public.opening_lines where id = p_linie;
  if deschidere is null then raise exception 'Capitolul nu există'; end if;
  n0 := array_length(string_to_array(deschidere, ' '), 1);
  select id, btrim(coalesce(moves_uci, '')) into plan_id, plan_vechi from public.middlegame_plans where opening_line_id = p_linie;

  if plan_id is null then
    update public.opening_lines
       set moves_uci = m,
           move_explanations = public.editor_taie_chei(move_explanations, lung),
           move_marks = public.editor_taie_chei(move_marks, lung) - case when deschidere <> m then 'final' else '' end,
           final_text = case when deschidere <> m then null else final_text end,
           final_arrows = case when deschidere <> m then null else final_arrows end
     where id = p_linie;
    return;
  end if;

  -- Cu continuare: deschiderea rămâne aceeaşi, se schimbă doar ce vine după ea.
  if lung < n0 or array_to_string((string_to_array(m, ' '))[1:n0], ' ') <> deschidere then
    raise exception 'În linia principală se schimbă doar mutările de după deschidere (primele % rămân)', n0;
  end if;
  rest := nullif(array_to_string((string_to_array(m, ' '))[n0 + 1:lung], ' '), '');
  update public.middlegame_plans
     set moves_uci = rest,
         move_explanations = public.editor_taie_chei(move_explanations, lung - n0),
         move_marks = public.editor_taie_chei(move_marks, lung - n0) - case when coalesce(rest, '') <> plan_vechi then 'final' else '' end,
         final_text = case when coalesce(rest, '') <> plan_vechi then null else final_text end,
         final_arrows = case when coalesce(rest, '') <> plan_vechi then null else final_arrows end
   where id = plan_id;
end $$;

revoke all on function public.editor_mutari(uuid, int, text) from public, anon;
grant execute on function public.editor_mutari(uuid, int, text) to authenticated;

-- Varianta 10…Re8 (Giuoco Piano, v19): prelungită până la 19.Tc1, dar cu finalul
-- de la capătul vechi („Calul de pe e4 e legat de regele de pe e7…”, săgeţi b1-d2, b1-c3).
do $$
declare
  t text;
begin
  select variante->18->>'final_text' into t from public.opening_lines where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
  if t is null or t not like 'Damele au dispărut%' then
    raise exception '193: finalul variantei 10…Re8 nu mai e cel aşteptat (%)', t;
  end if;
  update public.opening_lines
     set variante = jsonb_set(variante, '{18}',
           (variante->18) - 'final_text' - 'final_arrows'
             || jsonb_build_object('move_marks', coalesce(variante->18->'move_marks', '{}'::jsonb) - 'final'))
   where id = '6934b8f5-a458-41d5-962e-8d6d7325a503';
end $$;
