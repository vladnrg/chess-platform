/**
 * Săgeţile de final (regula din 2026-12-14, migrarea 162).
 *
 * Mutările numite în textul de final („Urmează Cc3 şi a3”, „calul de pe d2
 * vine spre e4”) se văd şi ca săgeţi pe tablă: verde pentru ale tale, roşu
 * pentru răspunsul adversarului. Verificarea citeşte toate finalurile din baza
 * reală şi semnalează textele care numesc mutări, dar n-au săgeţi.
 *
 *   node scripts/verificari/sageti-de-final.mjs [fisier.json]
 *
 * Cu un fişier, scrie acolo tot ce a găsit (inclusiv săgeţile propuse), ca să
 * poată fi transformat într-o migrare. Citirea e automată şi poate greşi
 * (în migrarea 162, două mutări ale adversarului au fost luate drept ale
 * tale): săgeţile propuse se citesc înainte de a fi scrise.
 */
import { readFileSync, writeFileSync } from 'node:fs'
import { Chess } from 'chess.js'

const env = Object.fromEntries(
  readFileSync('.env', 'utf8').split(/\r?\n/).filter(l => l.includes('=')).map(l => [l.slice(0, l.indexOf('=')).trim(), l.slice(l.indexOf('=') + 1).trim()]),
)
const h = { apikey: env.VITE_SUPABASE_ANON_KEY }
const get = async q => (await fetch(`${env.VITE_SUPABASE_URL}/rest/v1/${q}`, { headers: h })).json()

const cursuri = await get('courses?select=id,slug,title')
const linii = await get('opening_lines?select=id,course_id,variation_name,user_color,moves_uci,final_text,final_arrows,variante&limit=5000')
const planuri = await get('middlegame_plans?select=id,opening_line_id,moves_uci,final_text,final_arrows&limit=5000')
const cursDe = Object.fromEntries(cursuri.map(c => [c.id, c]))
const planDe = Object.fromEntries(planuri.map(p => [p.opening_line_id, p]))

const RO = { R: 'K', D: 'Q', T: 'R', N: 'B', C: 'N' }
const PIESA = { calul: 'n', nebunul: 'b', tura: 'r', dama: 'q', regele: 'k', pionul: 'p' }
const TOKEN = /(?<![\p{L}\d])(O-O-O|O-O|[RDTNC][a-h]?[1-8]?x?[a-h][1-8](?:=[DTNC])?|[a-h]x[a-h][1-8](?:=[DTNC])?|[a-h][1-8](?:=[DTNC])?)[+#]?(?![\p{L}\d])/gu

function fenLa(moves) {
  const g = new Chess()
  for (const m of moves) g.move({ from: m.slice(0, 2), to: m.slice(2, 4), promotion: m[4] ?? 'q' })
  return g.fen()
}
function cuRandul(fen, culoare) {
  const p = fen.split(' ')
  p[1] = culoare
  p[3] = '-' // en passant nu mai e valabil dacă schimbăm cine mută
  return p.join(' ')
}
function incearca(fen, culoare, san) {
  try {
    const g = new Chess(cuRandul(fen, culoare))
    const en = san.replace(/^[RDTNC]/, x => RO[x]).replace(/=([DTNC])/, (_, x) => '=' + RO[x])
    const mv = g.move(en, { strict: false })
    return mv ? { from: mv.from, to: mv.to } : null
  } catch { return null }
}

// Fără \b: în JavaScript se uită doar la litere ASCII şi ratează „în”, „ţinteşte”.
const NL = '(?<![\\p{L}])'
// Câmp numit ca loc sau ca ţintă, nu ca mutare.
const CA_LOC = new RegExp(`${NL}(?:pe|spre|la|din|în|de|câmpul|câmpului|câmpurile|câmpuri|pionul|pionului|pionii|pionilor|diagonala|coloana|ţinteşte|ţintesc|ţintind|opresc|opreşte|controlează|controlezi|atacă|ataci|apără|aperi|ţine|ţin|slăbeşte|presiune|lovesc|loveşte|loveşti)\\s*$`, 'u')
const CONJ = new RegExp(`(?:${NL}şi|${NL}și|${NL}sau|,)\\s*$`, 'u')
// „calul de pe d2 vine spre e4”, „scoate calul de pe b1 pe d2”: cu verb de
// mişcare între ele, sau direct „de pe X pe Y”.
const DESCRIS = new RegExp(`${NL}(calul|nebunul|tura|dama|regele|pionul) de pe ([a-h][1-8])(?![\\p{L}\\d])(?:\\s+(?:pe|spre)|[^.;]{0,30}?${NL}(?:vine|merge|iese|ieşi|ieşire|ia|sare|trece|se duce|se mută|pleacă)(?![\\p{L}])[^.;]{0,15}?${NL}(?:pe|spre|la|în))\\s+([a-h][1-8])(?![\\p{L}\\d])`, 'gu')

function aplica(fen, culoare, s) {
  const g = new Chess(cuRandul(fen, culoare))
  g.move({ from: s.from, to: s.to, promotion: 'q' })
  return g.fen()
}

function analizeaza(text, fen, userColor) {
  const eu = userColor === 'black' ? 'b' : 'w'
  const el = eu === 'w' ? 'b' : 'w'
  const gasite = []
  for (const m of text.matchAll(TOKEN)) gasite.push({ index: m.index, tok: m[1], fel: 'notatie' })
  for (const m of text.matchAll(DESCRIS)) gasite.push({ index: m.index, tok: m[0], fel: 'descris', piesa: m[1], de: m[2], la: m[3] })
  gasite.sort((a, b) => a.index - b.index)

  const sageti = []
  const note = []
  let planul = fen          // poziţia după mutările tale de până acum din text
  let planulDinainte = fen  // înainte de ultima ta mutare: pentru „X sau Y”
  let precedentaMutare = false
  for (const x of gasite) {
    let mine = null, lui = null
    const inainte = text.slice(Math.max(0, x.index - 25), x.index)
    // „Ne7 sau Nd6”: alternativa pleacă din aceeaşi poziţie ca prima variantă.
    const baza = new RegExp(`${NL}sau\\s*$`, 'u').test(inainte) ? planulDinainte : planul
    if (x.fel === 'notatie') {
      const doarCamp = /^[a-h][1-8]$/.test(x.tok)
      if (doarCamp && CA_LOC.test(inainte)) { note.push(`${x.tok}: loc`); precedentaMutare = false; continue }
      if (doarCamp && CONJ.test(inainte) && !precedentaMutare) { note.push(`${x.tok}: loc (listă)`); continue }
      mine = incearca(fen, eu, x.tok) ?? incearca(baza, eu, x.tok)
      lui = incearca(fen, el, x.tok)
      if (mine && lui) note.push(`${x.tok}: AMBIGUU`)
    } else {
      for (const [c, poz] of [[eu, fen], [eu, baza], [el, fen]]) {
        try {
          const g = new Chess(cuRandul(poz, c))
          const p = g.get(x.de)
          if (!p || p.type !== PIESA[x.piesa] || p.color !== c) continue
          const mv = g.move({ from: x.de, to: x.la, promotion: 'q' })
          if (c === eu) mine = { from: mv.from, to: mv.to }
          else lui = { from: mv.from, to: mv.to }
          break
        } catch { /* nelegal */ }
      }
    }
    if (mine) {
      sageti.push({ ...mine, tok: x.tok })
      try { planulDinainte = baza; planul = aplica(baza, eu, mine) } catch { /* rămâne */ }
      precedentaMutare = true
    } else if (lui) {
      sageti.push({ ...lui, color: 'red', tok: x.tok })
      precedentaMutare = true
    } else {
      note.push(`${x.tok}: nelegal`)
      precedentaMutare = false
    }
  }
  const unice = []
  for (const s of sageti) if (!unice.some(u => u.from === s.from && u.to === s.to)) unice.push(s)
  return { sageti: unice, note }
}

const rez = []
for (const l of linii) {
  const curs = cursDe[l.course_id]
  const plan = planDe[l.id]
  const baza = l.moves_uci.split(' ').filter(Boolean)
  // Varianta principală: deschiderea + fostul joc de mijloc lipit la capăt.
  const tot = plan?.moves_uci ? [...baza, ...plan.moves_uci.split(' ').filter(Boolean)] : baza
  const text = plan?.final_text ?? l.final_text
  const arrows = plan?.final_text ? plan.final_arrows : l.final_arrows
  if (text) {
    const unde = plan?.final_text ? { tabel: 'middlegame_plans', id: plan.id } : { tabel: 'opening_lines', id: l.id }
    rez.push({ curs: curs?.slug, capitol: l.variation_name, varianta: 'principală', ...unde, culoare: l.user_color, text, are: arrows ?? null, ...analizeaza(text, fenLa(tot), l.user_color) })
  }
  for (const [i, v] of (l.variante ?? []).entries()) {
    if (!v.final_text) continue
    const mv = (Array.isArray(v.moves_uci) ? v.moves_uci : String(v.moves_uci ?? '').split(' ')).filter(Boolean)
    let fen
    try { fen = fenLa(mv) } catch { rez.push({ curs: curs?.slug, capitol: l.variation_name, varianta: v.nume, eroare: 'mutări nelegale' }); continue }
    rez.push({ curs: curs?.slug, capitol: l.variation_name, varianta: v.nume, tabel: 'opening_lines.variante', id: l.id, index: i, culoare: l.user_color, text: v.final_text, are: v.final_arrows ?? null, ...analizeaza(v.final_text, fen, l.user_color) })
  }
}

if (process.argv[2]) writeFileSync(process.argv[2], JSON.stringify(rez, null, 1))
const lipsa = rez.filter(r => r.sageti?.length && !r.are?.length)
console.log(`Finaluri citite din baza reală: ${rez.length}; cu săgeţi: ${rez.filter(r => r.are?.length).length}.`)
for (const r of rez.filter(r => r.eroare)) console.log(`  ! ${r.curs} · ${r.varianta}: ${r.eroare}`)
if (lipsa.length === 0) {
  console.log('Toate finalurile care numesc mutări au săgeţi. ✓')
} else {
  console.log(`${lipsa.length} finaluri numesc mutări, dar n-au săgeţi:`)
  for (const r of lipsa) {
    console.log(`  ${r.curs} · ${r.varianta === 'principală' ? r.capitol : r.varianta}: ${r.sageti.map(s => s.tok).join(', ')}`)
  }
  process.exitCode = 1
}
