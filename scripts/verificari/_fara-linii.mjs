// Temporar (2026-12-14): scoate linia de dialog „—” din tot conţinutul cursurilor şi scrie migrarea.
//   node scripts/verificari/_fara-linii.mjs <migrare.sql> <raport.json>
import { readFileSync, writeFileSync } from 'node:fs'

const env = Object.fromEntries(
  readFileSync('.env', 'utf8').split(/\r?\n/).filter(l => l.includes('='))
    .map(l => [l.slice(0, l.indexOf('=')).trim(), l.slice(l.indexOf('=') + 1).trim()]),
)
const H = { apikey: env.VITE_SUPABASE_ANON_KEY }
const TABELE = ['courses', 'lessons', 'opening_lines', 'middlegame_plans', 'opening_traps']
/** Chei care ţin titluri: acolo linia devine „: ”, nu punct. */
const TITLURI = new Set(['title', 'variation_name', 'nume', 'titlu', 'name', 'label', 'numeVarianta'])

const MUTARE = /^(O-O-O|O-O|[RDTNC]?[a-h]?[1-8]?x?[a-h][1-8](=[DTNC])?)[+#]?[!?]{0,2}\s*—\s*/
/** Notaţie, câmp, cifră: după ele nu se pune majusculă („e4”, „a6”, „1.e4”). */
const NOTATIE = /^(O-O|[RDTNC]?[a-h]?[1-8]?x?[a-h][1-8]|\d)/
const LITERA = /[a-zăâîşșţțA-ZĂÂÎŞȘŢȚ]/

/** Prima literă de la poziţia `i` încolo (sărind spaţii, ghilimele şi etichete HTML) se face mare. */
function majusculaDeLa(s, i) {
  let j = i
  while (j < s.length) {
    if (s[j] === '<') { const k = s.indexOf('>', j); if (k < 0) break; j = k + 1; continue }
    if (/[\s„"(«]/.test(s[j])) { j++; continue }
    break
  }
  if (j >= s.length || NOTATIE.test(s.slice(j)) || !LITERA.test(s[j])) return s
  return s.slice(0, j) + s[j].toLocaleUpperCase('ro') + s.slice(j + 1)
}

function proza(text) {
  let s = text
  // 1. Mutarea de la început: „Nxb4 — iei nebunul” → „Iei nebunul”.
  const lead = s.match(/^\s*/)[0]
  if (MUTARE.test(s.trim())) s = lead + majusculaDeLa(s.trim().replace(MUTARE, ''), 0)
  // 2. Perechi care încadrează o paranteză în aceeaşi propoziţie.
  s = s.replace(/\s—\s([^—.!?]{1,90}?)\s—(,?)\s?(?=(\S+))/g, (_, inner, virgula, urm) => {
    const cuParanteza = inner.includes(',') || NOTATIE.test(inner)
    // „(…) dar”: înaintea lui dar/iar/însă/ci se pune virgulă.
    const vrg = virgula || /^(dar|iar|însă|ci)$/.test(urm) ? ',' : ''
    return cuParanteza ? ` (${inner})${vrg} ` : `, ${inner}, `
  })
  // 3. Restul: punct şi propoziţie nouă.
  let out = ''
  let rest = s
  for (;;) {
    const m = rest.match(/\s*—\s*/)
    if (!m) { out += rest; break }
    let inainte = (out + rest.slice(0, m.index)).replace(/\s+$/, '')
    const dupa = rest.slice(m.index + m[0].length)
    if (dupa.trim() === '') { out = inainte; rest = ''; continue }
    if (/[.!?]$/.test(inainte)) inainte += ' '
    else if (/[,;:]$/.test(inainte)) inainte = inainte.slice(0, -1) + '. '
    else if (inainte === '' || /[(>„]$/.test(inainte)) inainte += ''
    else inainte += '. '
    const cap = majusculaDeLa(dupa, 0)
    out = inainte
    rest = cap
  }
  return out.replace(/ {2,}/g, ' ').replace(/ ,/g, ',')
}

function titlu(text) {
  return text.replace(/\s*—\s*/g, ': ').replace(/:\s*$/, '')
}

function transforma(v, cheie = '') {
  if (typeof v === 'string') return v.includes('—') ? (TITLURI.has(cheie) ? titlu(v) : proza(v)) : v
  if (Array.isArray(v)) return v.map(x => transforma(x, cheie))
  if (v && typeof v === 'object') return Object.fromEntries(Object.entries(v).map(([k, x]) => [k, transforma(x, k)]))
  return v
}

// Tipul coloanei din valoare: obiect/listă = jsonb, şir = text (în tabelele de curs nu există liste de text).
const tipuri = () => new Proxy({}, { get: () => null })

const sql = [
  '-- ============================================================',
  '-- 157 · Fără linia de dialog („—”) în conţinutul cursurilor',
  '--',
  '-- Cerut pe 2026-12-14: linia se înlocuieşte cu punct, iar propoziţia nouă începe',
  '-- cu literă mare. Explicaţiile care începeau cu mutarea („Nxb4 — iei nebunul de pe',
  '-- b4.”) devin propoziţii („Iei nebunul de pe b4.”): mutarea se vede pe tablă.',
  '-- Perechile care încadrau o paranteză devin virgule sau paranteze; în titluri,',
  '-- linia devine „: ”. Generat cu scripts/verificari/_fara-linii.mjs din baza reală.',
  '-- ============================================================',
  '',
]
const raport = { randuri: 0, texte: 0, exemple: [] }
for (const t of TABELE) {
  const tip = tipuri(t)
  const randuri = await (await fetch(`${env.VITE_SUPABASE_URL}/rest/v1/${t}?select=*&limit=5000`, { headers: H })).json()
  for (const r of randuri) {
    const set = []
    for (const [col, val] of Object.entries(r)) {
      if (val == null || col === 'id') continue
      const nou = transforma(val, col)
      if (JSON.stringify(nou) === JSON.stringify(val)) continue
      ;(function numara(a, b) {
        if (typeof a === 'string') { if (a !== b) { raport.texte++; raport.exemple.push([a, b]) } }
        else if (a && typeof a === 'object') for (const k of Object.keys(a)) numara(a[k], b[k])
      })(val, nou)
      const f = typeof val === 'string' ? 'text' : 'jsonb'
      if (f === 'jsonb' || f === 'json') set.push(`${col} = $c157$${JSON.stringify(nou)}$c157$::${f}`)
      else if (f === 'text' || f === 'character varying') set.push(`${col} = $c157$${nou}$c157$`)
      else if (f === 'text[]') set.push(`${col} = array[${nou.map(x => `$c157$${x}$c157$`).join(',')}]::text[]`)
      else throw new Error(`${t}.${col}: tip necunoscut ${f}`)
    }
    if (set.length) { raport.randuri++; sql.push(`update public.${t} set ${set.join(', ')} where id = '${r.id}';`) }
  }
}
sql.push('', '-- Dovada: nicio linie de dialog rămasă în tabelele de curs.')
sql.push(`do $$ declare n int; begin
  select (select count(*) from public.courses where (to_jsonb(courses.*) - 'id')::text like '%—%')
       + (select count(*) from public.lessons where (to_jsonb(lessons.*) - 'id')::text like '%—%')
       + (select count(*) from public.opening_lines where (to_jsonb(opening_lines.*) - 'id')::text like '%—%')
       + (select count(*) from public.middlegame_plans where (to_jsonb(middlegame_plans.*) - 'id')::text like '%—%')
       + (select count(*) from public.opening_traps where (to_jsonb(opening_traps.*) - 'id')::text like '%—%') into n;
  if n > 0 then raise exception '157: au rămas % rânduri cu linie de dialog', n; end if;
end $$;`)
writeFileSync(process.argv[2], sql.join('\n') + '\n')
writeFileSync(process.argv[3], JSON.stringify(raport, null, 1))
console.log(`rânduri: ${raport.randuri}, texte schimbate: ${raport.texte}`)
