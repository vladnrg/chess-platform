/**
 * Mutările noastre din cursurile de deschideri sunt bune?
 *
 * A apărut pe 2026-12-19: linia principală de la Apărarea Ungară ne punea să
 * jucăm 9.a4, care pierdea nebunul după 9…bxc4, şi nicio verificare nu se uita
 * acolo. Aici, fiecare mutare a noastră din linii, continuări şi variante se
 * compară cu cea mai bună mutare din aceeaşi poziţie.
 *
 *   node scripts/verificari/mutarile-cursurilor.mjs [prag în sutimi, implicit 100] [adâncime, implicit 13]
 *
 * Primele două mutări ale noastre se sar (gambiturile şi alegerea deschiderii).
 * Un sacrificiu ştiut poate apărea în listă: lista se citeşte, nu se corectează orbeşte.
 */
import { readFileSync } from 'node:fs'
import { spawn } from 'node:child_process'
import { join } from 'node:path'
import { Chess } from 'chess.js'

const PRAG = Number(process.argv[2] ?? 100), ADANCIME = Number(process.argv[3] ?? 13)
const env = Object.fromEntries(
  readFileSync('.env', 'utf8').split(/\r?\n/).filter(l => l.includes('=')).map(l => [l.slice(0, l.indexOf('=')).trim(), l.slice(l.indexOf('=') + 1).trim()]),
)
const get = async q => (await fetch(`${env.VITE_SUPABASE_URL}/rest/v1/${q}`, { headers: { apikey: env.VITE_SUPABASE_ANON_KEY } })).json()
const [cursuri, linii, planuri] = await Promise.all([
  get('courses?select=id,slug'),
  get('opening_lines?select=id,course_id,variation_name,user_color,moves_uci,variante&limit=5000'),
  get('middlegame_plans?select=opening_line_id,moves_uci&limit=5000'),
])
const muta = (g, u) => g.move({ from: u.slice(0, 2), to: u.slice(2, 4), promotion: u[4] })

const pozitii = new Map()
for (const l of linii) {
  const plan = planuri.find(p => p.opening_line_id === l.id)?.moves_uci ?? ''
  const curs = cursuri.find(c => c.id === l.course_id).slug
  for (const v of [{ nume: 'linia principală', moves_uci: `${l.moves_uci} ${plan}` }, ...(l.variante ?? [])]) {
    const g = new Chess()
    v.moves_uci.trim().split(/\s+/).forEach((u, i) => {
      const fen = g.fen(), { san } = muta(g, u)
      if ((i % 2 === 0) !== (l.user_color === 'white') || i < 4) return
      const cheie = fen.split(' ').slice(0, 4).join(' ') + u
      if (!pozitii.has(cheie)) pozitii.set(cheie, { fen, u, san, nr: Math.floor(i / 2) + 1, unde: `${curs} · ${l.variation_name} / ${v.nume}` })
    })
  }
}

function motor() {
  const p = spawn(join(process.cwd(), 'node_modules', '.bin', 'stockfish.cmd'), [], { stdio: ['pipe', 'pipe', 'inherit'], shell: true })
  let rest = '', gata = null, scor = 0
  p.stdout.on('data', d => {
    rest += d
    const randuri = rest.split(/\r?\n/)
    rest = randuri.pop()
    for (const r of randuri) {
      const m = r.match(/ score (cp|mate) (-?\d+)/)
      if (m) scor = m[1] === 'mate' ? (Number(m[2]) > 0 ? 3000 : -3000) : Number(m[2])
      if (gata && (r.startsWith('bestmove') || r.startsWith('readyok'))) { const f = gata; gata = null; f([scor, r.split(' ')[1]]) }
    }
  })
  const cere = text => new Promise(ok => { gata = ok; p.stdin.write(text + '\n') })
  return { cere, opreste: () => p.stdin.end('quit\n') }
}

const lista = [...pozitii.values()], slabe = []
let i = 0
await Promise.all(Array.from({ length: 6 }, async () => {
  const m = motor()
  await m.cere('uci\nisready')
  while (i < lista.length) {
    const x = lista[i++]
    const [bun, cea] = await m.cere(`position fen ${x.fen}\ngo depth ${ADANCIME}`)
    if (cea === x.u) continue
    const [al] = await m.cere(`position fen ${x.fen}\ngo depth ${ADANCIME} searchmoves ${x.u}`)
    if (bun - al >= PRAG) slabe.push({ ...x, bun, al, cea: muta(new Chess(x.fen), cea).san })
  }
  m.opreste()
}))
console.log(`Mutări de-ale noastre verificate: ${lista.length}`)
slabe.sort((a, b) => (b.bun - b.al) - (a.bun - a.al))
for (const x of slabe) console.log(`  −${((x.bun - x.al) / 100).toFixed(1)}  ${x.nr}.${x.san} (motorul: ${x.cea})  ${(x.bun / 100).toFixed(1)} → ${(x.al / 100).toFixed(1)}  ${x.unde}`)
if (!slabe.length) console.log('Nicio mutare nu pierde mult. ✓')
process.exit(slabe.length ? 1 : 0)
