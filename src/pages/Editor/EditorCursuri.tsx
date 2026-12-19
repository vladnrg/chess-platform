import { Link, Navigate } from 'react-router-dom'
import { useQuery } from '@tanstack/react-query'
import { supabase } from '@/lib/supabase'
import { incadrareDin, ordoneazaPeNivel } from '@/lib/capitole-curs'
import { useAuth } from '@/hooks/useAuth'
import { useEsteEditor } from '@/hooks/useEsteEditor'
import { Spinner } from '@/components/ui/Spinner'

/**
 * Editorul de cursuri, pagina de intrare: toate cursurile, cu capitolele lor.
 * Doar pentru conturile din `editori_cursuri` (migrarea 192).
 */
export function EditorCursuri() {
  const esteEditor = useEsteEditor()
  const { profile } = useAuth()
  const { data, isLoading } = useQuery({
    queryKey: ['editor-cursuri'],
    queryFn: async () => {
      const [{ data: cursuri }, { data: linii }] = await Promise.all([
        supabase.from('courses').select('id, title, slug, order_index').order('order_index'),
        supabase.from('opening_lines').select('id, course_id, variation_name, order_index, tip, variante, grup, popularitate_niveluri, popularitate_pe_rating').order('order_index'),
      ])
      return (cursuri ?? []).map(c => ({
        ...c,
        capitole: (linii ?? []).filter(l => l.course_id === c.id),
      })).filter(c => c.capitole.length > 0)
    },
    enabled: esteEditor === true,
  })

  if (esteEditor === undefined) return <div className="p-8"><Spinner /></div>
  if (!esteEditor) return <Navigate to="/courses" replace />

  return (
    <div className="mx-auto max-w-4xl px-4 py-6">
      <h1 className="text-2xl font-bold text-[#F0F0F0]">Editorul de cursuri</h1>
      <p className="mt-1 text-sm text-[#A0A0A0]">
        Alege un capitol. Acolo vezi fiecare balon cu tabla lui, scrii textul direct şi prelungeşti liniile mutând piesele.
      </p>
      {isLoading && <div className="mt-6"><Spinner /></div>}
      <div className="mt-6 space-y-6">
        {data?.map(curs => (
          <section key={curs.id}>
            <h2 className="text-lg font-semibold text-[#E2B340]">{curs.title}</h2>
            <ul className="mt-2 divide-y divide-[#2A2A2A] rounded-lg border border-[#2A2A2A] bg-[#141414]">
              {ordoneazaPeNivel(curs.capitole, incadrareDin(profile)).map((cap, i) => (
                <li key={cap.id}>
                  <Link to={`/editor/${cap.id}`} className="flex items-center justify-between px-4 py-2.5 text-[#E8E8E8] hover:bg-[#1C1C1C]">
                    <span>
                      <span className="mr-2 text-[#707070]">{i + 1}.</span>
                      {cap.variation_name}
                      {cap.tip === 'practica' && <span className="ml-2 text-xs text-[#A0A0A0]">(practică)</span>}
                    </span>
                    <span className="text-xs text-[#707070]">{1 + (Array.isArray(cap.variante) ? cap.variante.length : 0)} variante</span>
                  </Link>
                </li>
              ))}
            </ul>
          </section>
        ))}
      </div>
    </div>
  )
}
