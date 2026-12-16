import { Chess } from 'chess.js'
import { translateNotation } from '@/lib/chess-translations'

/**
 * Calculele editorului de cursuri (cerut pe 2026-12-16), separate de pagină.
 *
 * Editorul arată fiecare balon al unei variante cu tabla lui şi cu părerea
 * motorului despre mutare, ca greşelile („Te1 pierde tura”) să se vadă când
 * scrii textul, nu după ce a ajuns pe site.
 */

export interface PozitieVarianta {
  /** Poziţia dinaintea semi-mutării `i` (pentru i = n, poziţia de la capăt). */
  fen: string
  /** Mutarea jucată de aici, în notaţia românească; lipsă la capăt. */
  san?: string
  /** „7.e5” sau „6…Nb6”. */
  numerotat?: string
}

/** Toate poziţiile variantei, de la start până după ultima mutare. */
export function pozitiiVarianta(mutari: string[], start?: string): PozitieVarianta[] {
  const joc = new Chess(start)
  const rez: PozitieVarianta[] = []
  for (const u of mutari) {
    const fen = joc.fen()
    const [, rand, , , , nr] = fen.split(' ')
    let mv
    try {
      mv = joc.move({ from: u.slice(0, 2), to: u.slice(2, 4), promotion: u[4] ?? 'q' })
    } catch {
      break
    }
    const san = translateNotation(mv.san)
    rez.push({ fen, san, numerotat: rand === 'w' ? `${nr}.${san}` : `${nr}…${san}` })
  }
  rez.push({ fen: joc.fen() })
  return rez
}

/** Mutarea UCI `u` din poziţia `fen`, în notaţia românească (sau UCI, dacă e ilegală). */
export function sanDin(fen: string, u: string): string {
  try {
    return translateNotation(new Chess(fen).move({ from: u.slice(0, 2), to: u.slice(2, 4), promotion: u[4] ?? 'q' }).san)
  } catch {
    return u
  }
}

/** Câte semi-mutări au două variante în comun, de la început. */
export function prefixComun(a: string[], b: string[]): number {
  let i = 0
  while (i < a.length && i < b.length && a[i] === b[i]) i++
  return i
}

// ── Motorul ─────────────────────────────────────────────────────────────────

export interface EvaluareMotor {
  /** Din perspectiva celui la mutare, în sutimi de pion; matul = ±30000. */
  cp: number
  mate?: number
  /** Cea mai bună mutare, UCI. */
  best: string
}

/** Adâncimea evaluărilor din editor: aceeaşi ca pe pagina de Analiză. */
export const ADANCIME_EDITOR = 16

const CHEIE_CACHE = (fen: string) => `editor-eval:${ADANCIME_EDITOR}:${fen}`

/** Evaluările deja făcute stau în browser, ca revenirea la o variantă să fie instantanee. */
export function evaluareSalvata(fen: string): EvaluareMotor | null {
  try {
    const s = localStorage.getItem(CHEIE_CACHE(fen))
    return s ? (JSON.parse(s) as EvaluareMotor) : null
  } catch {
    return null
  }
}

export function salveazaEvaluarea(fen: string, e: EvaluareMotor): void {
  try {
    localStorage.setItem(CHEIE_CACHE(fen), JSON.stringify(e))
  } catch {
    // Browserul plin: evaluarea se reface data viitoare, nimic nu se strică.
  }
}

/** „+1,2”, „−0,4”, „mat în 3”. */
export function scrieEvaluarea(cp: number, mate?: number): string {
  if (mate !== undefined) return mate > 0 ? `mat în ${mate}` : `primeşte mat în ${-mate}`
  const v = (cp / 100).toFixed(1).replace('.', ',')
  return cp > 0 ? `+${v}` : cp < 0 ? `−${v.slice(1)}` : '0,0'
}

export interface JudecataMutarii {
  /** Cât pierde mutarea jucată faţă de cea mai bună, în sutimi; 0 = e cea mai bună. */
  pierde: number
  /** Cea mai bună mutare, în notaţia românească. */
  ceaMaiBuna: string
  /** Evaluarea celei mai bune, pentru cine mută. */
  evalCeaMaiBuna: string
  /** Evaluarea după mutarea jucată, pentru cine a mutat. */
  evalJucata: string
}

/**
 * Cât de bună e mutarea `i`, din evaluarea poziţiei dinainte (`inainte`) şi a
 * celei de după (`dupa`, din perspectiva adversarului, deci cu semn schimbat).
 */
export function judecaMutarea(fenInainte: string, mutare: string, inainte: EvaluareMotor, dupa: EvaluareMotor): JudecataMutarii {
  const plafon = (x: number) => Math.max(-3000, Math.min(3000, x))
  const jucata = -dupa.cp
  const pierde = mutare === inainte.best ? 0 : Math.max(0, plafon(inainte.cp) - plafon(jucata))
  return {
    pierde,
    ceaMaiBuna: sanDin(fenInainte, inainte.best),
    evalCeaMaiBuna: scrieEvaluarea(inainte.cp, inainte.mate),
    evalJucata: scrieEvaluarea(jucata, dupa.mate !== undefined ? -dupa.mate : undefined),
  }
}

// ── Aceeaşi poziţie, acelaşi text ───────────────────────────────────────────

/**
 * Semnătura fiecărui balon: pentru semi-mutarea adversarului `k`, poziţia de
 * dinaintea ei, mutarea lui şi răspunsul nostru. Două variante cu aceeaşi
 * semnătură au acelaşi balon, chiar dacă au ajuns acolo pe drumuri diferite
 * (altă ordine a mutărilor). Ultima semi-mutare n-are răspuns: semnătură goală.
 */
export function semnaturiBaloane(mutari: string[]): string[] {
  const joc = new Chess()
  const rez: string[] = []
  for (let k = 0; k < mutari.length; k++) {
    const fen = joc.fen().split(' ').slice(0, 4).join(' ')
    rez.push(k + 1 < mutari.length ? `${fen}|${mutari[k]}|${mutari[k + 1]}` : '')
    try {
      joc.move({ from: mutari[k].slice(0, 2), to: mutari[k].slice(2, 4), promotion: mutari[k][4] ?? 'q' })
    } catch {
      break
    }
  }
  return rez
}

/** O variantă a capitolului (0 = linia principală), cu textele aşa cum le vede cursul. */
export interface MembruCapitol {
  idx: number
  nume: string
  mutari: string[]
  /** Textele văzute în curs: până la despărţire ale liniei principale, de acolo ale variantei. */
  texte: Record<string, string>
  /** Prima semi-mutare diferită de linia principală (0 pentru linia principală). */
  desp: number
}

/** Membrii capitolului, din datele brute (deschiderea, continuarea ei şi variantele). */
export function membriiCapitolului(
  deschidere: { moves_uci: string; move_explanations: Record<string, string> | null; variante: { nume: string; moves_uci: string; move_explanations?: Record<string, string> | null }[] | null },
  continuare: { moves_uci: string | null; move_explanations: Record<string, string> | null } | null,
): MembruCapitol[] {
  const d = deschidere.moves_uci.split(' ').filter(Boolean)
  const c = continuare?.moves_uci?.split(' ').filter(Boolean) ?? []
  const texteP: Record<string, string> = { ...(deschidere.move_explanations ?? {}) }
  if (c.length) {
    for (const [k, t] of Object.entries(continuare?.move_explanations ?? {})) if (/^\d+$/.test(k)) texteP[String(Number(k) + d.length)] = t
  }
  const princ: MembruCapitol = { idx: 0, nume: 'linia principală', mutari: [...d, ...c], texte: texteP, desp: 0 }
  const rez = [princ]
  for (const [i, v] of (deschidere.variante ?? []).entries()) {
    const m = v.moves_uci.split(' ').filter(Boolean)
    const desp = prefixComun(m, princ.mutari)
    const dinPrinc = Object.fromEntries(Object.entries(texteP).filter(([k]) => /^\d+$/.test(k) && Number(k) < desp))
    rez.push({ idx: i + 1, nume: v.nume, mutari: m, texte: { ...dinPrinc, ...(v.move_explanations ?? {}) }, desp })
  }
  return rez
}

/**
 * Ce trebuie scris în celelalte variante după ce balonul de la semi-mutarea
 * adversarului `k` din varianta `sursa` s-a schimbat: ambele câmpuri ale
 * balonului (al adversarului şi al nostru), oriunde apare aceeaşi semnătură.
 * O variantă al cărei balon e încă al liniei principale (înainte de
 * despărţire) se sare: îl primeşte prin linia principală.
 */
export function scrieriPentruPreluare(membri: MembruCapitol[], sursa: number, k: number): { idx: number; nume: string; cheie: string; text: string }[] {
  const s = membri.find(m => m.idx === sursa)
  if (!s || k < 0) return []
  const semn = semnaturiBaloane(s.mutari)[k]
  if (!semn) return []
  const t1 = (s.texte[String(k)] ?? '').trim()
  const t2 = (s.texte[String(k + 1)] ?? '').trim()
  const rez: { idx: number; nume: string; cheie: string; text: string }[] = []
  for (const m of membri) {
    if (m.idx === sursa) continue
    const semnaturi = semnaturiBaloane(m.mutari)
    for (let k2 = 0; k2 < semnaturi.length; k2++) {
      if (semnaturi[k2] !== semn) continue
      if (m.idx > 0 && k2 < m.desp) continue
      if ((m.texte[String(k2)] ?? '').trim() !== t1) rez.push({ idx: m.idx, nume: m.nume, cheie: String(k2), text: t1 })
      if ((m.texte[String(k2 + 1)] ?? '').trim() !== t2) rez.push({ idx: m.idx, nume: m.nume, cheie: String(k2 + 1), text: t2 })
    }
  }
  return rez
}
