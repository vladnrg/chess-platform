import { useQuery } from '@tanstack/react-query'
import { supabase } from '@/lib/supabase'
import { useAuth } from './useAuth'

/**
 * Contul poate folosi editorul de cursuri? (migrarea 192, cerut pe 2026-12-16.)
 * Rândul din `editori_cursuri` se pune doar prin migrare; scrierea propriu-zisă
 * o verifică oricum serverul, asta doar ascunde butoanele de la ceilalţi.
 */
export function useEsteEditor(): boolean | undefined {
  const { user } = useAuth()
  const { data } = useQuery({
    queryKey: ['este-editor', user?.id],
    queryFn: async () => {
      const { data } = await supabase
        .from('editori_cursuri')
        .select('user_id')
        .eq('user_id', user!.id)
        .maybeSingle()
      return !!data
    },
    enabled: !!user,
    staleTime: Infinity,
  })
  // `undefined` cât timp se încarcă: pagina editorului nu trebuie să-l trimită
  // pe editor înapoi doar fiindcă răspunsul n-a sosit încă.
  if (!user) return false
  return data
}
