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
