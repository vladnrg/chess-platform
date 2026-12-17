import { ActiveMatches, IncomingChallenges, PlayerBrowser } from '@/pages/LeaderboardPage'

/**
 * „Începe o partidă” (cerut pe 2026-12-17): butonul auriu din bara de sus duce
 * aici. Provocarea unui jucător stătea ascunsă în Clasament, la fila „Caută
 * jucători”; aici e tot ce ţine de o partidă: cele începute, provocările
 * primite şi jucătorii pe care îi poţi provoca.
 */
export function JoacaPage() {
  return (
    <div className="space-y-6">
      <div>
        <h1 className="font-display text-2xl font-bold text-[#F0F0F0]">Începe o partidă</h1>
        <p className="mt-1 text-sm text-[#6B6B6B]">
          Alege un jucător și apasă „Provoacă”: partida e de 5 minute, iar el are 10 minute să accepte.
          Poți provoca jucători din liga ta și din ligile vecine.
        </p>
      </div>

      <ActiveMatches />
      <IncomingChallenges />
      <PlayerBrowser />
    </div>
  )
}
