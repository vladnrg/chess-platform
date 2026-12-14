import { useLayoutEffect, useState } from 'react'

/**
 * Dacă în dreapta elementului rămân cel puţin `latime` pixeli liberi până la
 * marginea zonei de pagină (`main`), pe ecran lat (≥1024px). Se remăsoară la
 * redimensionare.
 *
 * Folosit pentru mini-tabla de la începutul capitolului, care stă în afara
 * balonului doar dacă are loc. Un prag fix de lăţime nu ajunge: pe un ecran
 * înalt, tabla mare e mai lată şi mănâncă locul (la 1280×1024, mini-tabla ar
 * fi ieşit cu ~40px din pagină). Ce stă acolo e aşezat absolut, deci nu poate
 * schimba măsurătoarea.
 */
export function useLocInDreapta(e: HTMLElement | null, latime: number) {
  const [are, setAre] = useState(false)
  useLayoutEffect(() => {
    const pagina = e?.closest('main')
    if (!e || !pagina) return
    const masoara = () => {
      const p = pagina.getBoundingClientRect()
      setAre(window.innerWidth >= 1024 && e.getBoundingClientRect().right + latime <= p.left + pagina.clientWidth)
    }
    masoara()
    const ro = new ResizeObserver(masoara)
    ro.observe(pagina)
    ro.observe(e)
    window.addEventListener('resize', masoara)
    return () => { ro.disconnect(); window.removeEventListener('resize', masoara) }
  }, [e, latime])
  return are
}
