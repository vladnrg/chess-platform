/**
 * Regulile de scris pentru conţinutul cursurilor, într-un singur loc.
 *
 * Le folosesc `terminologie.mjs` (pe baza reală) şi verificarea flotei de
 * cursuri (`flota-cursuri/unelte/verifica.mjs`, pe fişierele de lucru), ca o
 * regulă schimbată aici să ajungă la amândouă. O copie s-ar învechi în tăcere.
 */

/** Ce nu se scrie, şi ce se scrie în loc. */
export const INTERZISE = [
  {
    // Fără linia de dialog în conţinut (cerut pe 2026-12-14; migrarea 157 a
    // scos ~3.500). În loc: punct şi propoziţie nouă, cu majusculă. Explicaţia
    // unei mutări nu mai începe cu „Nxb4 — ...", ci e o propoziţie: „Faci schimb
    // de nebuni cu adversarul pe b4." / „Capturezi ... prin Nxb4.". În titluri,
    // „: ". Liniuţa scurtă din intervale („a–h", „c3–d4") rămâne.
    ce: /—/g,
    // Doar în cursuri: evenimentele (quiz-uri, anunţuri) nu intră sub regulă.
    tabele: ['courses', 'lessons', 'opening_lines', 'middlegame_plans', 'opening_traps'],
    gresit: 'linia de dialog „—"',
    corect: 'punct şi propoziţie nouă cu majusculă; explicaţia mutării ca propoziţie („Capturezi nebunul prin Nxb4."); în titluri „: "',
  },
  {
    ce: /\b[Tt]urn(ul|ului|uri|urile|urilor)?\b/g,
    gresit: 'turn / turnul / turnuri',
    corect: 'tură / tura / ture (piesa e la feminin)',
  },
  {
    // Piesa se numeşte **dama**, termenul oficial în şahul românesc (de aici şi
    // litera D din notaţie). Utilizatorul, pe 2026-11-21: „vreau să înlocuim
    // peste tot în text cu «dama», fiindcă până la urmă acesta este termenul
    // oficial". Migrarea 122 a schimbat cele ~420 de apariţii din bază.
    ce: /(?<![A-Za-zĂÂÎŞŢȘȚăâîşţșț])[Rr]egin(ă|a|ei|e|ele|elor)(?![A-Za-zĂÂÎŞŢȘȚăâîşţșț])/g,
    gresit: 'regină / regina / reginei / reginele',
    corect: 'damă / dama / damei / damele',
  },
  {
    // „Apasă pe X" a ieşit din cursuri pe 2026-11-23 (migrarea 126). În loc,
    // prin rotaţie, ca textul să nu se repete: „ţinteşte X", „pune presiune pe
    // X", „pune (piesa de pe X) sub presiune". Câmpul numit primeşte roz.
    ce: /(?<![A-Za-zĂÂÎŞŢȘȚăâîşţșț])(apasă|apăsa|apăsând)(?![A-Za-zĂÂÎŞŢȘȚăâîşţșț])/gi,
    gresit: 'apasă pe X / va apăsa',
    corect: 'ţinteşte X / pune presiune pe X / pune (piesa de pe X) sub presiune, prin rotaţie',
  },
  {
    // Mutarea care se iveşte ACUM pe tablă se scrie la prezent şi fără „tocmai".
    // „Negrul tocmai a mutat regele de pe a8 pe b7" pune între elev şi tablă o
    // mutare terminată şi dusă, când de fapt el se uită la ea cum se face; iar
    // „tocmai" e un cuvânt în plus care spune ce se vede oricum. Rămâne „negrul
    // mută regele de pe a8 pe b7". Utilizatorul, pe 2026-08-27: „elimină
    // cuvântul «tocmai» din construcţii… pentru ce se iveşte acum pe tablă,
    // scrie verbul la prezent, fără «tocmai»".
    //
    // Regula se agaţă de „tocmai" urmat de un verb de mutare, la orice timp —
    // nu de perfectul compus în sine: „albul a împins trei pioni" povesteşte
    // cum s-a ajuns la poziţie, iar acolo trecutul e chiar forma potrivită.
    // Din cele 41 de perechi găsite când regula prindea orice perfect compus,
    // 38 erau istorie scrisă corect. Nici „tocmai" singur nu e interzis:
    // „tocmai de aceea" sau „tocmai fiindcă" n-au nicio treabă cu mutările.
    //
    // Capătul de cuvânt e scris cu o privire înainte, nu cu `\b`: în JavaScript
    // `\b` se uită doar la litere ASCII, iar „ă" nu e una — deci „mută\b" nu se
    // potriveşte niciodată, şi exact aşa a scăpat neprins „albul tocmai mută
    // nebunul pe d3" la prima trecere. Verbele româneşti se termină prea des în
    // ă, ş, ţ ca să meargă altfel.
    ce: /\btocmai\s+(([şșs]i-)?(a|au)\s+)?(mută|mutăm|împinge|impinge|joacă|capturează|ia|iau|promovează|avansează|retrage|sare|mutat|împins|impins|jucat|capturat|luat|promovat|avansat|retras|sărit|sarit)(?![A-Za-zĂÂÎŞŢȘȚăâîşţșț])/gi,
    gresit: '„tocmai" lipit de o mutare: tocmai mută / tocmai a mutat / tocmai împinge…',
    corect: 'doar verbul, la prezent: mută / împinge / ia',
  },
]
