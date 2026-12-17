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
 * Din 2026-12-17 nu ajunge o săgeată oarecare: fiecare mutare numită trebuie să
 * aibă săgeata ei pe pagina finalului pe care apare (o piesă poate avea mai
 * multe săgeţi, câte idei are textul pentru ea). Paginile se împart ca în
 * curs: „---” începe o pagină, altfel cel mult trei propoziţii pe pagină; o
 * pagină cu `move_marks.final.pagini[i]` are doar săgeţile ei.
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
const linii = await get('opening_lines?select=id,course_id,variation_name,user_color,moves_uci,final_text,final_arrows,move_marks,variante&limit=5000')
const planuri = await get('middlegame_plans?select=id,opening_line_id,moves_uci,final_text,final_arrows,move_marks&limit=5000')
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
      sageti.push({ ...mine, tok: x.tok, index: x.index })
      try { planulDinainte = baza; planul = aplica(baza, eu, mine) } catch { /* rămâne */ }
      precedentaMutare = true
    } else if (lui) {
      sageti.push({ ...lui, color: 'red', tok: x.tok, index: x.index })
      precedentaMutare = true
    } else {
      note.push(`${x.tok}: nelegal`)
      precedentaMutare = false
    }
  }
  const unice = []
  for (const s of sageti) if (!unice.some(u => u.from === s.from && u.to === s.to)) unice.push(s)
  return { sageti: unice, toate: sageti, note }
}

// Paginile finalului, ca în OpeningTrainerPage (imparteInPagini): fiecare
// pagină e o listă de bucăţi [început, sfârşit) din text.
const TAIETURA = /(?<=[.!?…])\s+(?=[„"(]?[A-ZĂÂÎŞŢȘȚ0-9])/u
function propozitiiPoz(par, start) {
  const rez = []
  let t = null, q = 0
  for (const b of par.split(TAIETURA)) {
    const i = par.indexOf(b, q); q = i + b.length
    if (t === null) t = { a: i, b: q, text: b }
    else { t.b = q; t.text += ` ${b}` }
    const cuvinte = t.text.trim().split(/\s+/).length
    if (cuvinte === 1 || (cuvinte <= 2 && /[!?]$/.test(t.text.trim()))) continue
    rez.push([start + t.a, start + t.b]); t = null
  }
  if (t) rez.push([start + t.a, start + t.b])
  return rez
}
function paginiText(text) {
  const grupuri = [[]]
  let poz = 0
  for (const par of text.split(/\n\s*\n/)) {
    const start = text.indexOf(par, poz); poz = start + par.length
    const p = par.trim()
    if (!p) continue
    if (p === '---') { if (grupuri.at(-1).length) grupuri.push([]); continue }
    if (par.split('\n').some(r => /^-\s+/.test(r.trim()))) grupuri.at(-1).push([start, start + par.length])
    else grupuri.at(-1).push(...propozitiiPoz(par, start))
  }
  const pagini = []
  for (const g of grupuri) for (let i = 0; i < g.length; i += 3) pagini.push(g.slice(i, i + 3))
  return pagini
}
// Ce săgeţi se văd pe pagina i a finalului (aceeaşi regulă ca în curs).
function sagetiPagina(marcaje, sagetiFinal, i) {
  const f = marcaje?.final
  if (f?.pagini?.[i]) return f.pagini[i].arrows ?? []
  return [...(f?.arrows ?? []), ...(sagetiFinal ?? [])]
}
// Mutările numite care n-au săgeata lor pe pagina lor. Ultimele două mutări
// jucate se văd deja pe tablă (ultima e colorată), deci nu cer săgeată.
// Programul poate lua o mutare a adversarului drept a noastră (Nd7 după Nb5+):
// atunci săgeata desenată pleacă de pe altă piesă, dar de acelaşi fel, spre
// acelaşi câmp, şi mutarea e acoperită.
const FEL = { R: 'k', D: 'q', T: 'r', N: 'b', C: 'n' }
function lipsaPePagini(text, analiza, marcaje, sagetiFinal, mutari) {
  const pagini = paginiText(text)
  const g = new Chess(fenLa(mutari))
  const acoperita = (s, a) => {
    if (a.to !== s.to) return false
    if (a.from === s.from) return true
    if (!/^([RDTNC]|[a-h]x|[a-h][1-8])/.test(s.tok)) return false
    const p = g.get(a.from)
    return !p || p.type === (FEL[s.tok[0]] ?? 'p')
  }
  const jucate = mutari.slice(-2).map(u => u.slice(0, 4))
  const lipsa = []
  for (const s of analiza.toate) {
    if (jucate.includes(s.from + s.to)) continue
    let pg = pagini.findIndex(p => p.some(([a, b]) => s.index >= a && s.index < b))
    if (pg < 0) pg = 0
    const vazute = sagetiPagina(marcaje, sagetiFinal, pg)
    // O săgeată care continuă alta (d8-c8, apoi c8-f8) pleacă de pe un câmp unde piesa încă nu e.
    const continua = a => a.to === s.to && vazute.some(b => b.to === a.from)
    if (!vazute.some(a => acoperita(s, a) || continua(a))) lipsa.push({ tok: s.tok, from: s.from, to: s.to, color: s.color ?? 'green', pagina: pg })
  }
  return lipsa
}

// Ce nu vede cursantul nu se verifică: notele pentru Claude, în [ ] sau ca
// propoziţie cu „ilustrează”, „săgeţi”… (ca faraNote din OpeningTrainerPage).
const NOTA_LIBERA = /ilustreaz|highlight|s[aă]ge[tţ]i|s[aă]geat[aă]|te rog/i
const faraNote = t => (t ?? '').replace(/\[[^\]]*\]/g, '').split(/(\n\s*\n)/)
  .map(p => NOTA_LIBERA.test(p) ? p.split(TAIETURA).filter(x => !NOTA_LIBERA.test(x)).join(' ') : p).join('')

const rez = []
for (const l of linii) {
  const curs = cursDe[l.course_id]
  const plan = planDe[l.id]
  const baza = l.moves_uci.split(' ').filter(Boolean)
  // Varianta principală: deschiderea + fostul joc de mijloc lipit la capăt.
  const tot = plan?.moves_uci ? [...baza, ...plan.moves_uci.split(' ').filter(Boolean)] : baza
  const text = plan?.final_text ? faraNote(plan.final_text) : l.final_text ? faraNote(l.final_text) : null
  const arrows = plan?.final_text ? plan.final_arrows : l.final_arrows
  const marcaje = plan?.final_text ? plan.move_marks : l.move_marks
  if (text) {
    const unde = plan?.final_text ? { tabel: 'middlegame_plans', id: plan.id } : { tabel: 'opening_lines', id: l.id }
    const a = analizeaza(text, fenLa(tot), l.user_color)
    rez.push({ curs: curs?.slug, capitol: l.variation_name, varianta: 'principală', ...unde, culoare: l.user_color, text, are: arrows ?? null, ...a, lipsa: lipsaPePagini(text, a, marcaje, arrows, tot) })
  }
  for (const [i, v] of (l.variante ?? []).entries()) {
    if (!v.final_text) continue
    const textV = faraNote(v.final_text)
    const mv = (Array.isArray(v.moves_uci) ? v.moves_uci : String(v.moves_uci ?? '').split(' ')).filter(Boolean)
    let fen
    try { fen = fenLa(mv) } catch { rez.push({ curs: curs?.slug, capitol: l.variation_name, varianta: v.nume, eroare: 'mutări nelegale' }); continue }
    const a = analizeaza(textV, fen, l.user_color)
    rez.push({ curs: curs?.slug, capitol: l.variation_name, varianta: v.nume, tabel: 'opening_lines.variante', id: l.id, index: i, culoare: l.user_color, text: v.final_text, are: v.final_arrows ?? null, ...a, lipsa: lipsaPePagini(textV, a, v.move_marks, v.final_arrows, mv) })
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
// Cursul se poate da ca al doilea argument: node … rez.json italian-game
const filtru = process.argv[3]
const fara = rez.filter(r => r.lipsa?.length && (!filtru || r.curs === filtru))
if (fara.length === 0) {
  console.log('Fiecare mutare numită are săgeata ei, pe pagina ei. ✓')
} else {
  console.log(`${fara.length} finaluri numesc mutări care nu se văd pe tablă (${fara.reduce((n, r) => n + r.lipsa.length, 0)} săgeţi lipsă):`)
  for (const r of fara) {
    console.log(`  ${r.curs} · ${r.capitol}${r.varianta === 'principală' ? '' : ` / ${r.varianta}`}: ${r.lipsa.map(s => `${s.tok} (${s.from}-${s.to}${s.color === 'red' ? ', roşu' : ''}, p${s.pagina + 1})`).join(', ')}`)
  }
  process.exitCode = 1
}
