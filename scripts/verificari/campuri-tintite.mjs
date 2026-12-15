/**
 * Câmpurile ţintite sau puse sub presiune se văd pe tablă (regula 1 a culorilor,
 * 2026-11-23; lărgită pe 2026-12-15 la tot ce e „sub presiune”).
 *
 * Citeşte toate textele cursurilor din baza reală (explicaţiile mutărilor,
 * comentariile şi finalurile: linii, variante, jocul de mijloc, capcane) şi
 * caută câmpurile numite după „ţinteşte / ţintesc / ţintind / vizează / presiune
 * pe” sau lângă „sub presiune”. Câmpul cu o piesă pe el trebuie să fie roz
 * (`move_marks[p].squares`); cel gol e de fapt controlat, deci albastru
 * (`move_marks[p].control`). p = semi-mutarea ta la care apare textul; la
 * final, `move_marks.final`.
 *
 *   node scripts/verificari/campuri-tintite.mjs [propuneri.json]
 *
 * Cu un fişier, scrie acolo propunerile, ca bază pentru o migrare (vezi 167).
 */
import { readFileSync, writeFileSync } from 'node:fs'
import { Chess } from 'chess.js'

const env = Object.fromEntries(
  readFileSync('.env', 'utf8').split(/\r?\n/).filter(l => l.includes('=')).map(l => [l.slice(0, l.indexOf('=')).trim(), l.slice(l.indexOf('=') + 1).trim()]),
)
const h = { apikey: env.VITE_SUPABASE_ANON_KEY }
const get = async q => (await fetch(`${env.VITE_SUPABASE_URL}/rest/v1/${q}`, { headers: h })).json()

const cursuri = await get('courses?select=id,slug')
const linii = await get('opening_lines?select=id,course_id,variation_name,user_color,moves_uci,move_explanations,move_comments,move_marks,final_text,variante&limit=5000')
const planuri = await get('middlegame_plans?select=id,opening_line_id,moves_uci,move_explanations,move_comments,move_marks,final_text&limit=5000')
const capcane = await get('opening_traps?select=id,course_id,opening_line_id,title,victim,moves_uci,move_explanations,move_marks&limit=5000')
const cursDe = Object.fromEntries(cursuri.map(c => [c.id, c.slug]))
const linieDe = Object.fromEntries(linii.map(l => [l.id, l]))

const NL = '(?<![\\p{L}])'
const SF = '(?![\\p{L}\\d])'
// „ţintea” (trecut) lipseşte intenţionat: piesa care ţintea nu mai e acolo.
const VERB = new RegExp(`${NL}(?:ţinteşte|ţintesc|ţintind|ţintim|ţinteşti|ținteşte|țintește|vizează|vizezi|presiune pe|presiune asupra)${SF}`, 'gu')
const SUB = new RegExp(`${NL}sub presiune${SF}`, 'gu')
const CAMP = new RegExp(`${NL}([a-h][1-8])${SF}`, 'gu')
// Unde se termină ce e ţintit: capătul propoziţiei, o virgulă care nu continuă
// lista („d4, şi b2” continuă) sau un „şi” urmat de alt verb („şi păzeşte d5”).
const CAPAT = /[.;:!?]|,(?!\s*şi\s+(?:pe\s+)?[a-h][1-8](?![\p{L}\d]))|\sşi\s+(?!(?:pe|ea|el|pionul|pionii|calul|nebunul|tura|dama|regele)\s|[a-h][1-8](?![\p{L}\d]))/u
const NUMAI_PRIMUL = new RegExp(`^\\s*(?:calul|nebunul|tura|dama|regele|pionul)\\s+de\\s+pe\\s+([a-h][1-8])${SF}`, 'u')

/** Câmpurile pe care textul le spune ţintite. */
function campuri(text) {
  const gasite = new Set()
  for (const m of text.matchAll(VERB)) {
    const rest = text.slice(m.index + m[0].length).split(CAPAT)[0]
    // „ţinteşte calul de pe f3, cel care apără pionul de d4”: doar f3.
    const piesa = rest.match(NUMAI_PRIMUL)
    if (piesa) { gasite.add(piesa[1]); continue }
    for (const c of rest.slice(0, 60).matchAll(CAMP)) gasite.add(c[1])
  }
  for (const m of text.matchAll(SUB)) {
    const dupa = text.slice(m.index + m[0].length)
    const piesa = dupa.match(NUMAI_PRIMUL)
    if (piesa) { gasite.add(piesa[1]); continue } // „pune sub presiune calul de pe d4”
    // „pune d4 sub presiune”, „pune pionul de pe e5 sub presiune”: cel mai apropiat câmp dinainte.
    const inainte = (text.slice(0, m.index).split(/[.;:!?,]/u).pop() ?? '').slice(-40)
    const toate = [...inainte.matchAll(CAMP)]
    if (toate.length) gasite.add(toate.at(-1)[1])
  }
  return [...gasite]
}

const eAMea = (ply, culoare) => (ply % 2 === 0) === (culoare === 'white')

/** Ce stă pe câmp după primele n semi-mutări. */
function ocupat(mutari, n, camp) {
  const tabla = new Chess()
  for (const u of mutari.slice(0, n)) tabla.move({ from: u.slice(0, 2), to: u.slice(2, 4), promotion: u[4] })
  return !!tabla.get(camp)
}

const rez = []
/**
 * Un câmp cu o piesă pe el se vrea roz (`squares`); un câmp gol pe care îl
 * ţinteşte o piesă e de fapt controlat, deci merge la `control` (albastru).
 */
function verifica({ curs, unde, tabel, id, index, culoare, explicatii, comentarii, finalText, marcaje, mutari, decalaj = 0 }) {
  const lipsuri = (text, cheie, n) => {
    const roz = [], control = []
    const m = marcaje?.[cheie] ?? {}
    for (const c of campuri(text)) {
      if ((m.squares ?? []).includes(c) || (m.control ?? []).includes(c)) continue
      ;(ocupat(mutari, n, c) ? roz : control).push(c)
    }
    if (roz.length || control.length) rez.push({ curs, unde, tabel, id, index, cheie, roz, control, text })
  }
  const surse = [...Object.entries(explicatii ?? {}), ...Object.entries(comentarii ?? {})]
  for (const [k, text] of surse) {
    if (typeof text !== 'string') continue
    const ply = Number(k)
    // Textul adversarului apare înaintea mutării tale de după.
    const p = eAMea(ply + decalaj, culoare) ? ply : ply + 1
    lipsuri(text, String(p), p + decalaj + 1)
  }
  if (finalText) lipsuri(finalText, 'final', mutari.length)
}

const mutariDin = s => (s ?? '').split(' ').filter(Boolean)
for (const l of linii) {
  const curs = cursDe[l.course_id]
  const plan = planuri.find(p => p.opening_line_id === l.id)
  const baza = mutariDin(l.moves_uci)
  verifica({ curs, unde: l.variation_name, tabel: 'opening_lines', id: l.id, culoare: l.user_color, explicatii: l.move_explanations, comentarii: l.move_comments, finalText: plan?.final_text ? null : l.final_text, marcaje: l.move_marks, mutari: baza })
  if (plan) {
    verifica({ curs, unde: `${l.variation_name} (continuare)`, tabel: 'middlegame_plans', id: plan.id, culoare: l.user_color, explicatii: plan.move_explanations, comentarii: plan.move_comments, finalText: plan.final_text, marcaje: plan.move_marks, mutari: [...baza, ...mutariDin(plan.moves_uci)], decalaj: baza.length })
  }
  for (const [i, v] of (l.variante ?? []).entries()) {
    verifica({ curs, unde: `${l.variation_name} / ${v.nume}`, tabel: 'opening_lines.variante', id: l.id, index: i, culoare: l.user_color, explicatii: v.move_explanations, comentarii: v.move_comments, finalText: v.final_text, marcaje: v.move_marks, mutari: mutariDin(v.moves_uci) })
  }
}
for (const t of capcane) {
  const l = linieDe[t.opening_line_id]
  if (!l) continue
  // Capcana se joacă din partea victimei sau a celui care o întinde (trainer-line.ts).
  const culoare = t.victim === 'ours' ? (l.user_color === 'white' ? 'black' : 'white') : l.user_color
  verifica({ curs: cursDe[t.course_id], unde: `capcana ${t.title}`, tabel: 'opening_traps', id: t.id, culoare, explicatii: t.move_explanations, marcaje: t.move_marks, mutari: mutariDin(t.moves_uci) })
}

if (process.argv[2]) writeFileSync(process.argv[2], JSON.stringify(rez, null, 1))
if (rez.length === 0) {
  console.log('Toate câmpurile ţintite sau puse sub presiune sunt marcate pe tablă. ✓')
} else {
  console.log(`${rez.length} texte numesc câmpuri ţintite nemarcate pe tablă:`)
  for (const r of rez) console.log(`  ${r.curs} · ${r.unde} [${r.cheie}] roz: ${r.roz.join(', ') || '-'}; control: ${r.control.join(', ') || '-'}. ${r.text.slice(0, 90)}`)
  process.exitCode = 1
}
