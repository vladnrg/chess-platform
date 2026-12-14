import { useQuery } from '@tanstack/react-query'
import { supabase } from '@/lib/supabase'
import { useAuth } from './useAuth'

/**
 * Contul are tot conţinutul cursurilor deblocat? (migrarea 163, cerut pe
 * 2026-12-14 de utilizator, ca să verifice textele sărind de la un studiu la
 * altul.) Atunci nu există lacăte: nici ordinea paşilor din hartă, nici
 * studiile care aşteaptă după cel dinainte, nici cursurile Pro.
 *
 * Rândul se pune doar prin migrare; omul nu şi-l poate da singur.
 */
export function useContinutDeblocat(): boolean {
  const { user } = useAuth()
  const { data } = useQuery({
    queryKey: ['continut-deblocat', user?.id],
    queryFn: async () => {
      const { data } = await supabase
        .from('continut_deblocat')
        .select('user_id')
        .eq('user_id', user!.id)
        .maybeSingle()
      return !!data
    },
    enabled: !!user,
    staleTime: Infinity,
  })
  return data ?? false
}
