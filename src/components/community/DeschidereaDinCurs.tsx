import { Award, BookOpen } from 'lucide-react'
import type { Match } from '@/lib/supabase'
import { useDeschidereaDinCurs } from '@/hooks/useDeschidereaDinCurs'

/** „Ai jucat 11 mutări din Partida Italiană, Giuoco Piano. XP dublu!” plus insignele noi. */
export function MesajDeschidere({ match, meId, mic = false }: {
  match: Match
  meId: string | undefined
  mic?: boolean
}) {
  const { data } = useDeschidereaDinCurs(match, meId)
  if (!data) return null

  const amPierdut = match.result !== 'draw' && match.winner_id !== meId
  const unde = [data.curs, data.capitol, data.varianta !== 'Linia principală' ? `varianta ${data.varianta}` : '']
    .filter(Boolean)
    .join(', ')
  const rasplata = !data.xpAcordat
    ? ''
    : amPierdut ? ' +10 XP pentru deschidere.' : ' XP dublu!'

  return (
    <div className={mic ? 'mt-2 space-y-1.5' : 'mt-4 space-y-2'}>
      <p className={`flex items-start justify-center gap-1.5 text-[#E2B340] ${mic ? 'text-xs' : 'text-sm'}`}>
        <BookOpen className="mt-0.5 h-4 w-4 shrink-0" />
        <span>
          Ai jucat {data.mutari} mutări din {unde}.
          {rasplata && <strong className="font-semibold">{rasplata}</strong>}
        </span>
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
