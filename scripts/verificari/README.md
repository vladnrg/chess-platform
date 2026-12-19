# Verificări care rulează logica adevărată

Scripturi care importă **codul aplicaţiei**, nu o copie a lui, şi îl pun la
încercare pe banca live de puzzle-uri. Rostul lor e să prindă greşelile care nu
se văd la compilare: o probă care iese goală, un nivel calculat pe dos, o
repetiţie care se declanşează prea devreme.

Amândouă bug-urile din prima rulare au fost prinse aşa, nu din citit codul.

## Cum se rulează

```
node --experimental-strip-types --import ./scripts/verificari/register.mjs scripts/verificari/tactici.mjs
```

`register.mjs` + `alias-hook.mjs` rezolvă aliasul `@/` şi extensiile lipsă, ca
Node să poată importa direct din `src/` fără bundler.

## Ce acoperă `tactici.mjs`

- ce cartonaşe arată fiecare cufăr, şi că la master nu mai apare nicio temă cu nume;
- proba: zece poziţii, fără repetiţii, aceleaşi între rulări (ca progresul să se poată deduce);
- formatele de la master umplu traseul;
- harta punctelor slabe, pe încercări simulate din aceeaşi bandă de dificultate;
- repetiţia la interval: pragurile de 3 / 10 / 30 de zile;
- tema zilei: stabilă în aceeaşi zi, alta mâine, şi XP-ul dublu.

## Ce acoperă `exercitii-lectii.mjs`

```
node --experimental-strip-types --import ./scripts/verificari/register.mjs scripts/verificari/exercitii-lectii.mjs
```

Ia fiecare exerciţiu de mutat piesa din baza reală şi îi face mutarea declarată
corectă. Trece doar dacă mutarea e acceptată **şi** piesa chiar ajunge unde
trebuie — altfel „a mers" n-ar însemna nimic. Verificarea îşi citeşte tabla
singură din şirul FEN, cu totul altfel decât `mutare-pe-tabla.ts`, ca să nu
confirme aceeaşi greşeală de două ori.

A apărut după ce „mută tura de la a1 la h1" răspundea „Nu e mutarea potrivită"
la a1→h1: `chess.js` refuză poziţiile fără cei doi regi, iar tablele din lecţii
au pe ele doar piesa despre care e lecţia. Erau 14 exerciţii blocate din 21.

## Ce acoperă `ultima-mutare.mjs`

```
node --experimental-strip-types --import ./scripts/verificari/register.mjs scripts/verificari/ultima-mutare.mjs
```

Ia fiecare exerciţiu cu tablă din baza reală şi cere aplicaţiei ultima mutare a
adversarului — cea desenată acum pe tablă cu pătrate colorate şi o săgeată.
Mutarea nu e scrisă nicăieri: se deduce din câmpul de en passant al FEN-ului,
deci se poate deduce şi greşit fără să pice nimic la compilare. Verificarea
citeşte tabla singură din şirul FEN şi cere ca pe pătratul de sosire să stea
chiar un pion al culorii care tocmai a mutat, ca plecarea şi pătratul sărit să
fie libere, şi ca la mutare să fie acum celălalt.

Afişează şi lista exerciţiilor care arată ceva, ca să se vadă dintr-o privire
dacă apare unde trebuie (cele patru de la „En passant") şi nu apare unde n-are
ce căuta (tablele de învăţat, fără istorie).

## Ce acoperă `terminologie.mjs`

```
node --experimental-strip-types --import ./scripts/verificari/register.mjs scripts/verificari/terminologie.mjs
```

Cuvintele şi formele care n-au voie în conţinutul cursurilor. Deocamdată două:
piesa se numeşte **tura**, la feminin, nu „turnul"; iar mutarea care se iveşte
acum pe tablă se scrie la **prezent şi fără „tocmai"** — „negrul mută regele de
pe a8 pe b7", nu „negrul tocmai a mutat".

Regula a doua se agaţă de „tocmai" urmat de un verb de mutare, nu de perfectul
compus în sine: „albul a împins trei pioni" povesteşte cum s-a ajuns la poziţie,
şi acolo trecutul e forma potrivită. Din 41 de perechi găsite când regula
prindea orice perfect compus, 38 erau istorie scrisă corect. Nici „tocmai"
singur nu e interzis — „tocmai de aceea" n-are nicio treabă cu mutările.

Capătul de cuvânt e scris cu o privire înainte, nu cu `\b`: în JavaScript `\b`
se uită doar la litere ASCII, deci „mută\b" nu se potriveşte niciodată şi „albul
tocmai mută nebunul pe d3" a trecut nevăzut la prima trecere. Verbele româneşti
se termină prea des în ă, ş, ţ ca să meargă altfel.

Migrarea 022 curăţase deja tot ce era în bază la acea dată. Apoi au intrat
patru cursuri de deschideri, planurile de mijloc de partidă, capcanele şi
lecţia de promovare — şi cuvântul s-a întors de 178 de ori, în patru tabele.
Migrarea 101 le-a schimbat pe toate, cu tot cu acord („un turn adus acolo" →
„o tură adusă acolo"); verificarea asta e ca să nu mai fie nevoie de a treia
oară.

Se uită în **baza reală**, nu în fişiere: conţinutul se scrie cu migrări, dar
se citeşte de acolo, iar o migrare nouă poate aduce oricând cuvântul înapoi.

## Ce acoperă `mutari-cu-motorul.mjs`

```
node --experimental-strip-types --import ./scripts/verificari/register.mjs scripts/verificari/mutari-cu-motorul.mjs
```

`exercitii-lectii.mjs` întreabă dacă mutarea cerută e **primită** de aplicaţie.
Asta întreabă dacă e şi **bună**: fiecare mutare din fiecare exerciţiu trece
prin Stockfish (`motor.mjs`, motorul din `node_modules`, acelaşi cu cel din
browser) şi se compară cu cea mai bună mutare din poziţie — la deznodământ, nu
la cifră. „+5" în loc de „+8" e tot partidă câştigată; ce se semnalează e
mutarea care schimbă rezultatul.

A apărut fiindcă la „Promovarea pionului" cerinţa era „promovează-l pe cel
liber", iar mutarea cerută dădea dama pe loc: turnul negru ţinea tot rândul opt.
Poziţia era −4,23 pentru alb înainte de mutare şi nimic din cod n-avea cum să
observe — exerciţiul „funcţiona". La prima rulare a mai găsit două capturi en
passant care pierdeau partida, în altă lecţie.

Durează câteva minute şi raportează separat poziţiile pe care motorul nu le
poate judeca: tablele de învăţat din lecţiile de mişcare a pieselor n-au regi pe
ele, deci nu se poate spune despre ele ce e bine şi ce nu.

## Ce acoperă `raspunsurile-botului.mjs`

```
node --experimental-strip-types --import ./scripts/verificari/register.mjs scripts/verificari/raspunsurile-botului.mjs
```

`mutari-cu-motorul.mjs` întreabă dacă mutarea cerută de la elev e bună.
Răspunsurile pe care le dă adversarul între paşi nu le întreba nimeni — le juca
pur şi simplu. Aşa a ajuns exerciţiul „cursa pionilor" să spună „dacă pierzi o
singură mutare, pionul lui ajunge înaintea ta" în timp ce negrul îşi plimba
regele şi nu împingea pionul niciodată. Nu exista nicio cursă: albul câştiga
fiindcă adversarul făcea gafă după gafă.

Fiecare răspuns se cântăreşte faţă de cea mai bună mutare **din aceeaşi
căutare** — toate mutările legale, într-o singură listă MultiPV. Două căutări
separate nu se pot compara: la aceeaşi adâncime motorul vede matul când se uită
la o singură mutare şi nu-l vede când le cântăreşte pe toate, aşa că „mat în
−15" ajunge lângă „−58.84" şi orice răspuns pare gafă.

Rulează cu `--tot` ca să vezi fiecare răspuns lângă alternativele lui. Motorul
prinde predările, nu şi mutările la fel de bune dar fără noimă: la primul pas al
cursei, toate cele patru mutări legale sunt mat în −13, deci pentru el a-şi
plimba regele şi a-şi împinge pionul sunt acelaşi lucru. Aia rămâne judecata
celui care scrie lecţia.

## Ce acoperă `sageti-de-final.mjs`

```
node scripts/verificari/sageti-de-final.mjs
```

Regula din 2026-12-14: mutările numite în textul de final al unei variante
(ideile de după deschidere) se văd şi ca săgeţi pe tablă, verde pentru ale tale,
roşu pentru răspunsul adversarului. Verificarea citeşte toate finalurile din
baza reală (`opening_lines`, `variante`, `middlegame_plans`) şi semnalează
textele care numesc mutări, dar n-au `final_arrows`. Cu un fişier ca argument,
scrie acolo şi săgeţile propuse, ca bază pentru o migrare. Citirea e automată:
săgeţile propuse se citesc înainte de a fi scrise (vezi migrarea 162).

## Ce acoperă `campuri-tintite.mjs`

```
node scripts/verificari/campuri-tintite.mjs
```

Regula culorilor, lărgită pe 2026-12-15: orice câmp numit în text ca ţintit sau
pus sub presiune („ţinteşte pionul de pe h7”, „presiune pe d4”, „pune calul de pe
c3 sub presiune”) se vede pe tabla din dreptul textului: roz dacă stă o piesă pe
el, albastru (control) dacă e gol. Verificarea citeşte toate textele din baza
reală şi semnalează câmpurile nemarcate. „Ţintea” (la trecut) nu contează, iar la
„ţinteşte calul de pe f3, cel care apără d4” se ia doar f3. Cu un fişier ca
argument, scrie acolo propunerile, ca bază pentru o migrare (vezi migrarea 167).

## Ce acoperă `mutarile-cursurilor.mjs`

```
node scripts/verificari/mutarile-cursurilor.mjs
```

Trece prin motor fiecare mutare a noastră din cursurile de deschideri şi le
listează pe cele care pierd peste un pion. A apărut după ce linia principală de
la Apărarea Ungară cerea 9.a4, care pierdea nebunul (2026-12-19).
