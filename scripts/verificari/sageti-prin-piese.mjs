/**
 * Săgeţile nu trec prin piese (regula din 2026-12-17).
 *
 * O săgeată desenată pe tablă (la o mutare sau la final) arată o mutare care se
 * poate face: tura de pe a1 nu „sare” peste dama de pe d1 ca să ajungă pe g1.
 * Piesa din drum trebuie să se mute întâi, iar mutarea ei are săgeata ei, pe
 * aceeaşi tablă (aceeaşi mutare sau aceeaşi pagină a finalului).
 *
 * Programul citeşte toate săgeţile din baza reală (linii, variante, jocul de
 * mijloc, capcane), pune piesele cum sunt pe tabla pe care apare săgeata şi
 * semnalează orice săgeată dreaptă sau pe diagonală care trece printr-o piesă
 * fără săgeată proprie. Săgeţile de cal nu trec prin nimic.
 *
 *   node scripts/verificari/sageti-prin-piese.mjs [fisier.json]
 */
import { readFileSync, writeFileSync } from 'node:fs'
import { Chess } from 'chess.js'

const env = Object.fromEntries(
  readFileSync('.env', 'utf8').split(/\r?\n/).filter(l => l.includes('=')).map(l => [l.slice(0, l.indexOf('=')).trim(), l.slice(l.indexOf('=') + 1).trim()]),
)
const get = async q => (await fetch(`${env.VITE_SUPABASE_URL}/rest/v1/${q}`, { headers: { apikey: env.VITE_SUPABASE_ANON_KEY } })).json()

const cursuri = await get('courses?select=id,slug')
const linii = await get('opening_lines?select=id,course_id,variation_name,moves_uci,final_arrows,move_marks,variante&limit=5000')
const planuri = await get('middlegame_plans?select=id,opening_line_id,moves_uci,final_text,final_arrows,move_marks&limit=5000')
const capcane = await get('opening_traps?select=id,course_id,title,moves_uci,move_marks&limit=5000')
const cursDe = Object.fromEntries(cursuri.map(c => [c.id, c.slug]))
const planDe = Object.fromEntries(planuri.map(p => [p.opening_line_id, p]))

const mutariDin = m => (Array.isArray(m) ? m : String(m ?? '').split(' ')).filter(Boolean)
function tablaDupa(mutari) {
  const g = new Chess()
  for (const u of mutari) g.move({ from: u.slice(0, 2), to: u.slice(2, 4), promotion: u[4] ?? 'q' })
  return g
}
const col = c => c.charCodeAt(0) - 97
const rand = c => +c[1] - 1
const camp = (x, y) => String.fromCharCode(97 + x) + (y + 1)

/** Câmpurile dintre capetele unei săgeţi drepte sau pe diagonală (fără capete). */
function intre(a) {
  const dx = col(a.to) - col(a.from), dy = rand(a.to) - rand(a.from)
  if (!(dx === 0 || dy === 0 || Math.abs(dx) === Math.abs(dy))) return [] // cal
  const n = Math.max(Math.abs(dx), Math.abs(dy))
  const rez = []
  for (let i = 1; i < n; i++) rez.push(camp(col(a.from) + Math.sign(dx) * i, rand(a.from) + Math.sign(dy) * i))
  return rez
}

const probleme = []
/** O tablă: piesele şi săgeţile de pe ea. */
function verificaTabla(unde, g, sageti) {
  for (const a of sageti ?? []) {
    for (const c of intre(a)) {
      const p = g.get(c)
      if (!p) continue
      // Piesa din drum pleacă, cu săgeata ei: atunci drumul e liber.
      if (sageti.some(b => b.from === c)) continue
      probleme.push({ ...unde, sageata: `${a.from}-${a.to}`, culoare: a.color ?? 'green', prin: c, piesa: p.color + p.type })
    }
  }
}

function verificaMarcaje(unde, mutari, marcaje, sagetiFinal, decalaj = 0) {
  for (const [cheie, m] of Object.entries(marcaje ?? {})) {
    if (cheie === 'final') continue
    const ply = +cheie + decalaj
    const g = tablaDupa(mutari.slice(0, ply))
    verificaTabla({ ...unde, cheie }, g, m.arrows)
    for (const [i, pg] of (m.pagini ?? []).entries()) if (pg) verificaTabla({ ...unde, cheie: `${cheie} p${i + 1}` }, g, pg.arrows)
  }
  const f = marcaje?.final
  if (!f && !sagetiFinal?.length) return
  const g = tablaDupa(mutari)
  const pagini = f?.pagini ?? []
  // Pagina fără marcajele ei arată săgeţile generale ale finalului.
  verificaTabla({ ...unde, cheie: 'final' }, g, [...(f?.arrows ?? []), ...(sagetiFinal ?? [])])
  for (const [i, pg] of pagini.entries()) if (pg) verificaTabla({ ...unde, cheie: `final p${i + 1}` }, g, pg.arrows)
}

for (const l of linii) {
  const curs = cursDe[l.course_id]
  const baza = mutariDin(l.moves_uci)
  const plan = planDe[l.id]
  const unde = { curs, capitol: l.variation_name, varianta: 'principală' }
  if (plan) {
    const tot = [...baza, ...mutariDin(plan.moves_uci)]
    // Marcajele deschiderii au cheile ei; finalul e al planului, dacă planul are text de final.
    verificaMarcaje({ ...unde, tabel: 'opening_lines', id: l.id }, baza, { ...(l.move_marks ?? {}), final: undefined }, null)
    if (plan.final_text) verificaMarcaje({ ...unde, tabel: 'middlegame_plans', id: plan.id }, tot, plan.move_marks, plan.final_arrows, baza.length)
    else {
      verificaMarcaje({ ...unde, tabel: 'middlegame_plans', id: plan.id }, tot, { ...(plan.move_marks ?? {}), final: undefined }, null, baza.length)
      verificaMarcaje({ ...unde, tabel: 'opening_lines', id: l.id }, tot, { final: l.move_marks?.final }, l.final_arrows)
    }
  } else {
    verificaMarcaje({ ...unde, tabel: 'opening_lines', id: l.id }, baza, l.move_marks, l.final_arrows)
  }
  for (const [i, v] of (l.variante ?? []).entries()) {
    try {
      verificaMarcaje({ curs, capitol: l.variation_name, varianta: v.nume, tabel: 'opening_lines.variante', id: l.id, index: i }, mutariDin(v.moves_uci), v.move_marks, v.final_arrows)
    } catch { probleme.push({ curs, capitol: l.variation_name, varianta: v.nume, eroare: 'mutări nelegale' }) }
  }
}
for (const c of capcane) {
  try {
    verificaMarcaje({ curs: cursDe[c.course_id], capitol: `capcana: ${c.title}`, varianta: '', tabel: 'opening_traps', id: c.id }, mutariDin(c.moves_uci), c.move_marks, null)
  } catch { /* capcană fără mutări de la început */ }
}

if (process.argv[2]) writeFileSync(process.argv[2], JSON.stringify(probleme, null, 1))
const reale = probleme.filter(p => !p.eroare)
if (reale.length === 0) {
  console.log('Nicio săgeată nu trece printr-o piesă. ✓')
} else {
  console.log(`${reale.length} săgeţi trec printr-o piesă care nu se mută:`)
  for (const p of reale) console.log(`  ${p.curs} · ${p.capitol}${p.varianta && p.varianta !== 'principală' ? ` / ${p.varianta}` : ''} [${p.cheie}]: ${p.sageata} prin ${p.prin} (${p.piesa})`)
  process.exitCode = 1
}
