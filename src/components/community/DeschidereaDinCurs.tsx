import { Award, BookOpen, Star } from 'lucide-react'
import type { Match } from '@/lib/supabase'
import { useDeschidereaDinCurs } from '@/hooks/useDeschidereaDinCurs'

/**
 * XP-ul câştigat în partidă, într-un câmp auriu cu steluţă. Acelaşi la victorie,
 * remiză sau înfrângere: arată doar cât a primit jucătorul, nu de ce.
 */
export function XpCastigat({ xp, mic = false }: { xp: number; mic?: boolean }) {
  if (xp <= 0) return null
  return (
    <div
      className={`inline-flex items-center rounded-full border border-[#E2B340]/50 bg-gradient-to-b from-[#E2B340]/20 to-[#E2B340]/5 shadow-[0_0_24px_rgba(226,179,64,0.18)] ${
        mic ? 'mt-2 gap-1.5 px-3 py-1' : 'mt-5 gap-2 px-5 py-2'
      }`}
      style={{ animation: 'pop-in 0.35s ease-out' }}
    >
      <Star className={`fill-[#E2B340] text-[#E2B340] ${mic ? 'h-4 w-4' : 'h-6 w-6'}`} />
      <span className={`font-display font-black tabular-nums text-[#F0C85A] ${mic ? 'text-sm' : 'text-2xl'}`}>
        +{xp} XP
      </span>
    </div>
  )
}

/** „Ai jucat 11 mutări din Partida Italiană, Giuoco Piano.” plus insignele noi. */
export function MesajDeschidere({ match, meId, mic = false }: {
  match: Match
  meId: string | undefined
  mic?: boolean
}) {
  const { data } = useDeschidereaDinCurs(match, meId)
  if (!data) return null

  const unde = [data.curs, data.capitol, data.varianta !== 'Linia principală' ? `varianta ${data.varianta}` : '']
    .filter(Boolean)
    .join(', ')

  return (
    <div className={mic ? 'mt-2 space-y-1.5' : 'mt-4 space-y-2'}>
      <p className={`flex items-start justify-center gap-1.5 text-[#C8C8C8] ${mic ? 'text-xs' : 'text-sm'}`}>
        <BookOpen className="mt-0.5 h-4 w-4 shrink-0 text-[#E2B340]" />
        <span>Ai jucat {data.mutari} mutări din {unde}.</span>
      </p>
      {data.insigneNoi.map(i => (
        <p
          key={i.cheie}
          className={`flex items-center justify-center gap-1.5 font-semibold text-[#F0F0F0] ${mic ? 'text-xs' : 'text-sm'}`}
        >
          <Award className="h-4 w-4 text-[#E2B340]" />
          Insignă nouă: {i.titlu}
        </p>
      ))}
    </div>
  )
}
