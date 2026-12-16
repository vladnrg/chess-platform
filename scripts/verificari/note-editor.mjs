/**
 * Notele pentru Claude din editorul de cursuri (regula din 2026-12-16).
 *
 * Utilizatorul scrie în textele cursurilor, între [ şi ], ce trebuie desenat pe
 * tablă („[săgeată roşie f7-f5, d8 roz]”). Cursul nu le arată niciodată, dar
 * ele trebuie preluate (marcajele puse în aceeaşi migrare) şi apoi şterse din
 * text. Programul le găseşte pe toate, cu locul şi poziţia lor.
 *
 *   node scripts/verificari/note-editor.mjs
 */
import { readFileSync } from 'node:fs'
import { Chess } from 'chess.js'

const env = Object.fromEntries(
  readFileSync('.env', 'utf8').split(/\r?\n/).filter(l => l.includes('=')).map(l => [l.slice(0, l.indexOf('=')).trim(), l.slice(l.indexOf('=') + 1).trim()]),
)
const get = async q => (await fetch(`${env.VITE_SUPABASE_URL}/rest/v1/${q}`, { headers: { apikey: env.VITE_SUPABASE_ANON_KEY } })).json()

const linii = await get('opening_lines?select=id,variation_name,moves_uci,move_explanations,final_text,variante&limit=5000')
const planuri = await get('middlegame_plans?select=opening_line_id,moves_uci,move_explanations,final_text&limit=5000')
const planDe = Object.fromEntries(planuri.map(p => [p.opening_line_id, p]))
// Între [ ], dar şi fără ele: utilizatorul scrie uneori nota ca frază obişnuită
// („Ilustreaza secventa … prin sageti, fa highlight pe f2.”, 2026-12-16).
const NOTA = /\[[^\]]*\]|\(?[^.!?\n(]*\b(?:[Ii]lustreaz[aă]|highlight|săgeţ[ia] verde|sageti)\b[^.!?\n)]*[.!?)]*\)?/g

function sanPana(mutari, pana) {
  const j = new Chess()
  const rez = []
  for (const u of mutari.slice(0, pana)) {
    const [, rand, , , , nr] = j.fen().split(' ')
    const m = j.move({ from: u.slice(0, 2), to: u.slice(2, 4), promotion: u[4] ?? 'q' })
    rez.push(rand === 'w' ? `${nr}.${m.san}` : `${nr}…${m.san}`)
  }
  return rez
}

let n = 0
function cauta(eticheta, mutari, texte, final) {
  for (const [k, t] of Object.entries(texte ?? {})) {
    for (const nota of String(t).match(NOTA) ?? []) {
      n++
      const sir = sanPana(mutari, Number(k) + 2)
      console.log(`\n### ${eticheta} · cheia ${k} (după ${sir.slice(-2).join(' / ')})\n  ${nota}\n  text: ${String(t).replace(/\n/g, ' ')}`)
    }
  }
  for (const nota of String(final ?? '').match(NOTA) ?? []) {
    n++
    console.log(`\n### ${eticheta} · FINAL\n  ${nota}\n  text: ${String(final).replace(/\n/g, ' ')}`)
  }
}

for (const l of linii) {
  const plan = planDe[l.id]
  const n0 = l.moves_uci.split(' ').length
  const principale = plan?.moves_uci ? `${l.moves_uci} ${plan.moves_uci}`.split(' ') : l.moves_uci.split(' ')
  const texte = { ...l.move_explanations }
  for (const [k, t] of Object.entries(plan?.move_explanations ?? {})) texte[String(Number(k) + n0)] = t
  cauta(`${l.variation_name} [${l.id}] / principală`, principale, texte, plan?.final_text ?? l.final_text)
  for (const [i, v] of (l.variante ?? []).entries()) {
    cauta(`${l.variation_name} [${l.id}] / variante[${i}] ${v.nume}`, v.moves_uci.split(' '), v.move_explanations, v.final_text)
  }
}
console.log(n ? `\n${n} note de preluat.` : 'Nicio notă pentru Claude în texte. ✓')
