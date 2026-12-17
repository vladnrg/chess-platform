import { useQuery } from '@tanstack/react-query'
import { Award } from 'lucide-react'
import { supabase } from '@/lib/supabase'
import { useAuth } from '@/hooks/useAuth'
import { insigna, ordineInsigna } from '@/lib/insigne'
import { Card, CardContent } from '@/components/ui/Card'

/** Insignele câştigate cu deschiderile din cursuri, aplicate în partide clasate. */
export function Insigne() {
  const { user } = useAuth()

  const { data } = useQuery({
    queryKey: ['insigne', user?.id],
    enabled: !!user,
    queryFn: async () => {
      const { data: randuri } = await supabase
        .from('user_badges')
        .select('*')
        .eq('user_id', user!.id)
      const lista = randuri ?? []
      const idCursuri = lista.map(r => r.course_id).filter((id): id is string => !!id)
      const { data: cursuri } = idCursuri.length
        ? await supabase.from('courses').select('id, title').in('id', idCursuri)
        : { data: [] as { id: string; title: string }[] }
      const titlu = Object.fromEntries((cursuri ?? []).map(c => [c.id, c.title]))
      return lista
        .map(r => ({ cheie: r.badge, data: r.awarded_at, ...insigna(r.badge, r.course_id ? titlu[r.course_id] : null) }))
        .sort((a, b) => ordineInsigna(a.cheie) - ordineInsigna(b.cheie) || a.data.localeCompare(b.data))
    },
  })

  return (
    <Card>
      <CardContent className="p-5 space-y-3">
        <h2 className="font-semibold text-[#F0F0F0]">Insigne</h2>
        {!data?.length ? (
          <p className="text-sm text-[#A0A0A0]">
            Încă nicio insignă. Joacă o partidă clasată în care faci cel puțin 10 mutări exact ca într-un capitol
            parcurs la cursuri: primești XP dublu și prima insignă.
          </p>
        ) : (
          <ul className="space-y-2">
            {data.map(i => (
              <li key={i.cheie} className="flex items-start gap-3">
                <Award className="mt-0.5 h-5 w-5 shrink-0 text-[#E2B340]" />
                <div>
                  <p className="text-sm font-semibold text-[#F0F0F0]">{i.titlu}</p>
                  <p className="text-xs text-[#6B6B6B]">{i.descriere}</p>
                </div>
              </li>
            ))}
          </ul>
        )}
      </CardContent>
    </Card>
  )
}
