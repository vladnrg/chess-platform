import { useCallback, useEffect, useMemo, useRef, useState } from 'react'
import { Chess } from 'chess.js'
import { Chessboard } from 'react-chessboard'
import { useSearchParams } from 'react-router-dom'
import {
  SkipBack, SkipForward, ChevronLeft, ChevronRight,
  RotateCcw, FlipVertical2, Cpu,
} from 'lucide-react'
import { Card } from '@/components/ui/Card'
import { useStockfish, type EngineLine } from '@/hooks/useStockfish'
import { useBoardTheme } from '@/hooks/useBoardTheme'
import { usePromovare } from '@/hooks/usePromovare'
import { translateNotation } from '@/lib/chess-translations'

const START_FEN = 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1'

/** Poziţia din link (`?fen=`), dacă e una validă; altfel `null`. */
function fenDinLink(fen: string | null): string | null {
  if (!fen) return null
  try {
    return new Chess(fen).fen()
  } catch {
    return null
  }
}

/** Aceeaşi poziţie, fără contoarele de mutări (ultimele două câmpuri). */
function aceeasiPozitie(a: string, b: string): boolean {
  return a.split(' ').slice(0, 4).join(' ') === b.split(' ').slice(0, 4).join(' ')
}

/**
 * Ce deschide linkul: poziţia de plecare, mutările deja jucate şi unde stai.
 *
 * Cursul trimite şi mutările care au dus la poziţie (`?mutari=`, cu `?start=`
 * când linia nu pleacă de la început), ca să poţi merge înapoi prin ele. Dacă
 * şirul nu duce exact la `?fen=`, rămâne doar poziţia, ca până acum.
 */
function deschidereDinLink(params: URLSearchParams): { startFen: string; plies: Ply[] } {
  const fen = fenDinLink(params.get('fen'))
  const mutari = (params.get('mutari') ?? '').split(',').filter(Boolean)
  if (fen && mutari.length > 0) {
    try {
      const start = fenDinLink(params.get('start')) ?? START_FEN
      const game = new Chess(start)
      const plies: Ply[] = []
      for (const uci of mutari) {
        const mv = game.move({ from: uci.slice(0, 2), to: uci.slice(2, 4), promotion: uci[4] ?? 'q' })
        plies.push({ san: mv.san, from: mv.from, to: mv.to, fen: game.fen() })
      }
      if (aceeasiPozitie(game.fen(), fen)) return { startFen: start, plies }
    } catch {
      // Mutare ilegală în şir: rămâne doar poziţia.
    }
  }
  return { startFen: fen ?? START_FEN, plies: [] }
}

/**
 * Sub adâncimea asta, „înainte" nu joacă mutarea motorului: primele rezultate
 * vin după o fracţiune de secundă şi se schimbă des. La 12 sunt deja stabile.
 */
const ADANCIME_PENTRU_INAINTE = 12
const MULTI_PV = 3
// 16, nu 20: motorul rulează pe un singur fir în browser, iar la 20 o căutare
// ţine zeci de secunde — timp în care fiecare mutare aşteaptă oprirea celei
// anterioare. La 16 evaluarea e la fel de bună în practică şi vine repede.
const DEPTH = 16

interface Ply {
  san: string
  from: string
  to: string
  /** Poziţia rezultată după această semi-mutare. */
  fen: string
}

/**
 * Evaluarea, mereu din perspectiva albului — ca la orice tablă de analiză.
 *
 * Motorul o dă din perspectiva celui la mutare, deci se inversează când e
 * rândul negrului. Fără asta, aceeaşi poziţie ar arăta „+2" într-o mutare şi
 * „−2" în următoarea, fără să se fi schimbat nimic.
 */
function formatEval(line: EngineLine | undefined, whiteToMove: boolean): string {
  if (!line) return '…'
  if (line.mate !== undefined) {
    const m = whiteToMove ? line.mate : -line.mate
    return `M${Math.abs(m)}${m < 0 ? '−' : ''}`
  }
  if (line.cp === undefined) return '…'
  const cp = (whiteToMove ? line.cp : -line.cp) / 100
  return `${cp > 0 ? '+' : cp < 0 ? '−' : ''}${Math.abs(cp).toFixed(1)}`
}

function evalColor(line: EngineLine | undefined, whiteToMove: boolean): string {
  if (!line) return '#6B6B6B'
  const raw = line.mate !== undefined
    ? (line.mate > 0 ? 1 : -1)
    : (line.cp ?? 0) / 100
  const forWhite = whiteToMove ? raw : -raw
  if (forWhite > 0.5) return '#4ade80'
  if (forWhite < -0.5) return '#FB7185'
  return '#A0A0A0'
}

/**
 * Variaţia motorului, tradusă în notaţie românească, din poziţia dată.
 *
 * `chess.js` ARUNCĂ eroare la o mutare ilegală, nu întoarce `null`. Iar funcţia
 * asta e apelată în timpul randării: o excepţie aici dărâmă toată pagina, nu
 * doar caseta cu variante. S-a şi întâmplat — ecran negru după una-două mutări.
 *
 * Cauza de fond e reparată în `useStockfish` (căutările nu se mai suprapun),
 * dar plasa rămâne: o funcţie de randare nu trebuie să poată strica pagina,
 * indiferent ce primeşte de la motor.
 */
function lineToSan(fen: string, uciMoves: string[], max = 6): string[] {
  const out: string[] = []
  try {
    const game = new Chess(fen)
    for (const uci of uciMoves.slice(0, max)) {
      const mv = game.move({
        from: uci.slice(0, 2),
        to: uci.slice(2, 4),
        promotion: uci.length > 4 ? uci[4] : undefined,
      })
      if (!mv) break
      out.push(translateNotation(mv.san))
    }
  } catch {
    // Variantă care nu se potriveşte cu poziţia: arătăm cât am apucat să citim.
  }
  return out
}

/**
 * Tabla de analiză.
 *
 * Muţi liber, pentru ambele culori, iar motorul evaluează în timp real şi arată
 * primele trei continuări. E locul unde poţi verifica „dar dacă jucam aici?"
 * fără să pierzi o partidă ca să afli.
 *
 * Motorul rulează în browserul tău, nu pe server: nu costă nimic şi nu are
 * limită zilnică.
 */
export function AnalysisPage() {
  const { analyze } = useStockfish()
  const { lightSquareStyle, darkSquareStyle } = useBoardTheme()

  // Antrenorul de deschideri trimite aici poziţia de pe tabla lui („Analizează
  // poziţia"), cu `?fen=` şi `?orientare=negru`. Citite o singură dată, la
  // deschidere: după aceea poziţia de plecare e a paginii, nu a linkului.
  const [searchParams] = useSearchParams()
  const [deschidere] = useState(() => deschidereDinLink(searchParams))
  const startFen = deschidere.startFen
  const [plies, setPlies] = useState<Ply[]>(deschidere.plies)
  const [cursor, setCursor] = useState(deschidere.plies.length)   // 0 = poziţia de plecare
  const [flipped, setFlipped] = useState(() => searchParams.get('orientare') === 'negru')
  const [engineOn, setEngineOn] = useState(true)
  // Rezultatele poartă poziţia din care au ieşit. Aşa cele de la poziţia
  // anterioară se ignoră singure, fără să trebuiască golite la fiecare mutare —
  // golirea ar fi însemnat `setState` sincron în efect, adică o randare în plus
  // la fiecare pas.
  const [engine, setEngine] = useState<{ fen: string; lines: EngineLine[]; depth: number }>({
    fen: '', lines: [], depth: 0,
  })

  const currentFen = cursor === 0 ? startFen : plies[cursor - 1].fen
  const whiteToMove = currentFen.includes(' w ')

  const fresh = engine.fen === currentFen
  const lines = fresh ? engine.lines : []
  const depth = fresh ? engine.depth : 0

  // Motorul e un sistem extern: pornim la schimbarea poziţiei şi oprim la
  // curăţare. `setState` se cheamă din callback-ul lui, nu în corpul efectului.
  useEffect(() => {
    if (!engineOn) return
    return analyze(currentFen, { multiPv: MULTI_PV, depth: DEPTH }, (ls, d) => {
      setEngine({ fen: currentFen, lines: ls, depth: d })
    })
  }, [currentFen, engineOn, analyze])

  const play = useCallback((from: string, to: string, promovare?: string): boolean => {
    const game = new Chess(currentFen)
    let mv
    try {
      mv = game.move({ from, to, promotion: promovare ?? 'q' })
    } catch {
      return false
    }
    if (!mv) return false

    setPlies(prev => [
      // O mutare nouă dintr-o poziţie din trecut taie ce urma. Fără asta ar
      // rămâne în listă mutări care nu mai au legătură cu poziţia de pe tablă.
      ...prev.slice(0, cursor),
      { san: mv.san, from: mv.from, to: mv.to, fen: game.fen() },
    ])
    setCursor(c => c + 1)
    return true
  }, [currentFen, cursor])

  // La promovare alegi piesa (usePromovare); restul mutărilor merg direct.
  const promovare = usePromovare(currentFen, play)
  const onPieceDrop = promovare.laDrop

  const squareStyles = useMemo(() => {
    if (cursor === 0) return {}
    const p = plies[cursor - 1]
    return {
      [p.from]: { backgroundColor: 'rgba(226,179,64,0.35)' },
      [p.to]: { backgroundColor: 'rgba(226,179,64,0.6)' },
    }
  }, [cursor, plies])

  /** Mutările grupate pe rânduri: [număr, alb, negru]. */
  const rows = useMemo(() => {
    const out: { no: number; white?: { san: string; ply: number }; black?: { san: string; ply: number } }[] = []
    // Dintr-o poziţie primită prin link, prima mutare poate fi a negrului, iar
    // numerotarea porneşte de la mutarea scrisă în poziţie, nu de la 1.
    const [, laMutare, , , , nrMutare] = startFen.split(' ')
    const decalaj = laMutare === 'b' ? 1 : 0
    const primul = parseInt(nrMutare ?? '1', 10) || 1
    plies.forEach((p, i) => {
      const j = i + decalaj
      const no = primul + Math.floor(j / 2)
      if (j % 2 === 0) out.push({ no, white: { san: p.san, ply: i + 1 } })
      else {
        let row = out[out.length - 1]
        if (!row || row.no !== no) { row = { no }; out.push(row) }
        row.black = { san: p.san, ply: i + 1 }
      }
    })
    return out
  }, [plies, startFen])

  function reset() {
    setPlies([])
    setCursor(0)
  }

  const best = lines[0]

  // „Înainte" (2026-12-14): prin mutările deja făcute, iar de la ultima încolo
  // joacă prima continuare a motorului, cea de sus din listă.
  const mutareaMotorului = engineOn && depth >= ADANCIME_PENTRU_INAINTE ? best?.pv[0] : undefined
  const poateInainte = cursor < plies.length || mutareaMotorului !== undefined
  const inainte = () => {
    if (cursor < plies.length) setCursor(cursor + 1)
    else if (mutareaMotorului) play(mutareaMotorului.slice(0, 2), mutareaMotorului.slice(2, 4), mutareaMotorului[4])
  }
  const inapoi = () => setCursor(c => Math.max(0, c - 1))

  // Săgeţile de la tastatură fac acelaşi lucru ca butoanele. Ascultătorul se
  // pune o singură dată şi cheamă mereu varianta curentă a funcţiilor.
  const taste = useRef({ inainte, inapoi })
  useEffect(() => { taste.current = { inainte, inapoi } })
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.target instanceof HTMLElement && e.target.closest('input, textarea, select, [contenteditable="true"]')) return
      if (e.key === 'ArrowLeft') { e.preventDefault(); taste.current.inapoi() }
      else if (e.key === 'ArrowRight') { e.preventDefault(); taste.current.inainte() }
    }
    window.addEventListener('keydown', onKey)
    return () => window.removeEventListener('keydown', onKey)
  }, [])

  return (
    <div className="space-y-4">
      {/* Titlul stă în bara shell-ului; aici rămâne doar subtitlul */}
      <p className="text-sm text-[#6B6B6B]">
        Analiza poziției de pe tablă. Cifra arată cine stă mai bine: cu plus,
        albul; cu minus, negrul. Cu cât e mai departe de zero, cu atât avantajul
        e mai mare. Prima continuare din listă e cea mai bună mutare pentru cine
        e la mutare.
      </p>

      <div className="flex flex-col gap-4 xl:flex-row xl:items-start">
        {/* Tabla */}
        <div
          className="mx-auto w-full min-w-0 xl:mx-0"
          style={{ maxWidth: 'min(var(--board-max), 100%)' }}
        >
          <div className="relative overflow-hidden rounded-xl border border-[#2A2A2A]">
            <Chessboard
              options={{
                position: currentFen,
                onPieceDrop,
                allowDragging: !promovare.asteapta,
                boardOrientation: flipped ? 'black' : 'white',
                boardStyle: { borderRadius: 0 },
                lightSquareStyle,
                darkSquareStyle,
                squareStyles,
              }}
            />
            {promovare.alegere}
          </div>

          {/* Navigare */}
          <div className="mt-2 flex items-center gap-1">
            <NavBtn label="La început" onClick={() => setCursor(0)} disabled={cursor === 0}>
              <SkipBack className="h-4 w-4" />
            </NavBtn>
            <NavBtn label="Înapoi" onClick={inapoi} disabled={cursor === 0}>
              <ChevronLeft className="h-4 w-4" />
            </NavBtn>
            <NavBtn
              label={cursor < plies.length ? 'Înainte' : 'Joacă cea mai bună mutare a motorului'}
              onClick={inainte}
              disabled={!poateInainte}
            >
              <ChevronRight className="h-4 w-4" />
            </NavBtn>
            <NavBtn label="La final" onClick={() => setCursor(plies.length)} disabled={cursor >= plies.length}>
              <SkipForward className="h-4 w-4" />
            </NavBtn>

            <span className="ml-2 text-xs tabular-nums text-[#6B6B6B]">
              {cursor} / {plies.length}
            </span>

            <div className="ml-auto flex items-center gap-1">
              <NavBtn label="Întoarce tabla" onClick={() => setFlipped(f => !f)}>
                <FlipVertical2 className="h-4 w-4" />
              </NavBtn>
              <NavBtn label="De la capăt" onClick={reset} disabled={plies.length === 0}>
                <RotateCcw className="h-4 w-4" />
              </NavBtn>
            </div>
          </div>
        </div>

        {/* Motorul */}
        <div className="w-full space-y-3 xl:w-80 xl:flex-shrink-0">
          <Card className="p-4">
            <div className="mb-3 flex items-start justify-between gap-3">
              <div>
                <p className="text-xs uppercase tracking-wider text-[#6B6B6B]">
                  {whiteToMove ? 'Albul mută' : 'Negrul mută'}
                </p>
                <p
                  className="font-display text-3xl font-bold tabular-nums"
                  style={{ color: evalColor(best, whiteToMove) }}
                >
                  {engineOn ? formatEval(best, whiteToMove) : '—'}
                </p>
              </div>

              <button
                onClick={() => setEngineOn(v => !v)}
                aria-label={engineOn ? 'Oprește motorul' : 'Pornește motorul'}
                className={[
                  'flex items-center gap-1.5 rounded-lg border px-2.5 py-1.5 text-xs transition-colors',
                  engineOn
                    ? 'border-[rgba(45,212,191,0.4)] bg-[rgba(45,212,191,0.1)] text-[#2DD4BF]'
                    : 'border-[#2A2A2A] text-[#6B6B6B] hover:text-[#A0A0A0]',
                ].join(' ')}
              >
                <Cpu className="h-3.5 w-3.5" />
                {engineOn ? 'Pornit' : 'Oprit'}
              </button>
            </div>

            {engineOn && (
              <p className="mb-3 text-xs text-[#6B6B6B]">
                Stockfish 18 · adâncime {depth || '…'}
              </p>
            )}

            {engineOn ? (
              <div className="space-y-1.5">
                <p className="text-xs uppercase tracking-wider text-[#6B6B6B]">
                  Cele mai bune continuări
                </p>
                {lines.length === 0 ? (
                  <p className="text-sm text-[#6B6B6B]">Se calculează…</p>
                ) : (
                  lines.map(line => {
                    const san = lineToSan(currentFen, line.pv)
                    if (san.length === 0) return null
                    return (
                      <button
                        key={line.multipv}
                        onClick={() => {
                          const uci = line.pv[0]
                          if (uci) play(uci.slice(0, 2), uci.slice(2, 4))
                        }}
                        className="flex w-full items-baseline gap-2 rounded-lg border border-[#2A2A2A] bg-[#141414] px-2.5 py-2 text-left transition-colors hover:border-[#3A3A3A]"
                      >
                        <span
                          className="flex-shrink-0 rounded px-1.5 py-0.5 font-mono text-xs font-bold"
                          style={{
                            color: evalColor(line, whiteToMove),
                            backgroundColor: '#1A1A1A',
                          }}
                        >
                          {formatEval(line, whiteToMove)}
                        </span>
                        <span className="min-w-0 truncate font-mono text-sm text-[#A0A0A0]">
                          {san.join(' ')}
                        </span>
                      </button>
                    )
                  })
                )}
              </div>
            ) : (
              <p className="text-sm text-[#6B6B6B]">
                Motorul e oprit. Pornește-l ca să vezi evaluarea.
              </p>
            )}
          </Card>

          {/* Lista de mutări */}
          <Card className="p-4">
            <p className="mb-2 text-xs uppercase tracking-wider text-[#6B6B6B]">Mutările</p>
            {plies.length === 0 ? (
              <p className="text-sm text-[#6B6B6B]">
                Mută o piesă ca să începi.
              </p>
            ) : (
              <div className="max-h-64 space-y-0.5 overflow-y-auto font-mono text-sm">
                {rows.map(row => (
                  <div key={row.no} className="flex items-baseline gap-2">
                    <span className="w-7 flex-shrink-0 text-right text-xs text-[#4A4A4A]">
                      {row.no}.
                    </span>
                    {([row.white, row.black] as const).map((half, i) =>
                      half ? (
                        <button
                          key={i}
                          onClick={() => setCursor(half.ply)}
                          className={[
                            'min-w-16 rounded px-1.5 py-0.5 text-left transition-colors',
                            cursor === half.ply
                              ? 'bg-[rgba(226,179,64,0.18)] text-[#E2B340]'
                              : 'text-[#A0A0A0] hover:bg-[#1F1F1F] hover:text-[#F0F0F0]',
                          ].join(' ')}
                        >
                          {translateNotation(half.san)}
                        </button>
                      ) : (
                        <span key={i} className="min-w-16" />
                      )
                    )}
                  </div>
                ))}
              </div>
            )}
          </Card>
        </div>
      </div>
    </div>
  )
}

function NavBtn({
  children, label, onClick, disabled,
}: {
  children: React.ReactNode
  label: string
  onClick: () => void
  disabled?: boolean
}) {
  return (
    <button
      type="button"
      aria-label={label}
      onClick={onClick}
      disabled={disabled}
      className="rounded-lg border border-[#2A2A2A] bg-[#141414] p-2 text-[#A0A0A0] transition-colors hover:border-[#3A3A3A] hover:text-[#F0F0F0] disabled:opacity-30 disabled:hover:border-[#2A2A2A]"
    >
      {children}
    </button>
  )
}
