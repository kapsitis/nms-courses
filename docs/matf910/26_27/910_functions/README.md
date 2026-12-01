# Funkcijas, to īpašības un funkcionālvienādojumi

**Tvērums.** Funkciju nosaka ne tikai formula: jāzina arī, kādus argumentus
tā pieņem un kādas vērtības tā var iegūt. Aplūkojam funkcijas reālos un
veselos skaitļos, kā arī attēlojumus starp galīgām kopām. Atlasei ir trīs
galvenie jautājumi:

1. Ko par funkciju var secināt no tās īpašībām: monotonitātes, periodiskuma,
   pāra vai nepāra simetrijas, injektivitātes vai sirjektivitātes?
2. Kā noteikt visas funkcijas, kas apmierina doto sakarību? Piemēram, ko
   vienādība $f(2x)=f(x)$ kopā ar nepārtrauktību pasaka par $f$?
3. Vai funkcijas ieviešana palīdz atrisināt uzdevumu, kura nosacījumā tā nav
   pieminēta? Piemēram, virkņu skaitu var apzīmēt ar $f(n)$ un iegūt
   sakarību starp $f(n+2)$, $f(n+1)$ un $f(n)$.

**Citu tematu robeža.** Taisnes slīpuma noteikšana, parabolas virsotnes
atrašana un konkrētas trigonometriskas, pakāpes, eksponentfunkcijas vai
logaritmiskas funkcijas aprēķini nav atlases mērķis. Turpretī jautājums,
vai dotu funkciju var izteikt kā lineāras un **periodiskas** funkcijas
summu, šeit iederas: periodiskā funkcija nav iepriekš dota ar formulu.

## SPARQL vaicājums

[Pilnais vaicājums](./problems.rq) atgriež pa vienai rindai katram uzdevuma
ID. Tas meklē gan nosacījumā (`problemText`), gan **katrā** piesaistītajā
atrisinājumā (`problemSolution` → `solutionText`). Nav vajadzīgas tēmu
birkas, un nav ierobežojumu pēc klases, gada, olimpiādes vai valodas.

Vaicājums meklē latviešu vārdu celmus (piem., `funkcij`, `attēlojum`,
`injek`), angļu terminus un matemātisku pierakstu, piemēram, $f(n)$,
$f\colon A\to B$ un $g(g(x))$. Vispārīgu trāpījumu, piemēram, vārdu
“funkcija”, neieskaita, ja tekstā vai uzdevuma nosacījumā atpazīta atsevišķa
funkciju saime. Savukārt tieša norāde uz funkcionālvienādojumu, kompozīciju
vai periodisku funkciju var saglabāt jauktu uzdevumu. Ar vārdu “periods” vien
nepietiek: periodiska ciparu virkne vēl nav uzdevums par funkcijām.

**Palaišana.** No `workspace` mapes PowerShell vidē ar `pyoxigraph` un
iestatītu `OXIGRAPH_DB_PATH`:

```powershell
python .\nms-courses\scripts\select_problems.py .\nms-courses\docs\matf910\26_27\910_functions\problems.rq
```

Ja krātuve nav aktuāla, var izmantot atsevišķu jaunu krātuvi, neaizstājot
koplietoto. Pirms vaicājuma izpilda šīs komandas tajā pašā PowerShell sesijā
(sk. arī [administrēšanas rokasgrāmatu](../../../../../eliozo-setup/ADMIN-GUIDE.md)):

```powershell
$env:OXIGRAPH_DB_PATH = Join-Path $env:TEMP ("eliozo-functions-" + [guid]::NewGuid())
python .\worksheet-generation-with-llms\scripts\eliozo_client.py ingest-rdf $env:OXIGRAPH_DB_PATH .\worksheet-generation-with-llms\scripts\setup\rdf_problems
```

## Atlases rezultāts

Pārbaudot visus 192 `rdf_problems` Turtle failus (6671 unikāls uzdevuma ID),
vaicājums atgrieza **153 kandidātus**. Abas skaitliskās kolonnas norāda,
kurā avotā atrasta pazīme, nevis uzdevuma grūtību vai atbilstības pakāpi.

| `nosacijums` | `atrisinajums` | Uzdevumu skaits |
|---:|---:|---:|
| 1 | 0 | 28 |
| 0 | 1 | 48 |
| 1 | 1 | 77 |

**Ar kuriem uzdevumiem sākt:**

| Uzdevuma ID | Kāpēc tas ir atlasē |
|---|---|
| `LV.AMO.1986.9.1` | Nepārtraukta funkcija apmierina $f(2x)=f(x)$. |
| `LV.NOL.1983.9.2` | Funkcionālvienādojumā dota sākumvērtība $f(1)=1$. |
| `LV.AMO.1992.10.4` | Jāatrod visas monotoni augošās funkcijas ar doto kompozīcijas īpašību. |
| `LV.AMO.2005.10.4` | Gan definīcijas apgabals, gan vērtību apgabals ir galīga kopa. |
| `LV.TST.1984.10.5` | Stingri augoša funkcija ar naturāliem argumentiem un vērtībām. |
| `LV.AMO.1974.11.3` | Lineāras un periodiskas funkcijas summa: apzināti saglabāts jaukts uzdevums. |
| `LV.VOL.1987.9.4` | Par funkcijām runā tikai atrisinājumā: identitāti pierāda, pārveidojot grafikus. |
| `LV.VOL.2003.11.4` | Tikai atrisinājumā ieviesta skaitīšanas funkcija $f(n)$. |

Pilnu, pēc ID sakārtotu sarakstu izdrukā vaicājums. Tā ir kandidātu atlase,
nevis visu 153 uzdevumu didaktisks vērtējums: funkcijas pieraksts var būt
palīgapzīmējums, un vārdos neizteiktu attēlojumu vai netipisku formulas
pierakstu meklēšana var nepamanīt.

## Uzdevumu iedalījums apakštēmās

Visi 153 atlasītie uzdevumi ir sadalīti 24 apakštēmās septiņās grupās. Grupas
sakārtotas no vienkāršākā uz sarežģītāko, un katru apakštēmu var izklāstīt
vienā nodarbībā:

* **A** — funkcijas jēdziens un vienkāršas īpašības (pamatskola, 10. klase);
* **B** — funkciju īpašības vienādojumos un novērtējumos;
* **C** — matemātiskās analīzes elementi (galvenokārt 1978.–1992. gada olimpiādes);
* **D** — kompozīcija un iterācijas;
* **E** — funkcionālvienādojumi;
* **F** — funkcionālnevienādības;
* **G** — funkcija kā palīglīdzeklis kombinatorikā un skaitļu teorijā.

Katrs uzdevums ierakstīts vienā apakštēmā — tajā, kur ir tā galvenā ideja.
Kodi (A1, A2, …) sakrīt ar [`problems2.rq`](./problems2.rq) izvadi.

### A1. Funkcijas jēdziens un grafiku lasīšana

Vai līkne ir funkcijas grafiks, kurš grafiks atbilst kurai formulai un ko par
koeficientiem var nolasīt no zīmējuma. Šeit ir arī vienkārša funkcijas
uzdošana ar formulu, kas apmierina dotos nosacījumus.

* `LV.AMO.1988.6.1`
* `LV.AMO.2002.7.1`
* `LV.NOL.1984.6.1`
* `LV.NOL.1992.8.1`
* `LV.SOL.1991.7.1`
* `LV.SOL.2004.8.1`
* `LV.SOL.2005.10.1`
* `LV.SOL.2006.9.1`
* `LV.SOL.2012.8.1`
* `LV.SOL.2014.8.3`
* `LV.VOL.1978.10.2`

### A2. Funkcijas galīgās kopās: skaitīšana, permutācijas, bijekcijas

Funkcija kā vērtību tabula: cik funkciju ir starp galīgām kopām, permutācijas
kā funkcijas un operāciju tabulas. Bijekcijas un involūcijas šeit kalpo kā
skaitīšanas rīks.

* `BBK2012.P1.116`
* `LV.AMO.2005.10.4`
* `LV.SOL.1989.6.2`
* `LV.SOL.2004.11.5`
* `LV.SOL.2015.8.1`
* `LV.TST.1990.9_10.1`
* `LV.VOL.1998.12.4`
* `WW.IMOSHL.2022.C5`

### A3. Modulis un pa daļām lineāras funkcijas

Grafiku pakāpeniski konstruē ar nobīdēm un atspoguļošanu. Tā risina
vienādojumus un nevienādības ar ligzdotiem moduļiem un meklē minimumu uz
lauztas līnijas.

* `LV.AMO.1975.9.3`
* `LV.AMO.2015.12.1`
* `LV.VOL.1979.9.2`
* `LV.VOL.1987.9.4`
* `LV.VOL.1999.11.1`
* `LV.VOL.2011.10.1`
* `LV.VOL.2018.11.1`

### A4. Vērtību kopa un ekstrēmi bez atvasinājuma

Jānoskaidro, kādas vērtības pieņem izteiksme vai funkcija. Palīdz pilnā
kvadrāta atdalīšana, funkcijas $x+k/x$ monotonitāte un koeficientu
novērtējums pēc vērtībām dotos punktos.

* `LV.SOL.1990.12.2`
* `LV.TST.1980.8_9.2`
* `LV.VOL.2009.10.4`
* `LV.VOL.2013.10.3`
* `LV.VOL.2020.12.2`

### B1. Monotonitāte vienādojumos, sistēmās un salīdzinājumos

Augoša funkcija dod saknes vienīgumu, ļauj sakārtot cikliskas sistēmas
mainīgos un salīdzināt vērtības. `LV.AMO.1999.12.1` un `LV.AMO.2000.12.1` ir
viens un tas pats uzdevums.

* `LV.AMO.1999.12.1`
* `LV.AMO.2000.12.1`
* `LV.NOL.2001.12.5`
* `LV.NOL.2006.11.4`
* `LV.TST.1996.9_12.5`
* `LV.VOL.2008.10.2`
* `LV.VOL.2018.11.4`

### B2. Grafiki sakņu skaita noteikšanai

Vienādojuma sakņu skaitu vai īpašības nolasa no divu grafiku krustpunktiem.
`LV.TST.1982.11.4` izmanto izliektību: taisne krusto izliektas funkcijas
grafiku ne vairāk kā divos punktos.

* `LV.AMO.1991.11.1`
* `LV.NOL.2006.12.1`
* `LV.NOL.2016.9.1`
* `LV.TST.1982.11.4`
* `LV.VOL.1989.11.5`

### B3. Nepārtrauktība un starpvērtību teorēma

Saknes eksistenci pierāda ar nepārtrauktas funkcijas zīmes maiņu. Funkcija
var būt arī atvasinājums vai attālumu summa.

* `LV.AMO.2007.12.2`
* `LV.NOL.1988.11.5`
* `LV.SOL.1989.10.4`
* `LV.SOL.1992.11.2`

### B4. Pāra, nepāra un periodiskas funkcijas

Jāpierāda vai jāatspēko periodiskums, jāsalīdzina divi periodi vai jāizmanto
pāra un nepāra funkciju nobīdes. Šeit ir arī summas, kurās $f(x)+f(1/x)$ ir
konstante.

* `LV.AMO.1974.11.3`
* `LV.AMO.1986.10.3`
* `LV.AMO.1986.11.1`
* `LV.AMO.1987.9.3`
* `LV.NOL.1991.11.4`
* `LV.NOL.1999.12.3`
* `LV.TST.1979.10.3`

### C1. Atvasinājums: formulas un aprēķini

Vecāku olimpiāžu uzdevumi par atvasināšanas likumiem: reizinājuma
atvasinājums, augstāku kārtu atvasinājumi, summas aprēķināšana ar
atvasinājumu.

* `LV.AMO.1978.9.1`
* `LV.AMO.1988.10.1`
* `LV.NOL.1980.9.2`
* `LV.NOL.1982.10.2`
* `LV.NOL.1983.10.1`
* `LV.NOL.1986.9.4`
* `LV.SOL.1991.11.1`
* `LV.VOL.1984.9.1`

### C2. Diferencējamība, atvasinājuma un integrāļa lietojumi

Pieskares, ekstrēmi un Rolla tipa spriedumi, diferencējamības piemēri un
pretpiemēri. Integrāli izmanto sakņu eksistencei un novērtējumiem.

* `LV.AMO.1974.9.2`
* `LV.AMO.1979.9.3`
* `LV.AMO.1981.11.3`
* `LV.AMO.1991.11.2`
* `LV.NOL.1979.9.5`
* `LV.NOL.1989.10.1`
* `LV.TST.1979.11.1`
* `LV.VOL.1988.11.4`
* `LV.VOL.1989.11.1`
* `LV.VOL.1992.11.1`

### D1. Kompozīcija un nekustīgie punkti

Konkrētai funkcijai aprēķina $f(f(x))$, bieži pēc aizvietojuma
$f(x)=(x+4)^2-4$. Spriedumi saista vienādojumu $f(x)=x$ un $f(f(x))=x$
atrisinājumus.

* `LV.AMO.1980.8.4`
* `LV.AMO.2006.11.4`
* `LV.NOL.2007.10.5`
* `LV.NOL.2008.10.2`
* `LV.SOL.2008.11.4`
* `LV.VOL.2006.11.2`

### D2. Orbītas un cikli

Dota kompozīcija $f\circ f$. Pēta ķēdes $n\to f(n)\to\ldots$ un ciklu
struktūru, sadala elementus pāros vai konstruē funkcijas "kvadrātsakni".

* `LV.NOL.1988.11.4`
* `LV.TST.1991.11.5`
* `LV.TST.1995.9_12.1`
* `LV.VOL.2002.12.5`

### E1. Funkcionālvienādojumi: ievietošana un sistēmas

Pirmā funkcionālvienādojumu nodarbība: speciālu vērtību ievietošana un
aizvietojumi $x\leftrightarrow -x$, $x\leftrightarrow 1-x$ vai argumentu
cikliska permutācija, kas dod lineāru sistēmu.

* `LV.NOL.1986.9.3`
* `LV.NOL.1991.10.4`
* `LV.SOL.2001.11.5`
* `LV.SOL.2005.12.1`
* `LV.TST.1999.9_12.3`
* `LV.VOL.1986.11.4`
* `LV.VOL.1990.10.5`

### E2. Neeksistences pierādījumi

Jautājums "Vai eksistē funkcija…?" ar atbildi "nē". Pretrunu iegūst, ievietojot
dažas speciālas vērtības, piemēram, argumentus, ko $-x^2+3x+1$ samaina vietām.

* `LV.SOL.2007.11.4`
* `LV.TST.1997.9_12.2`
* `LV.VOL.2001.11.2`

### E3. Klasiskie funkcionālvienādojumi

Košī, d'Alambēra un tiem radniecīgi vienādojumi reālos, racionālos un veselos
skaitļos. IMO īsā saraksta uzdevums A6 ir šīs tēmas grūtākais piemērs.

* `LV.NOL.1983.9.2`
* `LV.TST.1981.10.3`
* `LV.TST.1993.9_12.5`
* `LV.VOL.1996.12.5`
* `WW.IMOSHL.2022.A6`

### E4. Nepārtrauktība un monotonitāte funkcionālvienādojumos

Atbildi izšķir papildu nosacījums: nepārtrauktība vai monotonitāte. Šeit ir
arī pretpiemēri ar pārtrauktām funkcijām.

* `LV.AMO.1986.9.1`
* `LV.AMO.1992.10.4`
* `LV.NOL.1984.9.4`
* `LV.VOL.1986.9.4`
* `LV.VOL.2011.12.4`

### E5. Injektivitāte un sirjektivitāte

Vispirms pierāda, ka $f$ ir injektīva vai sirjektīva. Pēc tam $f$ var
"noņemt" vai iegūt, ka starpība $f(n+1)-f(n)$ ir konstanta.

* `LV.AMO.2000.11.4`
* `LV.AMO.2008.11.2`
* `LV.NOL.1992.11.5`
* `LV.TST.1998.9_12.4`

### E6. Novērtējumi un rekurences veselos skaitļos

Funkcijai ar veselām vērtībām nevienādības un dalāmība "iespiež" vērtības
starp robežām. Lieto arī ekstremālā elementa metodi un rekurences pēc
argumenta.

* `LV.AMO.2004.12.3`
* `LV.TST.1985.8_9.5`
* `LV.VOL.2005.10.3`
* `LV.VOL.2013.12.3`

### E7. Multiplikatīvas funkcijas

Sakarības $f(mn)=f(m)f(n)$ vai $f(mn)=f(m)+f(n)-1$, parasti kopā ar
monotonitāti. Vērtības nosaka pirmskaitļos un salīdzina pakāpes.

* `LV.SOL.1999.12.4`
* `LV.TST.1984.10.5`
* `LV.VOL.1985.10.5`
* `LV.VOL.1992.11.4`

### F1. Subaditivitāte un augšējās robežas

Nevienādības $f(x+y)\le f(x)+f(y)$, $f(x)\le x$ u.tml. kombinē, līdz tās dod
vienādību. `LV.NOL.1981.10.5` un `LV.AMO.1999.12.2` ir viens uzdevums divos
formulējumos.

* `LV.AMO.1980.11.4`
* `LV.AMO.1992.12.3`
* `LV.AMO.1999.12.2`
* `LV.NOL.1981.10.5`
* `WW.IMOSHL.2022.A3`

### F2. Viduspunkta un izliektības nosacījumi

Nevienādības ar $f(\frac{a+b}{2})$ vai $2f(a)\le f(b)+f(2a-b)$: vērtības
diadiskos punktos un Jensena tipa vispārinājumi. `LV.VOL.1982.11.4` un
`LV.VOL.2006.12.2` ir viens uzdevums.

* `LV.AMO.2014.12.5`
* `LV.VOL.1982.11.4`
* `LV.VOL.2006.12.2`

### F3. Attālumu nosacījumi

Lielumu $|f(x)-f(y)|$ salīdzina ar $|x-y|$: Lipšica tipa nosacījumi,
izometrijas, trijstūru saglabāšana un nogriežņa dalīšana mazos soļos.

* `LV.NOL.1979.10.5`
* `LV.TST.1990.12.1`
* `LV.VOL.1984.9.3`
* `LV.VOL.1985.9.2`

### G1. Skaitīšanas funkcija un rekurence

Kombinatorikas uzdevumi, kuros atrisinājumā ievieš $f(n)$ (objektu skaitu vai
mazāko vērtību) un iegūst rekurenci. Nosacījumā funkcijas var nebūt.

* `LV.AMO.1974.11.5`
* `LV.NOL.2001.11.4`
* `LV.VOL.2003.11.4`
* `LV.VOL.2014.12.4`
* `LV.VOL.2026.8.5`
* `WW.IMOSHL.2022.A8`
* `WW.IMOSHL.2022.C8`

### G2. Aritmētiskas funkcijas

Ciparu summa, dalītāju skaits un pirmreizinātāju skaits $\Omega(n)$ ir rīks
skaitļu teorijas un kombinatorikas uzdevumos. Summas ar veselo daļu ir
`BBK2012.P1.132`.

* `BBK2012.P1.132`
* `LV.AMO.2008.9.4`
* `LV.TST.2012.12.1`
* `WW.IMOSHL.2022.N6`

### Ārpus apakštēmām

Lielākā daļa šo uzdevumu nonāca atlasē nejauša pieraksta dēļ vai pieder pie
citas tēmas; tiem funkciju tematus nepiešķir. Pēdējie divi ir īsti funkciju
uzdevumi, bet pārāk savdabīgi atsevišķai apakštēmai.

* `BBK2012.P1.114` — burts $f$ atrisinājumā apzīmē lielāko kopīgo dalītāju,
  nevis funkciju.
* `LV.NOL.1978.9.1`, `LV.NOL.2008.11.4`, `LV.VOL.2014.12.2`,
  `LV.VOL.2016.12.4` — $f(n)$ ir tikai izteiksmes saīsinājums; uzdevumi ir
  par indukciju, dalāmību vai skaitļu izteikšanu.
* `LV.NOL.2015.9.1`, `LV.NOL.2015.11.1`, `LV.SOL.2016.10.1`,
  `LV.VOL.2024.12.1` — "definīcijas kopa" šeit nozīmē vienādojuma vai
  nevienādības pieļaujamās vērtības; funkcijas īpašības netiek pētītas.
* `LV.SOL.2012.11.2` — ģeometrijas uzdevums; trāpījumu radīja reizinājums
  $h(\ldots)$.
* `LV.AMO.2006.12.3` — divu kvadrātfunkciju salīdzināšana; pieder pie
  kvadrātfunkciju tēmas.
* `LV.TST.1981.11.4` — virknes vispārīgā locekļa formula ar veselo daļu;
  tuvāks virknēm nekā funkcijām.
* `WW.IMOSHL.2022.A5` — funkcijas $r^n$ izliektība ir tikai viens solis
  algebriskā konstrukcijā.
* `WW.IMOSHL.2022.N3` — skaitļu teorijas virkne; periodiskums attiecas uz
  virkni, nevis funkciju.
* `LV.AMO.2006.12.5` — funkcija definēta visu daudzstūru kopā un ir aditīva
  attiecībā pret sadalīšanu (mēra jēdziens); atlasē nav līdzīgu uzdevumu.
  Metadatos var lietot `FEModelsAndCounterexamples`; tad tas nonāks Z1.
* `WW.IMOSHL.2022.C9` — bijekcija $\mathbb{Z}_{\ge0}^2\to\mathbb{Z}_{\ge0}$
  ar kārtas nosacījumu, ko raksturo kombinatoriski; tas ir viens IMO līmeņa
  uzdevums, kurš neveido nodarbību.

## Ieteikumi metadatu marķēšanai

Mērķis ir atrast katras apakštēmas uzdevumus pēc metadatiem, nevis pēc
atslēgvārdiem. Ieteikumi izmanto klasifikatorus, kas aprakstīti
[ontoloģijas ievadā](../../../../../qualification-project/eliozoapp/eliozo/content/ontology/content_lv.md),
kā arī tematu koka izmaiņas, kas uzskaitītas šīs sadaļas beigās.

**Pamatprincipi.**

1. **Apakštēmu nosaka `topic`.** Katram funkciju uzdevumam piešķir vismaz
   vienu tematu no apakškokiem `FunctionProperties` (1.10),
   `FunctionalEquations` (1.8), `Derivatives` (1.7.4), `ConvexFunctions`
   (1.7.9) vai `ArithmeticFunctions` (4.10). Var piešķirt arī esošos
   tematus `EquationsAndMonotonicity`, `EquationsAndFunctionPlots`,
   `EquationsAndContinuity`, `UsingContinuity` un `UsingIntegrals`. Ja
   uzdevumam ir vairāki temati, tas parādīsies vairākās apakštēmās; tas ir
   noderīgi atkārtošanai.
2. **Kopu nosaka `subdomain`, nevis temats.** Funkcionālvienādojumiem un
   -nevienādībām norāda `DOM_FunctionalEquationsReal` vai
   `DOM_IntegerFunctionalEquations`, citiem funkciju uzdevumiem
   `DOM_RealFunctions`. Tāpēc tematu kokā vairs nav paralēlu zaru "veseli
   skaitļi" un "reāli skaitļi" ar vienādām apakštēmām.
3. **Spriedumu shēmu nosaka `method`**, ja temats to neizšķir. Divas
   apakštēmas to prasa: E2 (`MTH_ProofOfNonexistence`) un G1
   (`MTH_AugmentationWithNewElements`, t.i., atrisinājumā ievesta
   palīgfunkcija). Vaicājums pieņem arī `skos-methods_v2.csv` nosaukumus
   `MTH_ContradictionNonexistence` un `MTH_AuxiliaryElement`. Citas metodes
   (`MTH_StrongInduction`, `MTH_ExtremeElements` u.c.) palīdz sakārtot
   uzdevumus nodarbības iekšienē.
4. **`questionType` un jēdzieni** sadalījumu nenosaka, bet palīdz izvēlēties
   uzdevumus. Piemēram, `QTY_FindAll` ir "atrast visas funkcijas",
   `QTY_DecideExistence` ir "vai eksistē". Nosacījuma jēdzieniem
   `concepts.csv` tagad ir `InjectiveFunction`, `MonotoneFunction`,
   `PeriodicFunction`, `FixedPoint` u.c.
5. **Atlases blakustrāpījumiem funkciju tematus nepiešķir.** Tad tie
   pazūd no metadatu atlases bez īpašiem izņēmumiem.

**Apakštēmu noteikumi** (tos izmanto [`problems2.rq`](./problems2.rq);
"apakškoks" nozīmē pašu virsotni vai jebkuru tās pēcteci):

| Kods | Vajadzīgie metadati | Ieteicamie papildu metadati |
|---|---|---|
| A1 | `topic:FunctionConceptAndGraph` | `subdomain:DOM_RealFunctions` |
| A2 | `topic:FunctionsOnFiniteSets` | `topic:PartitioningInPairsBijections`, `topic:InjectiveSurjectiveFunctions` |
| A3 | `topic:PiecewiseLinearFunctions` | `topic:ModulusFunctionProperties`, `topic:FunctionGraphTransformations` |
| A4 | `topic:FunctionDomainAndRange` | `topic:AlgebraProblemsWithExtremes` |
| B1 | `topic:MonotoneFunctions` vai `topic:EquationsAndMonotonicity` | `subdomain:DOM_Equations` / `DOM_EquationSystems` |
| B2 | `topic:EquationsAndFunctionPlots` vai `topic:ConvexFunctions` | |
| B3 | `topic:UsingContinuity` vai `topic:EquationsAndContinuity` | |
| B4 | apakškoks `FunctionSymmetryAndPeriodicity` (`EvenOddFunctions`, `PeriodicFunctions`, `ArgumentPairing`) | |
| C1 | `topic:DerivativeComputation` | |
| C2 | `topic:Differentiability`, `DerivativeApplications`, `UsingIntegrals`, `EquationsAndIntegrals` vai `InequalitiesAndIntegrals` | |
| D1 | `topic:FixedPoints` vai `topic:CompositionAndIteration` bez `OrbitsAndCycles` | |
| D2 | `topic:OrbitsAndCycles` vai `topic:FEIterationAndOrbits` | |
| E1 | apakškoks `CreatingEquationSystems` (`FESpecialValues`, `FESymmetricSubstitutionSystems`) bez neeksistences metodes | `questionType:QTY_FindAll` |
| E2 | jebkurš 1.8 temats un `method:MTH_ProofOfNonexistence` | `questionType:QTY_DecideExistence` |
| E3 | apakškoks `FEStandardEquations`, izņemot `MultiplicativeFunctionsFE` | |
| E4 | apakškoks `FERegularityConditions` | |
| E5 | `topic:FEInjectivitySurjectivity` | |
| E6 | `topic:InequalitiesForFunctionalEquations` vai apakškoks `FEInductionAndRecurrences` | `method:MTH_ExtremeElements`, `method:MTH_StrongInduction` |
| E7 | `topic:MultiplicativeFunctionsFE` | `topic:MultiplicativeArithmeticFunctions` |
| F1 | `topic:SubadditiveConditions` | |
| F2 | `topic:MidpointConvexityConditions` | `topic:ConvexFunctions` |
| F3 | `topic:DistanceConditions` | |
| G1 | apakškoks `MethodOfRecurrentRelations` vai `DefiningRecurrentSequences` un `method:MTH_AugmentationWithNewElements` | `subdomain:DOM_CountingObjects` |
| G2 | apakškoks `ArithmeticFunctions` | |
| Z1 | kāds no augstāk minētajiem funkciju apakškokiem, bet neviens no A1–G2 noteikumiem neizpildās | |

Z1 ir kontroles grupa. Tajā nonāk, piemēram, uzdevumi tikai ar
`FEModelsAndCounterexamples` vai ar grupējošo virsotni `FunctionalEquations`;
tiem jāpiešķir precīzāks temats.

**Piemēri.** Šādi `<small>` bloki dotu E5, E2, B4 un G1:

```markdown
# LV.NOL.1992.11.5
* topic:FEInjectivitySurjectivity,FEInductionAndRecurrences
* subdomain:DOM_IntegerFunctionalEquations
* questionType:QTY_FindAll

# LV.SOL.2007.11.4
* topic:FESpecialValues
* method:MTH_ProofOfNonexistence
* subdomain:DOM_FunctionalEquationsReal
* questionType:QTY_DecideExistence

# LV.NOL.1991.11.4
* topic:EvenOddFunctions,PeriodicFunctions
* subdomain:DOM_RealFunctions

# LV.VOL.2003.11.4
* topic:MethodOfRecurrentRelations
* method:MTH_AugmentationWithNewElements
* subdomain:DOM_CountingObjects
```

**Izmaiņas klasifikatoros** (`worksheet-generation-with-llms/scripts/setup/resources/`):

* `skos-topics.csv`:
  * jauns apakškoks **1.10 `FunctionProperties`**: funkcijas jēdziens un
    grafiks, definīcijas un vērtību kopa, pa daļām lineāras funkcijas,
    simetrija un periodiskums (pāra/nepāra, periodiskas, argumentu pāri),
    monotonas funkcijas, injektīvas/sirjektīvas funkcijas, kompozīcija
    (nekustīgie punkti, orbītas un cikli), funkcijas galīgās kopās;
  * **1.8 `FunctionalEquations`** pārkārtots pēc metodes. Atmesti paralēlie
    zari `FunctionalEquationsInDiscreteSets` un
    `FunctionalEquationsForRealFunctions`, kā arī dubultās virsotnes
    "Nevienādību lietošana" un "Modeļu veidošana". Pievienotas
    injektivitāte, regularitātes nosacījumi, iterācijas, multiplikatīvas
    funkcijas un apakškoks 1.8.10 `FunctionalInequalities`.
    `MultiargumentOperationsAsAxioms` pārcelts uz 1.8.11. Esošie ID
    saglabāti, ja nozīme nemainās; aizstātie ID norādīti kolonnā
    `Piezīmes`;
  * **1.7**: `StudyingContinuousFunctions` pārdēvēts par "Elementāras
    funkcijas un to grafiki" (ID saglabāts). `Derivatives` iegūst trīs
    apakštēmas, un pievienots 1.7.9 `ConvexFunctions`;
  * jauns apakškoks **4.10 `ArithmeticFunctions`**: ciparu summa,
    multiplikatīvas un aditīvas funkcijas, veselā daļa.
* `concepts.csv`: 10 jauni funkciju jēdzieni (injektīva, sirjektīva,
  apgrieztā, monotona, pāra/nepāra, periodiska, nepārtraukta funkcija,
  atvasinājums, nekustīgais punkts, funkcionālvienādojums).

Neviens no atmestajiem tematu ID nebija piešķirts nevienam uzdevumam mapē
`math/problembase`. Tie ir tikai klasifikatora kopijās
(`qualification-project/eliozoapp/mcp/prog-validate/data/classifiers/topics.csv`,
`math/src/site/problembase/scripts/resources/new_topics.csv`,
`qualification-project/migration-script/resources/`), kuras jāsinhronizē
atsevišķi. `skos-topics.ttl` ģenerē no CSV (`scripts/rdfgen/csv_to_skos.py`).
Pirms `problems2.rq` lietošanas atjaunotais fails jāielādē Oxigraph krātuvē
kopā ar uzdevumu metadatiem.
