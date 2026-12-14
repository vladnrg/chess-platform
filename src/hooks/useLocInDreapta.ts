import { useLayoutEffect, useState } from 'react'

/**
 * Câţi pixeli liberi rămân în dreapta elementului până la marginea zonei de
 * pagină (`main`), pe ecran lat (≥1024px; altfel 0). Se remăsoară la
 * redimensionare.
 *
 * Folosit pentru mini-tabla de la începutul capitolului, care stă în afara
 * balonului cât de mare încape. Un prag fix de lăţime nu ajunge: pe un ecran
 * înalt, tabla mare e mai lată şi mănâncă locul (la 1280×1024, o mini-tablă de
 * 160px ar fi ieşit cu ~40px din pagină). Ce stă acolo e aşezat absolut, deci
 * nu poate schimba măsurătoarea.
 */
export function useLocInDreapta(e: HTMLElement | null) {
  const [loc, setLoc] = useState(0)
  useLayoutEffect(() => {
    const pagina = e?.closest('main')
    if (!e || !pagina) return
    const masoara = () => {
      const p = pagina.getBoundingClientRect()
      setLoc(window.innerWidth >= 1024 ? Math.max(0, Math.floor(p.left + pagina.clientWidth - e.getBoundingClientRect().right)) : 0)
    }
    masoara()
    const ro = new ResizeObserver(masoara)
    ro.observe(pagina)
    ro.observe(e)
    window.addEventListener('resize', masoara)
    return () => { ro.disconnect(); window.removeEventListener('resize', masoara) }
  }, [e])
  return loc
}
