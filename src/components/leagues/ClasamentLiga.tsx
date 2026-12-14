import type { ReactNode } from 'react'
import { ArrowDown, ArrowUp, ArrowUpDown, Star } from 'lucide-react'
import { LEAGUES } from '@/types'
import { useAuth } from '@/hooks/useAuth'
import { useClasamentLiga, useLeagueStanding, type RandClasament } from '@/hooks/useLeagueStanding'
import { LeagueBadge } from '@/components/leagues/LeagueBadge'
import { Spinner } from '@/components/ui/Spinner'
import { cn, formatXp, getLeagueConfig } from '@/lib/utils'

type Zona = 'promovare' | 'mentinere' | 'retrogradare'

/** Eticheta fiecărei zone, ca separatoarele de la Chessly („Demotion Zone” cu săgeţi). */
const ZONE: Record<Zona, { text: string; culoare: string; Sageata: typeof ArrowUp }> = {
  promovare: { text: 'Zona de promovare', culoare: '#4ade80', Sageata: ArrowUp },
  mentinere: { text: 'Zona de menţinere în ligă', culoare: '#A0A0A0', Sageata: ArrowUpDown },
  retrogradare: { text: 'Zona de retrogradare', culoare: '#FB7185', Sageata: ArrowDown },
}

function SeparatorZona({ zona }: { zona: Zona }) {
  const { text, culoare, Sageata } = ZONE[zona]
  return (
    <div className="flex items-center justify-center gap-2 py-2 text-xs font-semibold" style={{ color: culoare }}>
      <Sageata className="h-3.5 w-3.5" /> {text} <Sageata className="h-3.5 w-3.5" />
    </div>
  )
}

/**
 * Clasamentul ligii mele, ca la Chessly (cerut pe 2026-12-14): stemele ligilor
 * vecine sus, liga ta la mijloc, apoi randurile — locul, avatarul, numele, XP-ul
 * săptămânii — cu rândul tău evidenţiat şi zonele despărţite: promovare,
 * menţinere în ligă, retrogradare. Zonele vin de pe server (o treime sus, o
 * treime jos; Iniţiat fără retrogradare, Legendar fără promovare).
 *
 * `vecini`: doar randurile din jurul tău (în fereastra de după exersări);
 * fără el, toată liga (pagina Clasament).
 */
export function ClasamentLiga({ vecini, actiuneRand }: {
  vecini?: number
  /** Ceva în capătul randurilor celorlalţi (butonul de provocare, în pagină). */
  actiuneRand?: (rand: RandClasament) => ReactNode
}) {
  const { profile } = useAuth()
  const { data: randuri, isLoading } = useClasamentLiga()
  const { data: loc } = useLeagueStanding()

  if (!profile) return null
  if (isLoading) return <div className="flex justify-center py-10"><Spinner className="h-7 w-7" /></div>

  const liga = getLeagueConfig(profile.current_league)
  const idx = LEAGUES.findIndex(l => l.name === liga.name)
  const anterioara = LEAGUES[idx - 1]
  const urmatoarea = LEAGUES[idx + 1]

  const toate = randuri ?? []
  const n = toate.length
  const sus = loc?.promote_slots ?? 0
  const jos = loc?.relegate_slots ?? 0
  const zonaLa = (rank: number): Zona => rank <= sus ? 'promovare' : rank > n - jos ? 'retrogradare' : 'mentinere'

  let vazute = toate
  if (vecini != null) {
    const eu = Math.max(0, toate.findIndex(r => r.user_id === profile.id))
    const cate = vecini * 2 + 1
    const start = Math.max(0, Math.min(eu - vecini, n - cate))
    vazute = toate.slice(start, start + cate)
  }

  return (
    <div>
      {/* Stemele: liga de dedesubt, a ta (mare, luminată), cea de deasupra. */}
      <div className="flex items-end justify-center gap-3">
        {anterioara
          ? <LeagueBadge league={anterioara} dimmed className="h-12 w-12" />
          : <div className="h-12 w-12" />}
        <LeagueBadge league={liga} glow className="h-20 w-20" />
        {urmatoarea
          ? <LeagueBadge league={urmatoarea} dimmed className="h-12 w-12" />
          : <div className="h-12 w-12" />}
      </div>
      <h2 className="mt-4 text-center font-display text-lg font-semibold text-[#F0F0F0]">
        Liga <span style={{ color: liga.color }}>{liga.label}</span>
      </h2>

      {n === 0 ? (
        <p className="mt-4 text-center text-sm text-[#6B6B6B]">Încă nu e nimeni în liga ta.</p>
      ) : (
        <div className="mt-3 space-y-1 text-left">
          {vazute.map((rand, i) => {
            const zona = zonaLa(rand.rank)
            const eu = rand.user_id === profile.id
            const zonaNoua = i === 0 || zonaLa(vazute[i - 1].rank) !== zona
            return (
              <div key={rand.user_id}>
                {/* Fără separatoare când nu se mişcă nimeni (sub 3 jucători). */}
                {zonaNoua && (sus > 0 || jos > 0) && <SeparatorZona zona={zona} />}
                <div
                  className={cn(
                    'flex items-center gap-3 rounded-lg px-3 py-2',
                    eu ? 'border border-[#E2B340] bg-[#7A5A14]' : 'hover:bg-[#1A1A1A]',
                  )}
                >
                  <span className={cn('w-7 flex-shrink-0 text-center text-sm font-bold tabular-nums', eu ? 'text-[#F0F0F0]' : 'text-[#A0A0A0]')}>
                    {rand.rank}
                  </span>
                  <div className={cn(
                    'flex h-9 w-9 flex-shrink-0 items-center justify-center rounded-full text-xs font-bold',
                    eu ? 'bg-[#E2B340] text-[#0A0A0A]' : 'bg-[#2A2A2A] text-[#E2B340]',
                  )}>
                    {rand.username.slice(0, 2).toUpperCase()}
                  </div>
                  <div className="min-w-0 flex-1">
                    <p className="truncate text-sm font-semibold text-[#F0F0F0]">{rand.username}</p>
                    {rand.title && <p className={cn('truncate text-xs', eu ? 'text-[#F5D98B]' : 'text-[#E2B340]')}>{rand.title}</p>}
                  </div>
                  <span className="flex flex-shrink-0 items-center gap-1 text-sm font-semibold tabular-nums text-[#F0F0F0]">
                    {formatXp(rand.xp)} XP <Star className="h-4 w-4 fill-[#6CC24A] text-[#6CC24A]" />
                  </span>
                  {!eu && actiuneRand?.(rand)}
                </div>
              </div>
            )
          })}
        </div>
      )}
    </div>
  )
}
