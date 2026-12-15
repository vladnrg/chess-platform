// Toate baloanele unui capitol (linia principală + variantele), cu
// mutarea adversarului şi a noastră, ca să se găsească aceleaşi mutări.
//   node scripts/verificari/baloane-capitol.mjs <lineId> [SAN-ul nostru ...]
import { readFileSync } from 'node:fs'
import { Chess } from 'chess.js'
const env = Object.fromEntries(readFileSync('.env', 'utf8').split(/\r?\n/).filter(l => l.includes('=')).map(l => [l.slice(0, l.indexOf('=')).trim(), l.slice(l.indexOf('=') + 1).trim()]))
const h = { apikey: env.VITE_SUPABASE_ANON_KEY }
const get = async q => (await fetch(`${env.VITE_SUPABASE_URL}/rest/v1/${q}`, { headers: h })).json()
const [lineId, ...cautate] = process.argv.slice(2)
const [l] = await get(`opening_lines?id=eq.${lineId}&select=variation_name,user_color,moves_uci,move_explanations,move_marks,final_text,variante`)
const [plan] = await get(`middlegame_plans?opening_line_id=eq.${lineId}&select=moves_uci,move_explanations,move_marks,final_text`)
const RO = { K: 'R', Q: 'D', R: 'T', B: 'N', N: 'C' }
const ro = san => san.replace(/^[KQRBN]/, c => RO[c]).replace(/=([QRBN])/, (_, c) => '=' + RO[c])
const n0 = l.moves_uci.split(' ').length
const principala = {
  nume: 'Linia principală', moves: [...l.moves_uci.split(' '), ...(plan?.moves_uci.split(' ') ?? [])],
  me: { ...l.move_explanations, ...Object.fromEntries(Object.entries(plan?.move_explanations ?? {}).map(([k, v]) => [String(+k + n0), v])) },
}
const linii = [principala, ...(l.variante ?? []).map(v => ({ nume: v.nume, moves: v.moves_uci.split(' '), me: v.move_explanations ?? {} }))]
const alMeu = ply => (l.user_color === 'white') === (ply % 2 === 0)
for (const [i, v] of linii.entries()) {
  let desp = 0
  if (i > 0) while (desp < v.moves.length && v.moves[desp] === principala.moves[desp]) desp++
  const g = new Chess(); const san = v.moves.map(m => ro(g.move({ from: m.slice(0, 2), to: m.slice(2, 4), promotion: m[4] }).san))
  for (let p = Math.max(1, desp); p < v.moves.length; p++) {
    if (!alMeu(p)) continue
    if (cautate.length && !cautate.includes(san[p]) && !cautate.includes(san[p - 1])) continue
    const t = [v.me[String(p - 1)], v.me[String(p)]].filter(Boolean).join(' ‖ ')
    console.log(`v${i} p${p} ${san[p - 1]} / ${san[p]} :: ${t}`)
  }
}
