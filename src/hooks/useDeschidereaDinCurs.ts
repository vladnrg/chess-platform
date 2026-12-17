import { useQuery } from '@tanstack/react-query'
import { supabase, type Match } from '@/lib/supabase'
import { insigna } from '@/lib/insigne'

/**
 * XP-ul primit de jucător în partida asta. De la migrarea 219 fiecare îl are pe al lui
 * (white_xp / black_xp); partidele mai vechi au doar xp_awarded, dat câştigătorului
 * (sau amândurora, la remiză).
 */
export function xpulMeu(match: Match, meId: string | undefined): number {
  if (match.white_xp > 0 || match.black_xp > 0) {
    return match.white_id === meId ? match.white_xp : match.black_xp
  }
  const amCastigat = match.winner_id === meId
  return match.xp_awarded > 0 && (amCastigat || match.result === 'draw') ? match.xp_awarded : 0
}

interface Deschiderea {
  mutari: number
  curs: string
  capitol: string
  varianta: string
  xpAcordat: boolean
  insigneNoi: { cheie: string; titlu: string }[]
}

/** Deschiderea din curs pe care am jucat-o (cel puţin 10 mutări) şi insignele câştigate acum. */
export function useDeschidereaDinCurs(match: Match, meId: string | undefined) {
  const terminata = match.status === 'finished' && !!match.finished_at
  return useQuery({
    queryKey: ['deschiderea-din-curs', match.id, meId],
    enabled: terminata && !!meId,
    staleTime: Infinity,
    queryFn: async (): Promise<Deschiderea | null> => {
      const { data: d } = await supabase
        .from('match_openings')
        .select('*')
        .eq('match_id', match.id)
        .eq('user_id', meId!)
        .maybeSingle()
      if (!d) return null

      // Insignele se acordă în aceeaşi tranzacţie care încheie partida, deci au
      // exact ora ei de final.
      const final = new Date(match.finished_at!).getTime()
      const [{ data: curs }, { data: linie }, { data: insigne }] = await Promise.all([
        supabase.from('courses').select('title').eq('id', d.course_id).maybeSingle(),
        supabase.from('opening_lines').select('variation_name').eq('id', d.opening_line_id).maybeSingle(),
        supabase.from('user_badges').select('badge')
          .eq('user_id', meId!)
          .gte('awarded_at', new Date(final - 1000).toISOString())
          .lte('awarded_at', new Date(final + 1000).toISOString()),
      ])
      const titluCurs = curs?.title ?? 'curs'
      return {
        mutari: d.mutari,
        curs: titluCurs,
        capitol: linie?.variation_name ?? '',
        varianta: d.varianta,
        xpAcordat: d.xp_acordat,
        insigneNoi: (insigne ?? []).map(i => ({ cheie: i.badge, titlu: insigna(i.badge, titluCurs).titlu })),
      }
    },
  })
}
