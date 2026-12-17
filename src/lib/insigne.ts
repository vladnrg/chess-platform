/**
 * Insignele pentru deschiderile din cursuri aplicate în partide clasate (migrarea 219).
 * Baza de date le acordă; aici stau doar numele şi explicaţia lor.
 */
export interface Insigna {
  titlu: string
  descriere: string
}

const TREPTE: Record<string, Insigna> = {
  'deschidere-1': {
    titlu: 'Prima deschidere aplicată',
    descriere: 'O deschidere din curs, jucată cel puțin 10 mutări într-o partidă clasată.',
  },
  'deschidere-10': {
    titlu: 'Teoria în practică',
    descriere: '10 partide clasate jucate cu deschideri din cursuri.',
  },
  'deschidere-50': {
    titlu: 'Repertoriu de încredere',
    descriere: '50 de partide clasate jucate cu deschideri din cursuri.',
  },
}

/** Numele unei insigne; cele pe cursuri („curs:<id>”) primesc titlul cursului. */
export function insigna(cheie: string, titluCurs?: string | null): Insigna {
  if (cheie.startsWith('curs:')) {
    const curs = titluCurs ?? 'Cursul'
    return {
      titlu: `${curs} în practică`,
      descriere: `10 partide clasate jucate cu deschiderea din cursul ${curs}.`,
    }
  }
  return TREPTE[cheie] ?? { titlu: cheie, descriere: '' }
}

/** Ordinea de afişare: treptele întâi, apoi cursurile. */
export function ordineInsigna(cheie: string): number {
  return ['deschidere-1', 'deschidere-10', 'deschidere-50'].indexOf(cheie) + 1 || 10
}
