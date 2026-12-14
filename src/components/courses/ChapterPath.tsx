import { Fragment } from 'react'
import { Link } from 'react-router-dom'
import { BookOpen, Dumbbell, GraduationCap, Lock } from 'lucide-react'
import { cn } from '@/lib/utils'
import { useContinutDeblocat } from '@/hooks/useContinutDeblocat'
import {
  FORME, GROSIME, GOL, PADDING, PAS_LATERAL, PAS_LATERAL_COMPACT, SUPRAPUNERE, abatere, iesireJos, intrareSus,
  type NodeKind, type PathNode,
} from './geometrie-traseu'

// Tipurile rămân exportate şi de aici: cine desenează un traseu le ia din
// acelaşi loc din care ia şi componenta. Formula de înălţime se cere direct din
// `geometrie-traseu` — un fişier care exportă şi componente, şi funcţii, strică
// reîncărcarea la cald.
export type { NodeKind, PathNode }

const ICOANE = { lectie: BookOpen, exercitiu: Dumbbell, test: GraduationCap }

/**
 * Firul punctat dintre două noduri.
 *
 * Odată am scos legăturile fiindcă ieşeau nişte liniuţe oblice care păreau
 * scame. Diferenţa acum e că firul pleacă şi ajunge pe verticală, prin două
 * puncte de control aşezate exact sub şi deasupra nodurilor: se citeşte ca o
 * cărare care şerpuieşte, nu ca o linie trasă cu rigla între două căsuţe.
 */
function Legatura({ de, la, dinKind, spreKind }: {
  de: number
  la: number
  dinKind: NodeKind
  spreKind: NodeKind
}) {
  // Pânza e simetrică faţă de mijloc, ca să se centreze singură în coloană.
  const raza = Math.max(Math.abs(de), Math.abs(la)) + 16
  const x1 = raza + de
  const x2 = raza + la
  const y1 = iesireJos(dinKind)
  const y2 = GOL - intrareSus(spreKind)
  const mijloc = (y2 - y1) / 2

  return (
    <svg
      width={raza * 2}
      height={GOL}
      className="pointer-events-none flex-shrink-0"
      aria-hidden="true"
    >
      <path
        d={`M ${x1} ${y1} C ${x1} ${y1 + mijloc}, ${x2} ${y2 - mijloc}, ${x2} ${y2}`}
        fill="none"
        // Deschis, nu discret. Firul se desenează şi micşorat, pe Bârlog, unde
        // ajunge la mai puţin de jumătate din grosime — la nuanţa dinainte
        // dispărea în fundal, iar traseul se citea ca nişte pătrate risipite.
        stroke="#6B5E45"
        strokeWidth={3.5}
        // Buline, nu liniuţe: segment de lungime zero cu capete rotunde.
        strokeDasharray="0.1 9"
        strokeLinecap="round"
      />
    </svg>
  )
}

/** Starea unui nod, dedusă o singură dată ca să nu se repete prin randare. */
function stareaNodului(node: PathNode, esteCurent: boolean, blocat: boolean) {
  // Un pas fără pagină (testul) rămâne închis, chiar dacă i-a venit rândul.
  if (!node.href) return 'blocat' as const
  // Ordinea e strictă (cerut pe 2026-11-26): ce vine după pasul curent stă cu
  // lacăt chiar dacă figurează ca făcut — gantera nu se deschide înaintea cărţii.
  if (blocat) return 'blocat' as const
  if (node.done) return 'gata' as const
  if (esteCurent) return 'curent' as const
  return 'deschis' as const
}

/**
 * Traseul dinăuntrul unui capitol, în stil Duolingo.
 *
 * Nodurile se deblochează în ordine: primul nefinalizat e cel curent, tot ce
 * urmează după el stă cu lacăt. Regula e derivată din `done`, nu ţinută separat
 * — altfel ar exista două adevăruri despre acelaşi lucru.
 */
export function ChapterPath({ nodes, eticheta, blocatTot = false, compact = false }: {
  nodes: PathNode[]
  /** Mesajul de sub un nod („Te afli aici", „Ultimul studiu completat"), vezi `etichetaTraseu`. */
  eticheta?: { nodId: string; text: string } | null
  /** Un studiu care aşteaptă să termini studiul de dinainte: tot cu lacăt. */
  blocatTot?: boolean
  /** Nodurile se suprapun pe verticală, fără fir (Bârlogul, vezi `SUPRAPUNERE`). */
  compact?: boolean
}) {
  // Contul care verifică textele (migrarea 163) n-are lacăte.
  const deblocat = useContinutDeblocat()
  const idxCurent = blocatTot && !deblocat ? -1 : nodes.findIndex(n => !n.done)

  return (
    <div className="flex flex-col items-center" style={{ paddingBlock: PADDING }}>
      {nodes.map((node, i) => {
        const esteCurent = i === idxCurent
        const blocat = deblocat ? false : blocatTot ? !node.done : idxCurent !== -1 && i > idxCurent
        const stare = stareaNodului(node, esteCurent, blocat)
        const Icoana = ICOANE[node.kind]

        // Legătura stă în firul paginii, între noduri, şi ţine ea distanţa —
        // de asta nodurile n-au margine proprie.
        return (
          <Fragment key={node.id}>
            {i > 0 && !compact && (
              <Legatura
                de={abatere(i - 1)}
                la={abatere(i)}
                dinKind={nodes[i - 1].kind}
                spreKind={node.kind}
              />
            )}
            <div
              className="flex flex-col items-center"
              style={{ transform: `translateX(${compact ? (abatere(i) / PAS_LATERAL) * PAS_LATERAL_COMPACT : abatere(i)}px)`, marginTop: compact && i > 0 ? -SUPRAPUNERE : undefined, position: 'relative', zIndex: eticheta?.nodId === node.id ? 50 : i + 1 }}
              // Semnul după care Bârlogul găseşte pasul curent ca să deruleze
              // până la el. Aici, nu în pagina aceea: starea se calculează o
              // singură dată, iar dacă ar recalcula-o altcineva, cele două ar
              // putea arăta spre noduri diferite.
              data-nod-curent={esteCurent || undefined}
            >
              <NodTraseu node={node} stare={stare} Icoana={Icoana} />
              {eticheta?.nodId === node.id && (
                // Ca pe Chessly: o plăcuţă peste firul de sub nod, nu text sub fiecare.
                <span className="relative z-10 -mb-3 mt-2 whitespace-nowrap rounded-full bg-[#E2B340] px-3 py-1 text-[11px] font-bold uppercase tracking-wider text-[#0A0A0A] shadow-[0_0_18px_rgba(226,179,64,0.45)]">
                  {eticheta.text}
                </span>
              )}
            </div>
          </Fragment>
        )
      })}
    </div>
  )
}

function NodTraseu({
  node, stare, Icoana,
}: {
  node: PathNode
  stare: 'gata' | 'curent' | 'blocat' | 'deschis'
  Icoana: typeof BookOpen
}) {
  const blocat = stare === 'blocat' || !node.href

  // Nodul închis e galben stins, nu gri: ţine de acelaşi drum ca restul, doar
  // că e stânjenit. Griul îl scotea din şir şi îl făcea să pară stricat.
  // Un pas făcut arată ca unul deschis, fără bifă (cerut pe 2026-11-25, ca pe
  // Chessly): se vede doar că nu mai are lacăt.
  const culori = {
    gata:    { fata: '#E2B340', umbra: '#9c7a20', icoana: '#0A0A0A' },
    curent:  { fata: '#E2B340', umbra: '#9c7a20', icoana: '#0A0A0A' },
    deschis: { fata: '#2A2A2A', umbra: '#1A1A1A', icoana: '#A0A0A0' },
    blocat:  { fata: '#54471F', umbra: '#392F14', icoana: '#A08A46' },
  }[stare]

  const forma = FORME[node.kind]
  const rotire = forma.rotit ? 'rotate(45deg)' : undefined

  const continut = (
    <>
      {/* Grosimea casetei. Un strat mai închis, împins în jos — de aici vine
          senzaţia de buton care se poate apăsa, nu de pătrat desenat.
          La diamant se roteşte odată cu faţa, altfel i-ar ieşi colţurile de sub
          ea. Rotaţia stă în dreapta translaţiei ca să rămână împins pe verticala
          ecranului, nu pe diagonala lui proprie. */}
      <span
        className="absolute inset-0"
        style={{
          background: culori.umbra,
          borderRadius: forma.raza,
          transform: `translateY(${GROSIME}px) ${rotire ?? ''}`.trim(),
        }}
      />

      {/* Faţa. Stratul din afară face coborârea la apăsare, cel dinăuntru ţine
          forma — dacă ar fi unul singur, apăsarea ar şterge rotaţia. */}
      <span className="absolute inset-0 transition-transform group-active:translate-y-[7px]">
        <span
          className={cn(
            'flex h-full w-full items-center justify-center',
            stare === 'curent' && 'animate-node-glow',
          )}
          style={{
            background: culori.fata,
            borderRadius: forma.raza,
            transform: rotire,
          }}
        >
          {/* Icoana se roteşte înapoi, ca ganterele să stea drept în diamant. */}
          <span style={{ transform: forma.rotit ? 'rotate(-45deg)' : undefined }}>
            <Icoana className={forma.icoana} style={{ color: culori.icoana }} />
          </span>
        </span>
      </span>

      {/* Lăcăţelul. Stă pe colţul din dreapta-jos al plăcuţei, iar la diamant pe
          muchia dinspre dreapta-jos — la 75% pe amândouă axele cade exact pe ea.
          Inelul închis din jur îl desprinde de faţa galbenă de dedesubt. */}
      {stare === 'blocat' && (
        <span
          className="absolute flex h-[22px] w-[22px] items-center justify-center rounded-full border-2 border-[#0F0F0F] bg-[#2A2413]"
          style={{
            left: forma.rotit ? '75%' : `${forma.latura - 8}px`,
            top: forma.rotit ? '75%' : `${forma.latura - 8}px`,
            transform: 'translate(-50%, -50%)',
          }}
        >
          <Lock className="h-3 w-3" style={{ color: culori.icoana }} />
        </span>
      )}
    </>
  )

  // Cutia care ţine cele două straturi. Are mărimea formei, fiindcă straturile
  // sunt aşezate absolut peste ea. Diamantul iese din ea cu colţurile — asta e
  // în regulă, distanţele dintre noduri sunt calculate ştiind asta.
  const cutie = { width: forma.latura, height: forma.latura }

  // Fără text sub noduri. Cele patru-cinci rânduri de etichete umpleau traseul
  // de cuvinte şi îl făceau să arate iar a listă — exact ce încearcă să nu fie.
  // Ce fel de pas e fiecare se vede acum din formă şi din icoană, iar numele
  // Nodurile închise nu mai poartă lacăt: îşi păstrează icoana, stinsă. Aşa vezi
  // ce urmează, nu doar că e închis — un lacăt spune „nu poţi", o gantere stinsă
  // spune „urmează un exerciţiu". A doua e o promisiune, prima e un zid.
  if (blocat) {
    return (
      <div className="flex cursor-not-allowed flex-col items-center">
        <span className="relative block" style={cutie}>{continut}</span>
      </div>
    )
  }

  return (
    <Link
      to={node.href!}
      className="group flex flex-col items-center"
    >
      {/* La apăsare, faţa coboară peste umbră — mişcarea pe care o aşteaptă
          oricine a atins vreodată un buton din Duolingo.
          Nodul curent respiră: scalarea stă aici, pe cutie, ca să nu calce
          peste rotaţia diamantului. */}
      <span
        className={cn('relative block', stare === 'curent' && 'animate-node-breathe')}
        style={cutie}
      >
        {continut}
      </span>
    </Link>
  )
}
