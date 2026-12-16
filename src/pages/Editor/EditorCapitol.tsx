import { useEffect, useMemo, useState, useCallback } from 'react'
import { Link, Navigate, useNavigate, useParams, useSearchParams } from 'react-router-dom'
import { useQuery } from '@tanstack/react-query'
import { Chess, type Square } from 'chess.js'
import { Chessboard, type Arrow } from 'react-chessboard'
import toast from 'react-hot-toast'
import { supabase } from '@/lib/supabase'
import { incarcaLinie, type TrainerLine } from '@/lib/trainer-line'
import { useEsteEditor } from '@/hooks/useEsteEditor'
import { useStockfish, type EngineLine } from '@/hooks/useStockfish'
import { useBoardTheme } from '@/hooks/useBoardTheme'
import { usePromovare } from '@/hooks/usePromovare'
import { CULORI_SAGETI, OPTIUNI_SAGETI } from '@/lib/sageti'
import { Spinner } from '@/components/ui/Spinner'
import {
  ADANCIME_EDITOR, evaluareSalvata, judecaMutarea, pozitiiVarianta, prefixComun,
  salveazaEvaluarea, type EvaluareMotor, type JudecataMutarii,
} from '@/lib/editor-curs'
import type { MarcajTabla, MarcajeMutari, OpeningLine } from '@/types'

/**
 * Editorul unui capitol (cerut pe 2026-12-16): fiecare balon al variantei cu
 * tabla lui, părerea motorului despre mutări şi textul, care se scrie direct
 * aici şi se salvează când ieşi din câmp. Sub baloane, tabla pe care se
 * prelungeşte varianta mutând piesele.
 *
 * Înainte, textele veneau pe capturi de ecran şi treceau prin migrări scrise de
 * mână; o singură variantă prelungită a durat o oră.
 */

const SAGEATA_MUTARE = 'rgba(226,179,64,0.9)'
const CAMP_CHEIE = 'rgba(236,72,153,0.7)'
const CONTROL = { alLui: 'rgba(21,128,61,0.8)', alMeu: 'rgba(185,28,28,0.75)', gol: 'rgba(59,130,246,0.65)' } as const

type Date = {
  linie: OpeningLine
  curs: { title: string; slug: string } | null
  /** Capitolele aceluiaşi curs, pentru alegerea de sus din listă. */
  capitole: { id: string; variation_name: string }[]
  principala: TrainerLine
  varianta: TrainerLine
}

export function EditorCapitol() {
  const esteEditor = useEsteEditor()
  const { lineId = '' } = useParams()
  const [parametri, setParametri] = useSearchParams()
  const v = Number(parametri.get('v') ?? 0) || 0
  const laSfarsit = parametri.get('pas') === 'final'
  const alegeVarianta = (i: number, final = false) => setParametri({ ...(i ? { v: String(i) } : {}), ...(final ? { pas: 'final' } : {}) })

  const { data, isLoading, refetch } = useQuery({
    queryKey: ['editor-capitol', lineId, v],
    queryFn: async (): Promise<Date | null> => {
      const { data: linie } = await supabase.from('opening_lines').select('*').eq('id', lineId).single()
      if (!linie) return null
      const { data: curs } = await supabase.from('courses').select('title, slug').eq('id', linie.course_id).single()
      const principala = await incarcaLinie('opening', 'guided', lineId, 0)
      const varianta = v > 0 ? await incarcaLinie('opening', 'guided', lineId, v) : principala
      if (!principala || !varianta) return null
      const { data: capitole } = await supabase.from('opening_lines').select('id, variation_name, order_index').eq('course_id', linie.course_id).order('order_index')
      return { linie: linie as OpeningLine, curs, capitole: capitole ?? [], principala, varianta }
    },
    enabled: esteEditor === true && !!lineId,
    staleTime: 0,
  })

  if (esteEditor === undefined) return <div className="p-8"><Spinner /></div>
  if (!esteEditor) return <Navigate to="/courses" replace />
  if (isLoading || !data) return <div className="p-8">{isLoading ? <Spinner /> : <p className="text-[#A0A0A0]">Capitolul nu a fost găsit.</p>}</div>

  return (
    <div className="mx-auto max-w-[1600px] px-4 py-6">
      <div className="mb-4 flex flex-wrap items-center gap-3">
        <Link to="/editor" className="text-sm text-[#A0A0A0] hover:text-[#E8E8E8]">← Toate cursurile</Link>
        <h1 className="text-xl font-bold text-[#F0F0F0]">{data.curs?.title} · {data.linie.variation_name}</h1>
        {data.curs && (
          <Link
            to={`/courses/${data.curs.slug}/guided/${lineId}${v ? `?v=${v}` : ''}`}
            className="ml-auto rounded-md border border-[#2A2A2A] px-3 py-1.5 text-sm text-[#E2B340] hover:bg-[#1C1C1C]"
          >
            Vezi varianta în curs
          </Link>
        )}
      </div>
      <div className="grid gap-6 lg:grid-cols-[230px_1fr]">
        <ListaVariante linie={data.linie} capitole={data.capitole} v={v} alege={alegeVarianta} />
        <EditorVarianta key={`${lineId}-${v}`} date={data} v={v} reincarca={() => { void refetch() }} vecine={vecine(data.linie, v, alegeVarianta, laSfarsit)} />
      </div>
    </div>
  )
}

/** Ordinea variantelor (pe studii, cum se parcurg în curs) şi vecinele celei deschise. */
function vecine(linie: OpeningLine, v: number, alege: (i: number, final?: boolean) => void, laSfarsit: boolean) {
  const toate = [0, ...(linie.variante ?? []).map((_, i) => i + 1)]
  const ordine = linie.studii?.length ? [...new Set([...linie.studii.flatMap(s => s.variante), ...toate])] : toate
  const loc = ordine.indexOf(v)
  const dinainte = loc > 0 ? ordine[loc - 1] : null
  const dupa = loc >= 0 && loc < ordine.length - 1 ? ordine[loc + 1] : null
  return {
    inapoi: dinainte === null ? null : () => alege(dinainte, true),
    inainte: dupa === null ? null : () => alege(dupa),
    laSfarsit,
  }
}

/** Variantele capitolului, pe studii când capitolul le are. */
function ListaVariante({ linie, capitole, v, alege }: { linie: OpeningLine; capitole: Date['capitole']; v: number; alege: (i: number) => void }) {
  const navigheaza = useNavigate()
  const nume = (i: number) => i === 0 ? 'Linia principală' : linie.variante?.[i - 1]?.nume ?? `Varianta ${i}`
  const toate = [0, ...(linie.variante ?? []).map((_, i) => i + 1)]
  const grupuri = linie.studii?.length ? linie.studii.map(s => ({ titlu: s.titlu, variante: s.variante })) : [{ titlu: '', variante: toate }]
  return (
    <nav className="space-y-4 lg:sticky lg:top-4 lg:max-h-[calc(100vh-2rem)] lg:overflow-y-auto">
      {capitole.length > 1 && (
        <label className="block">
          <span className="mb-1 block text-xs font-semibold uppercase tracking-wide text-[#707070]">Capitolul</span>
          <select
            value={linie.id}
            onChange={e => navigheaza(`/editor/${e.target.value}`)}
            className="w-full rounded-md border border-[#2A2A2A] bg-[#0E0E0E] px-2 py-1.5 text-sm text-[#E8E8E8] outline-none focus:border-[#E2B340]"
          >
            {capitole.map((c, i) => <option key={c.id} value={c.id}>{i + 1}. {c.variation_name}</option>)}
          </select>
        </label>
      )}
      {grupuri.map((g, gi) => (
        <div key={gi}>
          {g.titlu && <p className="mb-1 text-xs font-semibold uppercase tracking-wide text-[#707070]">{g.titlu}</p>}
          <ul className="space-y-0.5">
            {g.variante.map(i => (
              <li key={i}>
                <button
                  onClick={() => alege(i)}
                  className={`w-full rounded px-2 py-1 text-left text-sm ${i === v ? 'bg-[#2A2410] text-[#E2B340]' : 'text-[#C8C8C8] hover:bg-[#1C1C1C]'}`}
                >
                  {nume(i)}
                </button>
              </li>
            ))}
          </ul>
        </div>
      ))}
    </nav>
  )
}

/** Evaluările motorului pentru fiecare poziţie a variantei, făcute pe rând, una câte una. */
function useEvaluari(fenuri: string[], primaImportanta: number) {
  const { evalPosition } = useStockfish()
  // Doar evaluările făcute acum; cele de altădată se citesc din browser la randare.
  const [noi, setNoi] = useState<Record<string, EvaluareMotor>>({})

  useEffect(() => {
    let oprit = false
    // Întâi poziţiile de la despărţire încolo, cele pe care le editezi.
    const taietura = Math.max(0, primaImportanta - 1)
    const ordine = [...fenuri.slice(taietura), ...fenuri.slice(0, taietura)]
    void (async () => {
      for (const f of ordine) {
        if (oprit) return
        if (evaluareSalvata(f)) continue
        try {
          const e = await evalPosition(f, ADANCIME_EDITOR)
          if (oprit) return
          salveazaEvaluarea(f, e)
          setNoi(prev => ({ ...prev, [f]: e }))
        } catch {
          // O poziţie care nu se evaluează (motorul a întârziat) rămâne fără notă.
        }
      }
    })()
    return () => { oprit = true }
  }, [fenuri, primaImportanta, evalPosition])

  return useMemo(() => {
    const toate: Record<string, EvaluareMotor> = {}
    for (const f of fenuri) {
      const e = noi[f] ?? evaluareSalvata(f)
      if (e) toate[f] = e
    }
    return toate
  }, [fenuri, noi])
}

function EditorVarianta({ date, v, reincarca, vecine }: {
  date: Date
  v: number
  reincarca: () => void
  /** Variantele de dinainte şi de după, în ordinea studiilor; `laSfarsit` = deschide la final. */
  vecine: { inapoi: (() => void) | null; inainte: (() => void) | null; laSfarsit: boolean }
}) {
  const { linie, principala, varianta } = date
  const mutari = useMemo(() => varianta.moves_uci.split(' ').filter(Boolean), [varianta.moves_uci])
  const mutariPrincipale = useMemo(() => principala.moves_uci.split(' ').filter(Boolean), [principala.moves_uci])
  const despartire = v > 0 ? prefixComun(mutari, mutariPrincipale) : 0
  const pozitii = useMemo(() => pozitiiVarianta(mutari), [mutari])
  const culoare = linie.user_color
  const aNoastra = useCallback((p: number) => (p % 2 === 0) === (culoare === 'white'), [culoare])
  const fenuri = useMemo(() => pozitii.map(p => p.fen), [pozitii])
  const evaluari = useEvaluari(fenuri, despartire)

  const judeca = (p: number): JudecataMutarii | null => {
    const a = evaluari[pozitii[p]?.fen]
    const b = evaluari[pozitii[p + 1]?.fen]
    return a && b && mutari[p] ? judecaMutarea(pozitii[p].fen, mutari[p], a, b) : null
  }

  // Scrierea unui text, plus preluarea lui în variantele care trec prin aceeaşi
  // poziţie, cu aceeaşi mutare a noastră (regula din 2026-12-14: aceeaşi
  // poziţie, acelaşi text).
  const salveazaText = useCallback(async (varIdx: number, cheie: string, text: string) => {
    const { error } = await supabase.rpc('editor_text', { p_linie: linie.id, p_varianta: varIdx, p_cheie: cheie, p_text: text })
    if (error) throw new Error(error.message)
    if (varIdx > 0 && /^\d+$/.test(cheie)) {
      const k = Number(cheie)
      const ale = (linie.variante?.[varIdx - 1]?.moves_uci ?? '').split(' ').filter(Boolean)
      const preluate: string[] = []
      for (const [j, alta] of (linie.variante ?? []).entries()) {
        if (j + 1 === varIdx) continue
        const m = alta.moves_uci.split(' ').filter(Boolean)
        if (prefixComun(m, ale) < k + 2 || k < prefixComun(m, mutariPrincipale)) continue
        const r = await supabase.rpc('editor_text', { p_linie: linie.id, p_varianta: j + 1, p_cheie: cheie, p_text: text })
        if (!r.error) preluate.push(alta.nume)
      }
      if (preluate.length) toast.success(`Preluat şi în: ${preluate.join(', ')}`, { duration: 6000 })
    }
    reincarca()
  }, [linie, mutariPrincipale, reincarca])

  const textul = (cheie: string) => varianta.move_explanations?.[cheie] ?? ''
  // Unde stă textul unei chei: înainte de despărţire e al liniei principale.
  const proprietar = (k: number) => (v > 0 && k < despartire ? 0 : v)

  // Paşii: baloanele (câte unul înaintea fiecărei mutări a noastre) şi finalul.
  // Într-o variantă, baloanele de dinaintea despărţirii sunt ale liniei
  // principale, deja trecute: ascunse, cu un buton care le arată (2026-12-16).
  const [cuInceputul, setCuInceputul] = useState(false)
  const pasi = useMemo(() => {
    const rez: number[] = []
    for (let p = 0; p < mutari.length; p++) {
      if (!aNoastra(p)) continue
      if (v > 0 && !cuInceputul && p < despartire) continue
      rez.push(p)
    }
    rez.push(-1) // finalul
    return rez
  }, [mutari.length, aNoastra, v, cuInceputul, despartire])
  const [indice, setIndice] = useState(vecine.laSfarsit ? Number.MAX_SAFE_INTEGER : 0)
  const i = Math.min(indice, pasi.length - 1)

  const inapoi = useCallback(() => {
    if (i > 0) setIndice(i - 1)
    else vecine.inapoi?.()
  }, [i, vecine])
  const inainte = useCallback(() => {
    if (i < pasi.length - 1) setIndice(i + 1)
    else vecine.inainte?.()
  }, [i, pasi.length, vecine])

  // Săgeţile tastaturii mută între paşi, cât timp nu scrii într-un câmp.
  useEffect(() => {
    const laTasta = (e: KeyboardEvent) => {
      const t = e.target as HTMLElement | null
      if (t && (t.tagName === 'TEXTAREA' || t.tagName === 'INPUT' || t.isContentEditable)) return
      if (e.key === 'ArrowRight') { e.preventDefault(); inainte() }
      if (e.key === 'ArrowLeft') { e.preventDefault(); inapoi() }
    }
    window.addEventListener('keydown', laTasta)
    return () => window.removeEventListener('keydown', laTasta)
  }, [inainte, inapoi])

  const p = pasi[i]
  const eFinal = p === -1
  const ultima = pozitii.length - 1
  const kAdv = p - 1
  const cheieAdv = kAdv >= 0 ? String(kAdv) : String(p)
  const prop = eFinal ? v : proprietar(Number(cheieAdv))
  const textPropriu = !eFinal && kAdv >= 0 && textul(String(p)) ? textul(String(p)) : null
  const titlu = eFinal ? 'Finalul variantei' : `${kAdv >= 0 ? `${pozitii[kAdv].numerotat} / ` : ''}${pozitii[p].numerotat}`

  return (
    <div className="min-w-0">
      {/* Navigarea: paşii variantei, cu săgeţile de pe ecran sau de pe tastatură. */}
      <div className="mb-3 flex flex-wrap items-center gap-2">
        <button onClick={inapoi} disabled={i === 0 && !vecine.inapoi} className="rounded-md border border-[#2A2A2A] px-3 py-1.5 text-sm text-[#E8E8E8] hover:bg-[#1C1C1C] disabled:opacity-40">
          ← Înapoi
        </button>
        <button onClick={inainte} disabled={i === pasi.length - 1 && !vecine.inainte} className="rounded-md border border-[#2A2A2A] px-3 py-1.5 text-sm text-[#E8E8E8] hover:bg-[#1C1C1C] disabled:opacity-40">
          {i === pasi.length - 1 && vecine.inainte ? 'Varianta următoare →' : 'Înainte →'}
        </button>
        <span className="text-sm text-[#A0A0A0]">Pasul {i + 1} din {pasi.length} · săgeţile de pe tastatură merg şi ele</span>
        {v > 0 && despartire > 0 && (
          <button onClick={() => { setCuInceputul(c => !c); setIndice(0) }} className="ml-auto text-xs text-[#A0A0A0] underline-offset-2 hover:text-[#E8E8E8] hover:underline">
            {cuInceputul ? 'Ascunde începutul din linia principală' : 'Arată şi începutul din linia principală'}
          </button>
        )}
      </div>
      <div className="mb-4 flex flex-wrap gap-1">
        {pasi.map((q, j) => (
          <button
            key={q}
            onClick={() => setIndice(j)}
            className={`rounded px-2 py-0.5 text-xs ${j === i ? 'bg-[#2A2410] text-[#E2B340]' : 'text-[#A0A0A0] hover:bg-[#1C1C1C]'}`}
          >
            {q === -1 ? 'Final' : pozitii[q].numerotat}
          </button>
        ))}
      </div>

      <div className={`flex flex-col gap-5 rounded-lg border p-4 md:flex-row ${eFinal ? 'border-[#3A3420] bg-[#16140E]' : 'border-[#2A2A2A] bg-[#141414]'}`}>
        <TablaMica
          key={`tabla-${p}`}
          id={eFinal ? 'final' : `balon-${p}`}
          fen={pozitii[eFinal ? ultima : p].fen}
          orientare={culoare}
          marcaje={eFinal ? varianta.move_marks?.final : varianta.move_marks?.[String(p)]}
          fenControl={pozitii[eFinal ? ultima : p + 1]?.fen}
          culoare={culoare}
          mutare={eFinal ? undefined : mutari[p]}
          sagetiFinal={eFinal ? varianta.final_arrows ?? undefined : undefined}
        />
        <div className="w-full shrink-0 space-y-2 md:w-[346px]">
          <p className={`text-base font-semibold ${eFinal ? 'text-[#E2B340]' : 'text-[#E8E8E8]'}`}>
            {titlu}
            {prop !== v && <span className="ml-2 text-xs font-normal text-[#A0A0A0]">(din linia principală: schimbarea se vede în toate variantele)</span>}
          </p>
          {eFinal ? (
            <NotaPozitie evaluare={evaluari[pozitii[ultima].fen]} fen={pozitii[ultima].fen} />
          ) : (
            <>
              {kAdv >= 0 && <NotaMotor eticheta="Adversarul" judecata={judeca(kAdv)} />}
              <NotaMotor eticheta="Noi" judecata={judeca(p)} />
            </>
          )}
          {!eFinal && p === (culoare === 'white' ? 0 : 1) && varianta.intro && (
            <p className="text-xs text-[#E2B340]">La prima mutare, balonul arată introducerea capitolului, nu textul de aici.</p>
          )}
          {!eFinal && varianta.move_comments?.[String(p)] && (
            <p className="text-xs text-[#E2B340]">Balonul acesta foloseşte un text vechi din „move_comments”, care are întâietate: spune-i lui Claude să-l scoată.</p>
          )}
          {eFinal ? (
            <CampText
              key={`final-${v}-${varianta.final_text ?? ''}`}
              initial={varianta.final_text ?? ''}
              salveaza={t => salveazaText(v, 'final', t)}
              randuri={8}
            />
          ) : (
            <CampText
              key={`${prop}-${cheieAdv}-${textul(cheieAdv)}`}
              initial={textul(cheieAdv)}
              salveaza={t => salveazaText(proprietar(Number(cheieAdv)), cheieAdv, t)}
              randuri={6}
            />
          )}
          {textPropriu !== null && (
            <>
              <p className="text-xs text-[#A0A0A0]">A doua parte a balonului (text vechi, pus pe mutarea noastră):</p>
              <CampText
                key={`${proprietar(p)}-${p}-${textPropriu}`}
                initial={textPropriu}
                salveaza={t => salveazaText(proprietar(p), String(p), t)}
              />
            </>
          )}
          <p className="pt-2 text-xs text-[#707070]">
            Textul se salvează când ieşi din câmp. Un paragraf „---” începe o pagină nouă. Motorul: Stockfish, adâncime {ADANCIME_EDITOR}.
          </p>
        </div>
      </div>

      <Prelungire
        mutari={mutari}
        orientare={culoare}
        despartire={despartire}
        textePeste={(lung: number) => Object.keys(varianta.move_explanations ?? {}).filter(k => /^\d+$/.test(k) && Number(k) >= lung && Number(k) >= despartire).length}
        salveaza={async (noi: string[]) => {
          const { error } = await supabase.rpc('editor_mutari', { p_linie: linie.id, p_varianta: v, p_mutari: noi.join(' ') })
          if (error) throw new Error(error.message)
          reincarca()
        }}
      />
    </div>
  )
}

/** Un rând cu părerea motorului despre o mutare. */
function NotaMotor({ eticheta, judecata }: { eticheta: string; judecata: JudecataMutarii | null }) {
  if (!judecata) return <p className="text-xs text-[#707070]">{eticheta}: motorul calculează…</p>
  const { pierde, ceaMaiBuna, evalCeaMaiBuna, evalJucata } = judecata
  const culoare = pierde <= 30 ? 'text-[#4ADE80]' : pierde <= 100 ? 'text-[#FBBF24]' : 'text-[#FB7185]'
  return (
    <p className={`text-xs ${culoare}`}>
      {eticheta}: {pierde <= 30
        ? `cea mai bună sau la egalitate cu ea (${evalJucata})`
        : `pierde ${(pierde / 100).toFixed(1).replace('.', ',')}: motorul preferă ${ceaMaiBuna} (${evalCeaMaiBuna}, faţă de ${evalJucata})`}
    </p>
  )
}

/** Evaluarea poziţiei de la capăt, pentru cine e la mutare. */
function NotaPozitie({ evaluare, fen }: { evaluare?: EvaluareMotor; fen: string }) {
  if (!evaluare) return <p className="text-xs text-[#707070]">Motorul calculează…</p>
  const cine = fen.split(' ')[1] === 'w' ? 'albul' : 'negrul'
  const san = (() => { try { return new Chess(fen).move({ from: evaluare.best.slice(0, 2), to: evaluare.best.slice(2, 4), promotion: 'q' }).san } catch { return evaluare.best } })()
  const v = evaluare.mate !== undefined ? `mat în ${Math.abs(evaluare.mate)}` : (evaluare.cp / 100).toFixed(1).replace('.', ',')
  return <p className="text-xs text-[#A0A0A0]">La mutare: {cine}. Cea mai bună continuare: {san} ({v} pentru {cine}).</p>
}

/** Câmpul de text: se salvează la ieşire sau cu Ctrl+Enter. */
function CampText({ initial, salveaza, randuri = 3 }: { initial: string; salveaza: (t: string) => Promise<void>; randuri?: number }) {
  const [text, setText] = useState(initial)
  const [stare, setStare] = useState<'' | 'salvez' | 'salvat' | 'eroare'>('')
  const [eroare, setEroare] = useState('')

  const trimite = async () => {
    if (text.trim() === initial.trim()) return
    setStare('salvez')
    try {
      await salveaza(text)
      setStare('salvat')
    } catch (e) {
      setStare('eroare')
      setEroare(e instanceof Error ? e.message : String(e))
    }
  }

  return (
    <div>
      <textarea
        value={text}
        onChange={e => { setText(e.target.value); setStare('') }}
        onBlur={() => { void trimite() }}
        onKeyDown={e => { if (e.key === 'Enter' && (e.ctrlKey || e.metaKey)) void trimite() }}
        rows={Math.max(randuri, Math.ceil(text.length / 70))}
        placeholder="Fără text încă."
        className="w-full resize-y rounded-md border border-[#2A2A2A] bg-[#0E0E0E] p-2 text-[15px] leading-relaxed text-[#E8E8E8] outline-none focus:border-[#E2B340]"
      />
      <p className="h-4 text-xs">
        {stare === 'salvez' && <span className="text-[#A0A0A0]">Se salvează…</span>}
        {stare === 'salvat' && <span className="text-[#4ADE80]">Salvat ✓</span>}
        {stare === 'eroare' && <span className="text-[#FB7185]">Nu s-a salvat: {eroare}</span>}
        {stare === '' && text.trim() !== initial.trim() && <span className="text-[#FBBF24]">Nesalvat: se salvează când ieşi din câmp.</span>}
      </p>
      {/\[[^\]]*\]/.test(text) && (
        <p className="mt-1 text-xs text-[#60A5FA]">
          Ce e între [ ] e o notă pentru Claude: nu apare în curs, iar el o preia şi o şterge.
        </p>
      )}
    </div>
  )
}

/** Tabla unui balon: poziţia, mutarea noastră (aurie) şi marcajele textului. */
function TablaMica({ id, fen, orientare, marcaje, fenControl, culoare, mutare, sagetiFinal }: {
  id: string
  fen: string
  orientare: 'white' | 'black'
  marcaje?: MarcajeMutari[string]
  fenControl?: string
  culoare: 'white' | 'black'
  mutare?: string
  sagetiFinal?: { from: string; to: string; color?: 'green' | 'red' }[]
}) {
  const { lightSquareStyle, darkSquareStyle } = useBoardTheme()
  const pagini = marcaje?.pagini?.length ?? 0
  const [pagina, setPagina] = useState(0)
  const m: MarcajTabla | undefined = marcaje?.pagini?.[pagina] ?? marcaje

  const sageti: Arrow[] = []
  for (const s of m?.arrows ?? []) sageti.push({ startSquare: s.from, endSquare: s.to, color: CULORI_SAGETI[s.color ?? 'green'] })
  if (sagetiFinal && !marcaje?.pagini?.[pagina]) {
    for (const s of sagetiFinal) sageti.push({ startSquare: s.from, endSquare: s.to, color: CULORI_SAGETI[s.color ?? 'green'] })
  }
  if (mutare) sageti.push({ startSquare: mutare.slice(0, 2), endSquare: mutare.slice(2, 4), color: SAGEATA_MUTARE })

  const stiluri: Record<string, React.CSSProperties> = {}
  for (const c of m?.squares ?? []) stiluri[c] = { backgroundColor: CAMP_CHEIE }
  if (m?.control?.length && fenControl) {
    const tabla = new Chess(fenControl)
    const eu = culoare === 'white' ? 'w' : 'b'
    for (const c of m.control) {
      const piesa = tabla.get(c as Square)
      stiluri[c] = { backgroundColor: CONTROL[!piesa ? 'gol' : piesa.color === eu ? 'alMeu' : 'alLui'] }
    }
  }

  return (
    // self-start + aspect-square: în rândul flex, cutia se întindea cât textul de
    // alături, iar tabla ieşea mai înaltă decât lată, cu săgeţile pe lângă piese.
    // Mare, ca în curs (cerut pe 2026-12-16): cât încape pe înălţimea ecranului.
    <div className="min-w-0 flex-1 self-start">
      <div className="aspect-square w-full max-w-[calc(100vh-150px)]">
      <Chessboard
        options={{
          id: `editor-${id}`,
          position: fen,
          boardOrientation: orientare,
          allowDragging: false,
          arrows: sageti,
          arrowOptions: OPTIUNI_SAGETI,
          squareStyles: stiluri,
          boardStyle: { borderRadius: 4 },
          lightSquareStyle,
          darkSquareStyle,
        }}
      />
      </div>
      {pagini > 1 && (
        <div className="mt-1 flex items-center justify-center gap-1">
          {Array.from({ length: pagini }, (_, i) => (
            <button
              key={i}
              onClick={() => setPagina(i)}
              className={`rounded px-2 py-0.5 text-xs ${i === pagina ? 'bg-[#2A2410] text-[#E2B340]' : 'text-[#A0A0A0] hover:bg-[#1C1C1C]'}`}
            >
              Pagina {i + 1}
            </button>
          ))}
        </div>
      )}
    </div>
  )
}

/**
 * Prelungirea (sau scurtarea) variantei: muţi piesele pe tablă, sau alegi una
 * dintre continuările motorului, iar la „Salvează” mutările noi intră în curs.
 *
 * Ca pe pagina de Analiză (cerut pe 2026-12-16), lângă tablă stau cele mai bune
 * trei continuări ale lui Stockfish, iar pe tablă săgeţile primelor mutări: ca
 * să ştii ce recomanzi înainte să scrii textul.
 */
const ADANCIME_ANALIZA = 18
const SAGETI_MOTOR = ['rgba(45,212,191,0.9)', 'rgba(45,212,191,0.5)', 'rgba(45,212,191,0.3)']

/** Evaluarea unei linii din perspectiva albului, ca pe pagina de Analiză: „+1,9”, „M3”. */
function evalLinie(l: EngineLine, albMuta: boolean): { text: string; culoare: string } {
  if (l.mate !== undefined) {
    const m = albMuta ? l.mate : -l.mate
    return { text: `${m < 0 ? '−' : ''}M${Math.abs(m)}`, culoare: m > 0 ? '#4ADE80' : '#FB7185' }
  }
  const cp = ((albMuta ? l.cp : -(l.cp ?? 0)) ?? 0) / 100
  const text = `${cp > 0 ? '+' : cp < 0 ? '−' : ''}${Math.abs(cp).toFixed(1).replace('.', ',')}`
  return { text, culoare: cp > 0.5 ? '#4ADE80' : cp < -0.5 ? '#FB7185' : '#A0A0A0' }
}

/** Linia motorului cu numerele mutărilor: „11.O-O Cxd5 12.fxg7”. */
function linieNumerotata(fen: string, pv: string[], max = 8): string {
  return pozitiiVarianta(pv.slice(0, max), fen)
    .slice(0, -1)
    .map((p, i) => (i === 0 || p.fen.split(' ')[1] === 'w' ? p.numerotat : p.san))
    .join(' ')
}

function Prelungire({ mutari, orientare, despartire, textePeste, salveaza }: {
  mutari: string[]
  orientare: 'white' | 'black'
  despartire: number
  textePeste: (lungime: number) => number
  salveaza: (mutari: string[]) => Promise<void>
}) {
  const { lightSquareStyle, darkSquareStyle } = useBoardTheme()
  const { analyze } = useStockfish()
  const [ciorna, setCiorna] = useState<string[]>(mutari)
  const [lucreaza, setLucreaza] = useState(false)
  const pozitii = useMemo(() => pozitiiVarianta(ciorna), [ciorna])
  const fen = pozitii[pozitii.length - 1].fen
  const albMuta = fen.split(' ')[1] === 'w'
  const schimbat = ciorna.join(' ') !== mutari.join(' ')

  // Analiza continuă a poziţiei de la capătul ciornei. `setMotor` se cheamă din
  // callback-ul motorului, nu din corpul efectului.
  const [motor, setMotor] = useState<{ fen: string; linii: EngineLine[]; adancime: number }>({ fen: '', linii: [], adancime: 0 })
  useEffect(() => analyze(fen, { multiPv: 3, depth: ADANCIME_ANALIZA }, (linii, adancime) => setMotor({ fen, linii, adancime })), [fen, analyze])
  const linii = motor.fen === fen ? motor.linii : []
  const adancime = motor.fen === fen ? motor.adancime : 0

  const muta = useCallback((de: string, la: string, promovare?: string): boolean => {
    try {
      const mv = new Chess(fen).move({ from: de, to: la, promotion: promovare ?? 'q' })
      setCiorna(c => [...c, `${mv.from}${mv.to}${mv.promotion ?? ''}`])
      return true
    } catch {
      return false
    }
  }, [fen])
  const promovare = usePromovare(fen, muta)

  const sageti: Arrow[] = linii
    .map((l, i) => l.pv[0] ? { startSquare: l.pv[0].slice(0, 2), endSquare: l.pv[0].slice(2, 4), color: SAGETI_MOTOR[i] ?? SAGETI_MOTOR[2] } : null)
    .filter((s): s is Arrow => s !== null)
    // Prima mutare a motorului deasupra celorlalte.
    .reverse()

  const salveazaCiorna = async () => {
    const pierdute = textePeste(ciorna.length)
    if (ciorna.length < despartire) {
      toast.error('Varianta nu se poate scurta înainte de locul în care se desparte de linia principală.')
      return
    }
    if (pierdute > 0 && !window.confirm(`Varianta se scurtează, iar ${pierdute} ${pierdute === 1 ? 'text de după capătul nou se şterge' : 'texte de după capătul nou se şterg'}. Continui?`)) return
    setLucreaza(true)
    try {
      await salveaza(ciorna)
      toast.success('Mutările s-au salvat.')
    } catch (e) {
      toast.error(`Nu s-au salvat: ${e instanceof Error ? e.message : String(e)}`)
    } finally {
      setLucreaza(false)
    }
  }

  return (
    <section className="mt-8 rounded-lg border border-[#2A2A2A] bg-[#141414] p-4">
      <h2 className="text-lg font-semibold text-[#F0F0F0]">Prelungeşte sau scurtează varianta</h2>
      <p className="mt-1 text-sm text-[#A0A0A0]">
        Mută piesele pe tablă (pentru ambele culori) sau apasă pe una dintre continuările motorului. Nimic nu intră în curs până nu apeşi „Salvează mutările”.
        Pentru mutările noi apar apoi baloane goale, în care scrii textul.
      </p>
      <div className="mt-4 flex flex-col gap-5 md:flex-row">
        <div className="relative min-w-0 flex-1 self-start">
          <div className="aspect-square w-full max-w-[calc(100vh-150px)]">
            <Chessboard
              options={{
                id: 'editor-prelungire',
                position: fen,
                boardOrientation: orientare,
                onPieceDrop: promovare.laDrop,
                allowDragging: !promovare.asteapta && !lucreaza,
                arrows: sageti,
                arrowOptions: OPTIUNI_SAGETI,
                boardStyle: { borderRadius: 4 },
                lightSquareStyle,
                darkSquareStyle,
              }}
            />
          </div>
          {promovare.alegere}
        </div>
        <div className="w-full shrink-0 space-y-4 md:w-[346px]">
          <div className="rounded-lg border border-[#2A2A2A] bg-[#0E0E0E] p-3">
            <p className="text-xs uppercase tracking-wider text-[#6B6B6B]">{albMuta ? 'Albul mută' : 'Negrul mută'}</p>
            <p className="mb-2 text-xs text-[#6B6B6B]">Stockfish · adâncime {adancime || '…'} · cifra e pentru alb (cu minus: avantajul negrului)</p>
            <p className="mb-1.5 text-xs uppercase tracking-wider text-[#6B6B6B]">Cele mai bune continuări</p>
            {linii.length === 0 ? (
              <p className="text-sm text-[#6B6B6B]">Se calculează…</p>
            ) : (
              <div className="space-y-1.5">
                {linii.map(l => {
                  const ev = evalLinie(l, albMuta)
                  return (
                    <button
                      key={l.multipv}
                      onClick={() => { if (l.pv[0]) muta(l.pv[0].slice(0, 2), l.pv[0].slice(2, 4), l.pv[0][4]) }}
                      disabled={lucreaza}
                      title="Joacă prima mutare a liniei"
                      className="flex w-full items-baseline gap-2 rounded-lg border border-[#2A2A2A] bg-[#141414] px-2.5 py-2 text-left transition-colors hover:border-[#E2B340] disabled:opacity-50"
                    >
                      <span className="flex-shrink-0 rounded bg-[#1A1A1A] px-1.5 py-0.5 font-mono text-sm font-bold" style={{ color: ev.culoare }}>{ev.text}</span>
                      <span className="min-w-0 text-[15px] leading-snug text-[#C8C8C8]">{linieNumerotata(fen, l.pv)}</span>
                    </button>
                  )
                })}
              </div>
            )}
          </div>

          <div>
            <p className="mb-1 text-xs uppercase tracking-wider text-[#6B6B6B]">Mutările variantei</p>
            <p className="text-sm leading-relaxed text-[#C8C8C8]">
              {pozitii.slice(0, -1).map((p, i) => (
                <span key={i} className={i >= mutari.length || ciorna[i] !== mutari[i] ? 'font-semibold text-[#E2B340]' : ''}>
                  {i % 2 === 0 ? `${p.numerotat} ` : `${p.san} `}
                </span>
              ))}
            </p>
            {ciorna.length < mutari.length && (
              <p className="mt-1 text-sm text-[#FB7185]">Se scot {mutari.length - ciorna.length} {mutari.length - ciorna.length === 1 ? 'mutare' : 'mutări'} de la capăt.</p>
            )}
          </div>

          <div className="flex flex-wrap gap-2">
            <button onClick={() => setCiorna(c => c.slice(0, -1))} disabled={lucreaza || ciorna.length === 0} className="rounded-md border border-[#2A2A2A] px-3 py-1.5 text-sm text-[#E8E8E8] hover:bg-[#1C1C1C] disabled:opacity-50">
              Şterge ultima mutare
            </button>
            {schimbat && (
              <>
                <button onClick={() => { void salveazaCiorna() }} disabled={lucreaza} className="rounded-md bg-[#E2B340] px-3 py-1.5 text-sm font-semibold text-[#141414] hover:bg-[#EBC25A] disabled:opacity-50">
                  Salvează mutările
                </button>
                <button onClick={() => setCiorna(mutari)} disabled={lucreaza} className="rounded-md px-3 py-1.5 text-sm text-[#A0A0A0] hover:text-[#E8E8E8]">
                  Renunţă
                </button>
              </>
            )}
          </div>
        </div>
      </div>
    </section>
  )
}
