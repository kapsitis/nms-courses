---
layout: default
title: "7.AMO.temats. Svēršanas uzdevumi"
permalink: /matf78/26_27/78AMO_PREPARATION/78_weighing_problems/
---
# 7.AMO.temats. Svēršanas uzdevumi

Lēmumu koki un procedūru apraksti. Temats atbilst
`curriculum_7_8.md` 9. tematam *"Svēršanas un algoritmi: Kā uzzināt vairāk ar
mazāk jautājumiem"*. *Standarta līnijas: K6, M2.*

* **Uzdevumu lapa:** {% include doc_links.html url="/matf78/26_27/78AMO_PREPARATION/78_weighing_problems/problems/" %}
* **1.nodarbības materiāls:** {% include doc_links.html url="/matf78/26_27/78AMO_PREPARATION/78_weighing_problems/class1/" %}
* **2.nodarbības materiāls:** {% include doc_links.html url="/matf78/26_27/78AMO_PREPARATION/78_weighing_problems/class2/" %}
{: .small}

* SR: Apraksta svēršanas vai minēšanas procedūru pa soļiem, ietverot visus
  iespējamos iznākumus (lēmumu koks), nevis tikai "veiksmīgo" scenāriju.
* SR: Novērtē, cik informācijas dod viens jautājums vai svēršana (divi vai trīs
  iznākumi), un pamato, kāpēc ar mazāku darbību skaitu nepietiek.
* SR: Plāno darbību secību pēc sliktākā gadījuma analīzes un pieraksta
  algoritmu tā, lai to var izpildīt cits cilvēks.


## Teorija

Svēršanas uzdevumos jautājums parasti ir "kā ar $k$ svēršanām noskaidrot ...",
"vai var noskaidrot ..." vai "ar kādu mazāko svēršanu skaitu ...". Lai saprastu,
kurš paņēmiens der, vispirms jāatbild uz trim jautājumiem:

1. **Kas nav zināms?** Jāuzraksta visu iespējamo situāciju (*hipotēžu*)
   saraksts: "viltotā ir $1.$ monēta un vieglāka", "viltotā ir $1.$ monēta un
   smagāka", ..., "atšķirīgās nav".
2. **Ko rāda mērinstruments?** Sviras svariem ir $3$ iznākumi ($<$, $=$, $>$);
   ja visas masas ir dažādas, līdzsvars nav iespējams, tātad iznākumi ir tikai
   $2$; svari, kas rāda masu vai masu starpību, dod **skaitli**; jā/nē
   jautājums vai tests dod $2$ iznākumus.
3. **Kas tieši jāatbild?** Dažreiz jāatrod konkrēts priekšmets, dažreiz -
   tikai virziens (vieglāks/smagāks), skaits, "vismaz viens" priekšmets vai
   atbilde "jā/nē". Ja prasīts mazākais skaits, atbildē ir **divas** daļas:
   konstrukcija un novērtējums.

Zemāk katram paņēmienam norādīts temats (`Label`). Temati, kas atzīmēti ar
*(jauns)*, tabulā `skos-topics.csv` vēl nav - tie ir ierosinājumi. Visi temati
ir `WeighingProblems` (svēršanas uzdevumi) apakštemati, izņemot $8.$ un $12.$,
kuri jau ir citur tabulā.

### 1. Trīs iznākumi un lēmumu koks (Label = WeighingComparisonsToCases)

Katrai svēršanai ir trīs iznākumi: līdzsvars, smagāks kreisais kauss, smagāks
labais kauss. Procedūru pieraksta kā **lēmumu koku**: katrai svēršanai ir
trīs zari, un katram zaram jāpasaka nākamais solis vai gala atbilde. Ja kāds
iznākums nav iespējams, tas jāpamato, nevis jāizlaiž klusējot.

*Vajadzīgās iemaņas:* gadījumu pārlase bez izlaidumiem; spēja pateikt, kuras
hipotēzes paliek katrā zarā; simetrijas izmantošana ("nezaudējot vispārīgumu,
kreisais kauss ir vieglāks").

> *Piemērs.* Dotas $3$ monētas, no kurām viena ir vieglāka par pārējām.
> Nosveram vienu monētu pret otru.
>
> *Novērojums.* Ja svari ir līdzsvarā, vieglākā ir trešā monēta. Ja svari nav
> līdzsvarā, vieglākā ir monēta uz augstākā kausa. Visi trīs zari dod atbildi,
> tātad pietiek ar vienu svēršanu.

> *Piemērs* (`LV.NOL.2005.7.5`). $8$ monētas: vai nu visas vienādas, vai
> $4$ ir vienas, $4$ - citas masas. Sveram $4$ pret $4$, tad divas no viena
> kausa pret divām, tad vienu pret vienu.
>
> *Novērojums.* Katrā solī zars "nav līdzsvara" uzreiz dod atbildi, bet zars
> "līdzsvars" - nākamo jautājumu. Šo zaru nevar aizmirst: tieši tajā
> paliek darbs.

### 2. Secinājumi no pretējā (Label = WeighingConclusionsByContradiction)

Svēršanas rezultāts bieži ļauj secināt kaut ko par to, **kas nav** uz
kausiem. Spriedums ir šāds: "ja atšķirīgais priekšmets būtu uz kausa, svari
nebūtu līdzsvarā". Tas pats paņēmiens noder sarežģītākos gadījumos, kur
pretrunu dod skaitīšana vai dalāmība.

*Vajadzīgās iemaņas:* pierādījums no pretējā; vienkārši novērtējumi
(Dirihlē princips); dažreiz arī dalāmība.

> *Piemērs.* Dotas $9$ monētas, no kurām viena ir vieglāka par pārējām. Trīs
> monētas nosveram pret trim citām, un svari ir līdzsvarā.
>
> *Novērojums.* Ja vieglākā monēta būtu uz kāda kausa, tas kauss būtu
> augstāk. Tātad vieglākā monēta ir starp trim nesvērtajām.

> *Piemērs* (`LV.VOL.2026.5.4`). No $79$ monētām $7$ ir viltotas (vieglākas).
> Sveram $39$ pret $39$.
>
> *Novērojums.* Smagākajā kausā (vai jebkurā, ja ir līdzsvars) ir **ne
> vairāk kā $3$** viltotās. Ja tur būtu vismaz $4$, otrā kausā būtu ne vairāk
> kā $3$, tātad tas otrs kauss būtu smagāks - pretruna.

Līdzīgi spriež `LV.NOL.2009.6.5` (līdzsvars novestu pie vienādojuma $3x=100$
vai $3x+2=100$, kam nav atrisinājuma veselos skaitļos) un `LV.NOL.2007.7.5`
(burvis nevar norādīt uz īstu monētu, ja viltotā ir starp trim dotajām).

### 3. Noteikti īsts objekts un atskaites komplekts (Label = WeighingToFindAuthenticObject)

Bieži ir izdevīgi vispirms atrast priekšmetu, par kuru noteikti zināms, ka
tas ir īsts. Pēc tam to izmanto kā **atskaiti**: ar to salīdzina citus, un
to var pievienot kaudzītei, lai izlīdzinātu monētu skaitu. Dažreiz atskaite ir
pāris (viena īsta un viena viltota monēta): to salīdzinot ar citu pāri,
uzreiz uzzina, cik viltoto ir šajā pārī ($0$, $1$ vai $2$).

*Vajadzīgās iemaņas:* izsekot, kuras monētas jau ir "attīrītas" no aizdomām;
izmantot uzdevuma nosacījumus, kas paši dod īstu monētu.

> *Piemērs.* Dotas $4$ monētas $A, B, C, D$, no kurām viena ir viltota, bet
> nav zināms, vai tā ir smagāka vai vieglāka. Nosveram $A$ pret $B$.
>
> *Novērojums.* Ja ir līdzsvars, $A$ un $B$ ir īstas. Ja nav, tad $C$ un $D$
> ir īstas. Jebkurā gadījumā ar vienu svēršanu ir atrasta noteikti īsta monēta.

> *Piemērs* (`LV.VOL.2004.10.5`). $98$ monētas, ir gan īstas, gan viltotas.
> Ja kāds pāris nav līdzsvarā, tad tajā ir viena īsta un viena viltota monēta.
> Šo pāri salīdzinām ar katru citu pāri - un katra svēršana pasaka, cik
> viltoto ir otrajā pārī.

Nosacījumi var paši dot īsto monētu: `LV.NOL.2015.7.5` no rindas
nosacījumiem izriet, ka pirmā monēta kreisajā malā ir īsta, bet pirmā labajā
malā - viltota.

### 4. Objektu grupu salīdzināšana (Label = WeighingAmongGroups)

Uz kausiem drīkst likt vairākus priekšmetus. Ja kausos ir **vienāds skaits**
priekšmetu, līdzsvars nozīmē, ka abos kausos ir vienāds skaits viltoto. Ja
viltotā ir viena, tad tā atrodas tikai vienā no trim daļām (kreisais kauss,
labais kauss, malā). Ja viltoto ir vairākas, grupu svēršana pasaka, kā tās
sadalītas pa grupām.

*Vajadzīgās iemaņas:* dalīt kopu daļās ar noteiktiem izmēriem; skaitīt,
cik viltoto var būt katrā grupā; saprast, ka $2$ monētas pret $2$ citām
salīdzina **summas**, nevis atsevišķas monētas.

> *Piemērs.* Dotas $6$ monētas $A, B, C, D, E, F$, no kurām viena ir
> vieglāka. Nosveram $A + B$ pret $C + D$.
>
> *Novērojums.* Ja ir līdzsvars, vieglākā ir $E$ vai $F$. Ja nav, tā ir uz
> augstākā kausa. Katrā gadījumā aizdomas paliek tikai uz $2$ monētām, un
> pietiek vēl ar vienu svēršanu.

> *Piemērs* (`LV.AMO.2015.5.5`). $9$ monētas, $2$ viltotas (smagākas).
> Sadalām grupās $a, b, c$ pa trim. Salīdzinām $a$ ar $b$, tad smagāko
> (vai jebkuru, ja tās vienādas) ar $c$.
>
> *Novērojums.* Divas svēršanas pasaka, vai abas viltotās ir vienā grupā vai
> divās dažādās, un kurās. Tālāk katrā grupā pietiek ar vienu svēršanu.

### 5. Informācijas novērtējums: $3^k$ (Label = WeighingInformationBound) *(jauns)*

Ar $k$ svēršanām var iegūt ne vairāk kā $3^k$ dažādas rezultātu virknes. Ja
jāatšķir $N$ hipotēzes un katrai vajag citu atbildi, tad nepieciešams
$3^k \geq N$. Pirms meklēt procedūru, ir vērts saskaitīt hipotēzes:

* viena vieglāka monēta starp $n$: $N = n$;
* viena atšķirīga monēta, virziens nezināms: $N = 2n$;
* tas pats, bet var būt, ka atšķirīgās nav: $N = 2n+1$;
* divas viltotās starp $n$: $N = \binom{n}{2}$.

Konstrukcijā katrā solī hipotēzes dala **trijās** pēc iespējas vienādās
daļās (abos kausos vienāds skaits monētu, trešā daļa - malā). Ja paliek $k$
svēršanas, nevienā zarā nedrīkst palikt vairāk par $3^{k-1}$ hipotēzēm. Ja
mērījumam ir tikai divi iznākumi (jā/nē tests, vai svari, kas nekad nav
līdzsvarā), tad $3^k$ vietā ir $2^k$, un dala uz pusēm.

*Vajadzīgās iemaņas:* pakāpes $3^k$ un $2^k$; hipotēžu skaitīšana
(kombinatorika); atšķirt **nepieciešamu** nosacījumu no **pietiekama**.

> *Piemērs* (`LV.NOL.2019.8.2`). $26$ monētas, viena vieglāka, $3$ svēršanas.
> $3^3 = 27 \geq 26$. Dalām $26 = 9+9+8$, tad $9 = 3+3+3$, tad $3 = 1+1+1$.

> *Piemērs* (`LV.AMO.2003.5.2`). $7$ monētas, viena **varbūt** atšķirīga,
> $2$ svēršanas. Hipotēžu ir $2 \cdot 7 + 1 = 15 > 9$, tātad atrast pašu
> monētu ar $2$ svēršanām nevar. Bet uzdevums to neprasa - jāatšķir tikai
> $3$ atbildes ("nav", "vieglāka", "smagāka"), skat. $6.$ tematu.

*Uzmanību:* $3^k \geq N$ ir tikai nepieciešams nosacījums. Ja ir $2$
monētas, viena atšķirīga, bet nav zināms virziens, tad $N = 4 \leq 9$, tomēr
atrast atšķirīgo **nevar nekad**: svēršana $A$ pret $B$ hipotēzēm "$A$
smagāka" un "$B$ vieglāka" vienmēr dod vienu un to pašu rezultātu (skat.
$7.$ tematu). Tas ir piemērs, kāpēc noder īsta atskaites monēta ($3.$ temats).

### 6. Atbildēt tikai uz prasīto (Label = WeighingReducedGoal) *(jauns)*

Daudzos uzdevumos jautājums ir **vājāks**, nekā šķiet: jānoskaidro tikai
virziens, skaits vai jāatrod tikai *viens* no vairākiem meklētajiem
priekšmetiem. Tad atbilžu ir maz, un pietiek ar mazāk svēršanām nekā
"pilnai" atbildei. Nedrīkst arī pārprast nosacījumu un risināt grūtāku
uzdevumu, nekā prasīts.

*Vajadzīgās iemaņas:* uzmanīgi lasīt jautājumu; saskaitīt **atbildes** (nevis
hipotēzes); zara beigās apstāties, tiklīdz atbilde ir zināma.

> *Piemērs* (`LV.NOL.2016.7.4`). $13$ monētas, viena atšķirīga; ar divām
> svēršanām jānoskaidro, vai tā ir vieglāka vai smagāka. Pašu monētu atrast
> nevajag, tātad atbildes ir tikai divas. Sveram $6$ pret $6$. Ja ir
> līdzsvars, atšķirīgā ir malā, to salīdzinām ar jebkuru citu. Ja kreisais
> kauss ir vieglāks, tā $6$ monētas sveram $3$ pret $3$: līdzsvars nozīmē
> "smagāka" (tā bija labajā kausā), nelīdzsvars - "vieglāka".

> *Piemērs* (`LV.NOL.2012.11.5`). $6$ monētas, divas no tām vieglākas;
> jāatrod **vismaz viena** vieglākā. Sveram $3$ pret $3$. Ja ir līdzsvars,
> katrā kausā ir viena vieglā; ja nav, abas ir vieglākajā kausā. Abos
> gadījumos pietiek ar vēl vienu svēršanu trijās monētās.

### 7. Neatšķiramie stāvokļi un "nav iespējams" (Label = WeighingIndistinguishableStates) *(jauns)*

Lai pierādītu, ka kaut ko noskaidrot **nevar**, jāatrod divas dažādas
situācijas, kurām **katra** atļautā svēršana dod vienādu rezultātu. Bieži
tās iegūst, samainot vietām divus priekšmetus: ja maiņa nemaina neviena
iespējamā mērījuma rezultātu, tad šos priekšmetus nevar atšķirt. Ja atļauto
svēršanu ir maz, tās visas var izrakstīt.

*Vajadzīgās iemaņas:* izrakstīt visas iespējamās svēršanas; pierādīt
apgalvojumu "katrai svēršanai ..."; nevienādības novērtējumi (cik lielā mērā
maiņa var mainīt kausu starpību).

> *Piemērs* (`LV.AMO.2015.7.5`). Bumbiņas $10, 11, 12, 13$ g; katrā kausā
> tieši divas. Ir tikai trīs svēršanas: $10+11<12+13$, $10+12<11+13$,
> $10+13=11+12$. Samainot $11$ un $12$, visi trīs rezultāti paliek tie paši,
> tātad šīs divas bumbiņas atšķirt nevar.

> *Piemērs* (`LV.AMO.2017.11.4`). Atsvari $100, 99, 30, 20, 10$, katrā kausā
> tieši divi. Katrā svēršanā kausu starpība ir vismaz $9$, bet $100$ un $99$
> samaiņa to maina ne vairāk kā par $2$. Tātad neviens rezultāts nemainās,
> un smagāko atrast nevar.

Tas pats paņēmiens dod novērtējuma daļu uzdevumos "ar kādu mazāko skaitu":
`LV.AMO.2008.11.5` - pēc vienas svēršanas kādā no trim grupām (kreisais
kauss, labais kauss, malā) ir vismaz divas monētas, kuras nevar atšķirt.

### 8. Turnīri: vieglākais, smagākais, sakārtojums (Label = RangingTournaments, TournamentWithTopOne)

Ja visas masas ir dažādas, svēršana ir "spēle" starp diviem priekšmetiem,
un līdzsvara nav. Lai atrastu smagāko starp $n$, vajag $n-1$ svēršanas: katram
priekšmetam, kas nav smagākais, vismaz vienreiz jāzaudē. Lai atrastu **gan**
smagāko, **gan** vieglāko, izdevīgi vispirms salīdzināt pa pāriem: smagāko
meklē tikai starp "uzvarētājiem", vieglāko - starp "zaudētājiem". Tā kopā
vajag $\lceil 3n/2 \rceil - 2$ svēršanas.

*Vajadzīgās iemaņas:* izslēgšanas turnīrs; pāru sadalījums (ar nepāra $n$ -
viens priekšmets paliek bez pāra un iet abās kaudzītēs); sakārtojuma
transitivitāte.

> *Piemērs.* $4$ monētas ar dažādām masām; jāatrod vieglākā un smagākā ar
> $4$ svēršanām. Sveram $a$ pret $b$ un $c$ pret $d$; tad abus smagākos savā
> starpā un abus vieglākos savā starpā.

Uzdevumi: `LV.NOL.2016.6.4` ($20$ monētas, $10+9+9 = 28$), `LV.NOL.2019.5.2`
($15$ monētas, $7+7+7 = 21$). Kad katrā kausā drīkst likt tikai pārus
(`LV.AMO.2017.8.4`, `LV.VOL.2011.9.4`), jāizmanto $7.$ temata spriedumi. Ja
jāatrod gan smagākais, gan vieglākais, var ierosināt jaunu apakštematu
`TournamentMinAndMax` *(jauns)*.

### 9. Svari ar skaitlisku rādījumu (Label = WeighingWithNumericReadout) *(jauns)*

Ja svari rāda kopējo masu vai kausu masu starpību, viena svēršana dod nevis
$3$, bet daudz iznākumu. Tad svēršanas rezultāts ir **vienādojums**, un
uzdevums ir izvēlēties tādas kopas, lai vienādojumu sistēmai būtu viens
atrisinājums. Bieži noder paritāte un tas, ka masas var būt tikai divas.

*Vajadzīgās iemaņas:* sastādīt un atrisināt vienādojumus; paritāte; vienīgais
pieraksts skaitīšanas sistēmā (piemēram, trijnieku pakāpju summas).

> *Piemērs* (`LV.AMO.2003.6.5`). Katrs no atsvariem $A, B, C, D$ sver $10$
> vai $11$ g, svari rāda kopējo masu. Ja $A+B = 20$ vai $22$, abas masas ir
> zināmas; ja $21$ - nav. Ja arī $A+C = 21$, tad $B = C$, tātad $B+C$ ir
> pāra skaitlis ($20$ vai $22$), un trešā svēršana $B+C+D$ (rezultāts $30$,
> $31$, $32$ vai $33$) nosaka visu.

Uzdevumi: `LV.VOL.2020.10.5`, `LV.AMO.2006.12.4`, `LV.AMO.2016.12.5` (rāda
starpību, jāatrod viena īsta monēta), `LV.AMO.2008.11.5` (masas
$1, 3, \ldots, 3^8$: no starpības viennozīmīgi nolasa, kuras monētas ir uz
katra kausa).

### 10. Atsvari ar uzrakstiem un rezultātu kodēšana (Label = WeighingLabelledMasses) *(jauns)*

Ja priekšmetu masas ir **zināmas** (uz tiem ir uzraksti), bet viens uzraksts
var būt nepareizs, svēršanu izvēlas tā, lai pareizu uzrakstu gadījumā būtu
spēkā kāda vienādība (piemēram, $1+2 = 3$ vai $1+5 = 2+4$). Tad katra
hipotēze dod savu rezultātu virkni - tas ir **kods**. Dažreiz abas svēršanas
var izvēlēties uzreiz, nezinot pirmās rezultātu (neadaptīva procedūra), un
atbildi nolasa no rezultātu pāra.

*Vajadzīgās iemaņas:* atrast vienādības starp dotajiem skaitļiem; sastādīt
tabulu "hipotēze - rezultātu virkne" un pārbaudīt, ka visas rindas ir dažādas.
Saistīts ar tematu `InformationEncoding`.

> *Piemērs* (`LV.NOL.2025.6.5`). Atsvari ar uzrakstiem $1, \ldots, 6$ g, viens
> ir smagāks, nekā rakstīts. Sveram $1+2$ pret $3$: ja kauss ar $3$ nosveras -
> nepareizs ir $3$; ja nosveras otrs - $1$ vai $2$; līdzsvars - $4$, $5$ vai
> $6$. Otrā svēršana $1+5$ pret $2+4$ atšķir atlikušos gadījumus. Hipotēžu ir
> $6 \leq 9$.

Uzdevumi: `LV.AMO.2007.5.4`, `LV.NOL.2025.5.5`.

### 11. Līdzsvars kā vienādojums (Label = WeighingBalanceEquations) *(jauns)*

Daļā uzdevumu nekas nav jānoskaidro: svari ir tikai valoda vienādībām un
nevienādībām starp summām. Līdzsvars nozīmē "kausu summas ir vienādas", un
risinājums ir algebrisks (vienādojumi ar kopu summām) vai konstruktīvs
(jāatrod sadalījums ar vajadzīgajām īpašībām).

*Vajadzīgās iemaņas:* apzīmēt kopu summas ar mainīgajiem; saskaitīt
vienādības; konstruēt piemēru un pārbaudīt to soli pa solim. Saistīts ar
tematiem `FormingEquations` un `Games`.

> *Piemērs* (`LV.NOL.2009.8.4`). Ja akmeņi, kas abās svēršanās bija kreisajā
> kausā, sver $x$, bet abās labajā - $y$, un pārējie sver $a$ un $b$, tad
> $a + x = b + y$ un $b + x = a + y$. Saskaitot iegūst $x = y$.

Uzdevumi: `LV.VOL.2023.9.2` (konstrukcija), `LV.NOL.2026.12.4` (spēle ar
atsvariem).

### 12. Jautājumi un pārbaudes bez svariem (Label = OtherSearchProblems, ProblemsWithHiddenInformation)

Tās pašas idejas strādā, ja svaru vietā ir jā/nē jautājumi, laboratorijas
testi vai "burvis". Jāsaskaita, cik iznākumu dod viens jautājums ($2$ jā/nē
gadījumā, $3$ - ja atbilde ir "$0$, $1$ vai $2$ sakritības"), un cik
hipotēžu jāatšķir. Labākie jautājumi dala hipotēzes pēc iespējas vienādās
daļās.

*Vajadzīgās iemaņas:* $2^k$ un binārā dalīšana (`BinaryNotation`); hipotēžu
skaitīšana; adaptīva stratēģija (nākamais jautājums atkarīgs no iepriekšējās
atbildes).

> *Piemērs* (`LV.NOL.2022.6.5`). $64$ mēģenes, viena inficēta, $6$ testi.
> $2^6 = 64$, tātad katram testam jānogriež tieši puse: $64 \to 32 \to 16
> \to 8 \to 4 \to 2 \to 1$.

> *Piemērs* (`LV.NOL.2012.6.5`). Trīs rūķīši ir iedomājušies $1, 2, 3$
> kaut kādā secībā - tās ir $3! = 6$ hipotēzes, bet trīs jā/nē jautājumi
> dod līdz $2^3 = 8$ atbildēm. Novērtējums neaizliedz; atliek atrast
> jautājumus.

Uzdevumi: `LV.AMO.2008.6.5`, `LV.NOL.2007.7.5`, `LV.AMO.2013.8.5`,
`LV.NOL.2005.8.3`, `LV.AMO.2016.9.5`.

### Vispārīgi paņēmieni, kas bieži vajadzīgi

Šie temati nav specifiski svēršanai, bet bez tiem svēršanas uzdevumus
atrisināt grūti:

* **Gadījumu pārlase** (`CaseAnalysis`, `SetTraversalOrganization`) - katram
  zaram jāpasaka nākamais solis; pārbaude: vai zaru skaits sakrīt ar iznākumu
  skaitu.
* **Simetrija** - "nezaudējot vispārīgumu, kreisais kauss ir vieglāks"; otrs
  gadījums ir tāds pats, tikai ar samainītiem kausiem. Tā lēmumu koks kļūst
  divreiz mazāks.
* **Pakāpes un logaritmu novērtējumi** - mazākais $k$, kuram $3^k \geq N$ vai
  $2^k \geq N$; dalīšana ar atlikumu, lai sadalītu $N$ trijās gandrīz vienādās
  daļās.
* **Dirihlē princips** - ja $7$ viltotās sadalītas divos kausos, vienā ir
  vismaz $4$; ja $9$ monētas sadalītas trijās grupās, kādā grupā ir vismaz $3$.
* **Paritāte un dalāmība** (`RemaindersInCombinatorics`) - $B = C$ nozīmē,
  ka $B + C$ ir pāra skaitlis; $3x = 100$ nav atrisināms veselos skaitļos.
* **Konstrukcija un novērtējums** - uzdevumā "ar kādu mazāko skaitu"
  vajag gan procedūru, gan pierādījumu, ka ar mazāk nepietiek (bieži -
  $5.$ vai $7.$ temats). Ja uzdevumā rakstīts "nav jāpierāda", pietiek ar
  konstrukciju.

### Uzdevumu klasifikācija pēc tematiem

Skaitļi tabulā norāda augstāk aprakstītos tematus ($1.$-$12.$). Ar "$=$" ir
apvienoti uzdevumi ar vienādu tekstu.

| Uzdevums | Kas jānoskaidro | Temati |
| :--- | :--- | :---: |
| `LV.AMO.2003.5.2` $=$ `LV.AMO.2005.5.2` $=$ `LV.AMO.2006.5.2` | vai ir atšķirīgā un tās virziens | 1, 3, 4, 5, 6 |
| `LV.AMO.2015.5.5` | abas viltotās no $9$ | 1, 4, 5 |
| `LV.VOL.2026.5.4` | $9$ īstās no $79$ | 2, 3, 6 |
| `LV.NOL.2019.6.2` | viltotā no $11$ | 1, 4, 5 |
| `LV.NOL.2015.7.5` | īsto un viltoto skaits | 1, 3, 4 |
| `LV.NOL.2016.7.4`, `LV.NOL.2019.7.2`, `LV.SOL.2020.9.3` | tikai virziens | 1, 3, 4, 6 |
| `LV.NOL.2019.8.2` | viltotā no $26$ | 1, 4, 5 |
| `LV.VOL.2011.9.4` | vai var atrast smagāko/vieglāko | 7, 8 |
| `LV.VOL.2025.9.4` $=$ `LV.VOL.2025.11.1` | abas viltotās no $7$ | 1, 2, 4 |
| `LV.NOL.2006.10.5` $=$ `LV.NOL.2007.10.1`, `LV.VOL.2004.10.5` | viltoto (īsto) skaits | 3, 4, 6 |
| `LV.AMO.2006.12.4` $=$ `LV.AMO.2016.12.5` | viena īsta monēta | 3, 9 |
| `LV.NOL.2019.5.2`, `LV.NOL.2016.6.4` | vieglākā un smagākā | 8 |
| `LV.AMO.2015.7.5`, `LV.AMO.2017.8.4` | ekstrēmi, sakārtojums | 7, 8 |
| `LV.NOL.2019.9.2` | vieglākā lodīte | 1, 2, 4 |
| `LV.AMO.2017.11.4` | vai var atrast smagāko | 7 |
| `LV.NOL.2026.12.4` | spēle, garantētā starpība | 11 |
| `LV.AMO.2007.5.4`, `LV.NOL.2025.5.5`, `LV.NOL.2025.6.5` | nepareizais uzraksts | 1, 10 |
| `LV.AMO.2003.6.5` $=$ `LV.AMO.2005.6.3` $=$ `LV.AMO.2006.6.2`, `LV.VOL.2020.10.5` | katra atsvara masa | 9 |
| `LV.NOL.2009.6.5` | divas kaudzītes ar dažādām masām | 2, 4, 11 |
| `LV.NOL.2005.7.5` $=$ `LV.NOL.2006.7.2`, `LV.NOL.2020.8.5` | jā/nē: vai visas vienādas | 1, 2, 4, 6 |
| `LV.NOL.2009.8.4`, `LV.VOL.2023.9.2` $=$ `LV.VOL.2023.10.2` | pierādīt/konstruēt līdzsvaru | 11 |
| `LV.NOL.2019.10.2`, `LV.NOL.2012.11.5` $=$ `LV.NOL.2013.11.3` | vismaz viena smagā/vieglā | 1, 4, 6 |
| `LV.AMO.2008.11.5` | katras monētas masa, minimums | 5, 7, 9, 10 |
| `LV.AMO.2008.6.5`, `LV.NOL.2012.6.5`, `LV.NOL.2022.6.5` | iedomātais objekts | 5, 10, 12 |
| `LV.NOL.2007.7.5` | vismaz viena viltotā | 2, 12 |
| `LV.AMO.2013.8.5` | jā/nē: vai virkne monotona | 6, 12 |
| `LV.NOL.2005.8.3` | iedomātais skaitlis, minimums | 7, 12 |
| `LV.AMO.2016.9.5` | izēstie podi | 1, 12 |

### Ierosinātie jaunie temati

Rindas tabulai `skos-topics.csv` (zem `WeighingProblems`, `2.5.4.x`):

* `WeighingInformationBound` - *Svēršanu skaita novērtējums ar iznākumu
  skaitu* / *Bounding the number of weighings by counting outcomes*:
  $3^k \geq N$ (vai $2^k \geq N$) un dalīšana trijās vienādās daļās.
* `WeighingReducedGoal` - *Vājāka jautājuma izmantošana* / *Exploiting a
  weaker question*: jānoskaidro tikai virziens, skaits vai "vismaz viens".
* `WeighingIndistinguishableStates` - *Neatšķiramas situācijas* /
  *Indistinguishable states*: pierādījums, ka noskaidrot nevar.
* `WeighingWithNumericReadout` - *Svari ar skaitlisku rādījumu* /
  *Scales with a numeric readout*: rāda kopējo masu vai starpību.
* `WeighingLabelledMasses` - *Priekšmeti ar zināmām masām* / *Objects with
  labelled masses*: vienādības starp masām un rezultātu kodēšana.
* `WeighingBalanceEquations` - *Līdzsvars kā vienādojums* / *Balance as an
  equation*: algebriski un konstruktīvi uzdevumi par kausu summām.
* `TournamentMinAndMax` (zem `RangingTournaments`) - *Gan vieglākā, gan
  smagākā noskaidrošana* / *Finding both the minimum and the maximum*.


## SPARQL vaicājums (temati)

**Kā importēt/atjaunot uzdevumus un metadatu klasifikatorus:**

Lokālā krātuve ir iegulta `pyoxigraph` datubāze (RocksDB direktorija), nevis
serveris: portu un servisu nav, un dati tiek lasīti tieši no diska. Tās atrašanās
vietu nosaka vides mainīgais `OXIGRAPH_DB_PATH`
(`qualification-project\eliozoapp\data\oxigraph_db`). Sīkāk sk.
`eliozo-setup\REQUEST015_LOCAL_oxigraph-workstation-setup.md`.

Pirms ielādes jāaptur Flask, jo krātuve izmanto ekskluzīvu slēdzeni. Ielāde
izdzēš krātuvi un uzbūvē to no jauna (dažas sekundes), tāpēc to var droši
atkārtot:

```powershell
cd $env:USERPROFILE\workspace\qualification-project\eliozoapp
$setup = "..\..\worksheet-generation-with-llms\scripts\setup"
..\venv-eliozo\Scripts\python.exe -m eliozo_dao.load_rdf "$setup\resources" "$setup\temp"
```

Bez argumentiem `load_rdf` ņem `resources` un `eliozoapp\data\problem_ttl`, nevis
`temp`, tāpēc abas direktorijas jānorāda skaidri.

Pirms tam, ja mainījušies avoti, jāpārģenerē TTL faili:

* **Uzdevumi** (`math\problembase\...\content_lv.md`, tostarp `* topic: ...`
  marķējumi) nonāk `temp\*.ttl`, palaižot `problems_to_turtle.py` direktorijā
  `worksheet-generation-with-llms\scripts\setup`. Skripts vispirms izdzēš `temp`.
* **Klasifikatori** (`resources\skos-topics.ttl` u.c.) tiek pārģenerēti ar
  `metadata_export.py` tajā pašā direktorijā. Tas lejupielādē datus no Google
  izklājlapām un pārraksta arī `resources\skos-topics.csv`, tāpēc jaunajiem
  tematiem vispirms jābūt izklājlapā.

Pārbaude: šīs nodarbības vaicājumam jāatgriež $35$ dažādi `?problemID`.

**SPARQL vaicājums, izmantojot jaunos tematus:** 

Šis vaicājums atlasa svēršanas uzdevumus 5.-8.klasei. Grūtākie uzdevumi, sākot ar
9.klasi, un robežas pamatojums ir failā [`index_910.md`](index_910.md).

```sparql
PREFIX eliozo: <http://www.dudajevagatve.lv/eliozo#>
PREFIX skos:   <http://www.w3.org/2004/02/skos/core#>

SELECT DISTINCT ?problemID ?section ?subsection
WHERE {
  ?p eliozo:problemID ?problemID ;
     eliozo:topic ?topic .
  ?topic eliozo:topicNumber ?topicNumber .
  {
    # Temati zem trim grupām: grupa ir sadaļa, temats ir apakšsadaļa
    ?topic skos:broader ?group ;
           eliozo:topicName ?subsection .
    ?group skos:broader eliozo:WeighingProblems ;
           eliozo:topicName ?section ;
           eliozo:topicNumber ?sectionNumber .
  }
  UNION
  {
    # Sakne, grupas un radniecīgie meklēšanas temati: sadaļa bez apakšsadaļām
    VALUES ?topic {
      eliozo:WeighingProblems
      eliozo:WeighingProcedures
      eliozo:WeighingInformationAnalysis
      eliozo:WeighingNumericMasses
      eliozo:OtherSearchProblems
      eliozo:ProblemsWithHiddenInformation
    }
    ?topic eliozo:topicName ?section ;
           eliozo:topicNumber ?sectionNumber .
  }

  # Izslēdzam grūtākos uzdevumus (tie paši kritēriji kā index_910.md)
  FILTER NOT EXISTS {
    VALUES ?hardTopic {
      eliozo:WeighingWithNumericReadout
      eliozo:WeighingBalanceEquations
      eliozo:WeighingIndistinguishableStates
      eliozo:TournamentWithTopTwo
      eliozo:TournamentWithTopThree
    }
    ?p eliozo:topic ?hardTopic .
  }
  # Zināmas masas: paliek tikai uzdevumi "viens uzraksts ir nepareizs"
  FILTER NOT EXISTS {
    ?p eliozo:topic eliozo:WeighingLabelledMasses .
    FILTER NOT EXISTS {
      ?p eliozo:problemText ?text .
      FILTER (CONTAINS(?text, "uzraks"))
    }
  }
  # Svēršanas uzdevumi, kuru atrisinājums izmanto divnieka vai trijnieka pakāpes
  FILTER NOT EXISTS {
    ?p eliozo:topic ?weighingTopic ;
       eliozo:problemSolution/eliozo:solutionText ?solution .
    ?weighingTopic skos:broader* eliozo:WeighingProblems .
    FILTER (CONTAINS(?solution, "2^") || CONTAINS(?solution, "3^"))
  }
}
ORDER BY ?sectionNumber ?topicNumber ?problemID
```

Vaicājums ir veidots paplašinātajai meklēšanai: tā parāda `?problemID` vērtības un
sagrupē tās pēc `?section` un `?subsection`, saglabājot `ORDER BY` secību. Sadaļas
ir sakārtotas pēc tematu numuriem (`topicNumber`), nevis pēc alfabēta.

Trīs `FILTER NOT EXISTS` bloki izslēdz tos pašus uzdevumus, ko `index_910.md` atlasa, kā
arī to `sameAs` kopijas. Vaicājums neizmanto `eliozo:problemGrade`. Atšķirībā no
`index_910.md` šeit `sameAs` kopijas pamatlīmeņa uzdevumiem paliek sarakstā.

`WeighingProblems` ir `skos-topics.csv` koka sakne, bet `OtherSearchProblems` un
`ProblemsWithHiddenInformation` ir atsevišķi temati ārpus tā, tāpēc tie ir norādīti
sarakstā `VALUES`. Uzdevums ar vairākiem tematiem parādās zem katra no tiem.

Paplašinātā meklēšana rāda ne vairāk kā $100$ rindas (noklusējums ir $20$), bet šis
vaicājums atgriež $104$. Pilnu rezultātu dod tieši `pyoxigraph`
(`Store.read_only(...).query(...)`); tā iegūts arī zemāk esošais saraksts.

### Atlasītie uzdevumu ID (izmantojot tematisko SPARQL)

Vaicājums atgriež $104$ rindas: $35$ dažādus uzdevumus, no kuriem daudzi ir vairākās sadaļās.

#### Svēršanas uzdevumi

* LV.NOL.2016.6.4
* LV.NOL.2019.5.2

#### Svēršanas procedūras veidošana

##### Svēršanas iznākumu šķirošana

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.5.2
* LV.AMO.2007.5.4
* LV.AMO.2015.5.5
* LV.NOL.2005.7.5
* LV.NOL.2006.10.5
* LV.NOL.2006.7.2
* LV.NOL.2007.10.1
* LV.NOL.2012.11.5
* LV.NOL.2013.11.3
* LV.NOL.2015.7.5
* LV.NOL.2016.7.4
* LV.NOL.2019.10.2
* LV.NOL.2019.6.2
* LV.NOL.2019.7.2
* LV.NOL.2019.8.2
* LV.NOL.2019.9.2
* LV.NOL.2020.8.5
* LV.NOL.2025.5.5
* LV.NOL.2025.6.5
* LV.SOL.2020.9.3
* LV.VOL.2004.10.5
* LV.VOL.2025.11.1
* LV.VOL.2025.9.4

##### Svēršanas secinājumi no pretējā

* LV.NOL.2019.9.2
* LV.NOL.2020.8.5
* LV.VOL.2025.11.1
* LV.VOL.2025.9.4
* LV.VOL.2026.5.4

##### Objektu grupu svēršana

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.5.2
* LV.AMO.2015.5.5
* LV.NOL.2005.7.5
* LV.NOL.2006.10.5
* LV.NOL.2006.7.2
* LV.NOL.2007.10.1
* LV.NOL.2012.11.5
* LV.NOL.2013.11.3
* LV.NOL.2015.7.5
* LV.NOL.2016.7.4
* LV.NOL.2019.10.2
* LV.NOL.2019.6.2
* LV.NOL.2019.7.2
* LV.NOL.2019.8.2
* LV.NOL.2019.9.2
* LV.NOL.2020.8.5
* LV.SOL.2020.9.3
* LV.VOL.2004.10.5
* LV.VOL.2025.11.1
* LV.VOL.2025.9.4

##### Īsta objekta atrašana un izmantošana

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.5.2
* LV.NOL.2006.10.5
* LV.NOL.2007.10.1
* LV.NOL.2015.7.5
* LV.NOL.2016.7.4
* LV.NOL.2019.7.2
* LV.SOL.2020.9.3
* LV.VOL.2004.10.5
* LV.VOL.2026.5.4

#### Svēršanas informācijas analīze

##### Svēršana ar vājāku mērķi

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.5.2
* LV.NOL.2005.7.5
* LV.NOL.2006.10.5
* LV.NOL.2006.7.2
* LV.NOL.2007.10.1
* LV.NOL.2012.11.5
* LV.NOL.2013.11.3
* LV.NOL.2016.7.4
* LV.NOL.2019.10.2
* LV.NOL.2019.7.2
* LV.NOL.2020.8.5
* LV.SOL.2020.9.3
* LV.VOL.2004.10.5
* LV.VOL.2026.5.4

##### Svēršanu skaita novērtējums

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.5.2
* LV.AMO.2015.5.5
* LV.NOL.2019.6.2
* LV.NOL.2019.8.2

#### Masas kā skaitļi svēršanā

##### Objekti ar zināmām masām

* LV.AMO.2007.5.4
* LV.NOL.2025.5.5
* LV.NOL.2025.6.5

#### Citi meklēšanas uzdevumi

* LV.AMO.2008.6.5
* LV.AMO.2013.8.5
* LV.AMO.2016.9.5
* LV.NOL.2005.8.3
* LV.NOL.2007.7.5
* LV.NOL.2012.6.5
* LV.NOL.2022.6.5

#### Uzdevumi ar apslēptu informāciju

* LV.AMO.2008.6.5
* LV.AMO.2013.8.5
* LV.AMO.2016.9.5
* LV.NOL.2005.8.3
* LV.NOL.2007.7.5
* LV.NOL.2012.6.5
* LV.NOL.2022.6.5


## SPARQL vaicājums (atslēgvārdi)

Vaicājums pilnā apjomā (ar komentāriem) glabājas failā `problems.rq`;
zemāk - tā būtiskā daļa.

```sparql
PREFIX eliozo: <http://www.dudajevagatve.lv/eliozo#>

SELECT ?problemID ?grade ?family ?diff
       (GROUP_CONCAT(DISTINCT ?domain;       separator="/") AS ?domains)
       (GROUP_CONCAT(DISTINCT ?questionType; separator="/") AS ?questionTypes)
WHERE {
  ?p a eliozo:Problem ;
     eliozo:problemID ?problemID ;
     eliozo:problemGrade ?grade ;
     eliozo:problemYear ?year ;
     eliozo:problemText ?text .
  OPTIONAL { ?p eliozo:domain ?domain }
  OPTIONAL { ?p eliozo:questionType ?questionType }
  OPTIONAL { ?p eliozo:_readingDifficulty ?diff }

  {
    # ---- (A) teksta zars: svēršanas uzdevumi ----------------------------
    ?p eliozo:problemText ?text .
    FILTER (CONTAINS(?text, "svēršan") || CONTAINS(?text, "sviras svar")
            || CONTAINS(?text, "sviru svar")
            || (CONTAINS(?text, "atsvar") && !CONTAINS(?text, "īpatsvar")))
    BIND (
      IF (CONTAINS(?text, "viltot") || CONTAINS(?text, "atšķirīg"), "Counterfeit",
      IF (CONTAINS(?text, "vieglāko") || CONTAINS(?text, "smagāko")
          || CONTAINS(?text, "visvieglāk") || CONTAINS(?text, "vissmagāk")
          || CONTAINS(?text, "sarindot"), "Extremes",
                                          "Weights")) AS ?family )
  }
  UNION
  {
    # ---- (B) birku zars: informācija bez svariem -------------------------
    ?p eliozo:problemText ?text .
    { ?p eliozo:_hasSolutionConcept "DecisionTree" }
    UNION
    { ?p eliozo:topic ?topicIRI .
      FILTER (CONTAINS(STR(?topicIRI), "SearchProblems")
              || CONTAINS(STR(?topicIRI), "ProblemsWithHiddenInformation")) }
    FILTER (!CONTAINS(?text, "svēršan") && !CONTAINS(?text, "sviras svar")
            && !CONTAINS(?text, "sviru svar"))
    FILTER (CONTAINS(?text, "jautājum") || CONTAINS(?text, "pārbaud")
            || CONTAINS(?text, "uzminēt") || CONTAINS(?text, "noskaidrot")
            || CONTAINS(?text, "ierīc"))
    BIND ("Questions" AS ?family)
  }

  FILTER (LANG(?text) = "" || LANGMATCHES(LANG(?text), "lv"))
  FILTER (?grade >= 5 && ?grade <= 12)
  FILTER (?year >= 2003 && ?year <= 2026)
}
GROUP BY ?problemID ?grade ?family ?diff
ORDER BY ?family ?grade ?problemID
```

**Kāpēc tieši tā atlasīts.**

* **Birku slānis šim tematam praktiski neeksistē.** Visā krātuvē nav nevienas
  birkas, kuras nosaukumā būtu "Weigh", "Balance", "Coin" vai "Scale".
  Vistuvākās ir jēdziens `DecisionTree` (30 uzdevumi), tēmas `SearchProblems`
  un `ProblemsWithHiddenInformation` (kopā 3 uzdevumi) un apakšdomēns
  `DOM_CombinatorialAlgorithms` (14 uzdevumi). Ar tām vien pietrūktu: temata
  kodola sērija - `LV.NOL.2019.7.2`, `LV.NOL.2019.8.2`, `LV.SOL.2020.9.3`,
  `LV.NOL.2016.7.4` - nav apbirkota nemaz. Tāpēc **galvenais ir teksta zars**,
  un birkas dod tikai papildinājumu.
* **Šis žanrs ir ļoti stabili formulēts.** Latviešu olimpiāžu tekstos gandrīz
  vienmēr parādās "svēršanām", "sviras svari bez atsvariem" vai "sviru svari".
  Tāpēc četri atslēgvārdi (`svēršan`, `sviras svar`, `sviru svar`, `atsvar`)
  noķer visu sēriju no 2003. līdz 2026. gadam. Precizitāte ir neparasti augsta:
  no $51$ atrastā uzdevuma tikai divi ir apšaubāmi (`LV.NOL.2026.12.4` -
  spēle ar atsvariem, `LV.NOL.2009.8.4` - līdzsvara identitāte, drīzāk algebra).
* **Viena viltus sakritība, ko izslēdzam atsevišķi:** vārds "**īp**atsvars"
  satur "atsvar" un ievelk `LV.NOL.2017.6.5` (par liepu un ozolu īpatsvaru
  parkā). To izmet `!CONTAINS(?text, "īpatsvar")`.
* **`?family` sadala pēc tā, *kas* jānoskaidro** - un tas sakrīt ar abu
  nodarbību dalījumu: `Counterfeit` (atrast viltoto vai pateikt, vai tā ir
  vieglāka/smagāka) ir $1.$ nodarbība; `Extremes` (vieglākais, smagākais,
  sarindošana) un `Questions` (informācija bez svariem) - $2.$ nodarbība;
  `Weights` (atsvari ar zināmām masām) der abām.
* **Otrais zars ievelk radniecīgos "informācijas" uzdevumus bez svariem** -
  mēģenes ar reaģentiem, minēšana ar jautājumiem, pārbaudes ierīce. Bez
  papildu teksta filtra (`jautājum`/`pārbaud`/`uzminēt`/`noskaidrot`/`ierīc`)
  `DecisionTree` birka ievelk arī lodīšu maiņas un skaitļu dzēšanas
  invariantu uzdevumus, kas šim tematam neder.
* **Attēlus NEIZSLĒDZAM.** Citos tematos noderīgais filtrs `!CONTAINS(?text,
  "![")` šeit tikai kaitētu: zīmējums gandrīz vienmēr ir sviras svaru
  ilustrācija (`LV.NOL.2025.6.5`), nevis uzdevuma nesējs.
* **Klases 5.-12.** Uzdevuma klase šeit gandrīz neko nenozīmē: tā pati
  $7$ monētu konstrukcija ir $5.$ klases komplektā (`LV.AMO.2003.5.2`), bet
  $25$ monētu variants - $9.$ klasē (`LV.SOL.2020.9.3`). Tāpēc ņemam plašu
  diapazonu un šķirojam ar roku.
* **Noderīgs blakusatradums:** šim tematam datubāzē ir savs `questionType`
  vērtība `Algorithm` ($9$ no atlasītajiem uzdevumiem). Tas ir vājāks signāls
  nekā teksts, bet der kā pārbaude.

Vaicājums atgriež **51 kandidātu**.

**Ko no garā saraksta apzināti neņēmām nodarbībās.** Prompta "pozitīvo
piemēru" sarakstā ir arī klasiskie $9$ monētu ($2$ svēršanas), $80$ monētu
($4$ svēršanas), $7$ monētu un $16$ radioaktīvo akmeņu uzdevumi. **Latvijas
olimpiāžu datubāzē to nav** - tie ir mācību grāmatu klasika, nevis olimpiāžu
uzdevumi. To vietā tīro $3^k$ ideju nes `LV.NOL.2019.8.2` ($26$ monētas, $3$
svēršanas), bet "radioaktīvā akmens" ideju - `LV.NOL.2022.6.5` ($64$ mēģenes,
$6$ pārbaudes). Ja šos klasiskos uzdevumus vajag nodarbībā, tie jāpievieno ar
roku no cita avota.

### Atlasītie uzdevumu ID (ar atslēgvārdiem)

Garais saraksts, sagrupēts pēc `?family` (51 uzdevums).

**Counterfeit** - atrast viltoto/atšķirīgo priekšmetu vai noteikt tā virzienu

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.5.2
* LV.AMO.2015.5.5
* LV.VOL.2026.5.4
* LV.NOL.2019.6.2
* LV.NOL.2015.7.5
* LV.NOL.2016.7.4
* LV.NOL.2019.7.2
* LV.NOL.2019.8.2
* LV.SOL.2020.9.3
* LV.VOL.2011.9.4
* LV.VOL.2025.9.4
* LV.NOL.2006.10.5
* LV.NOL.2007.10.1
* LV.VOL.2004.10.5
* LV.VOL.2025.11.1
* LV.AMO.2006.12.4
* LV.AMO.2016.12.5

**Extremes** - vieglākais, smagākais, sarindošana

* LV.NOL.2019.5.2
* LV.NOL.2016.6.4
* LV.AMO.2015.7.5
* LV.AMO.2017.8.4
* LV.NOL.2019.9.2
* LV.AMO.2017.11.4
* LV.NOL.2026.12.4

**Weights** - atsvari ar zināmām masām, līdzsvars, bilance

* LV.AMO.2007.5.4
* LV.NOL.2025.5.5
* LV.AMO.2003.6.5
* LV.AMO.2005.6.3
* LV.AMO.2006.6.2
* LV.NOL.2009.6.5
* LV.NOL.2025.6.5
* LV.NOL.2005.7.5
* LV.NOL.2006.7.2
* LV.NOL.2009.8.4
* LV.NOL.2020.8.5
* LV.VOL.2023.9.2
* LV.NOL.2019.10.2
* LV.VOL.2020.10.5
* LV.VOL.2023.10.2
* LV.AMO.2008.11.5
* LV.NOL.2012.11.5
* LV.NOL.2013.11.3

**Questions** - informācija bez svariem: jautājumi, testi, ierīces

* LV.AMO.2008.6.5
* LV.NOL.2012.6.5
* LV.NOL.2022.6.5
* LV.NOL.2007.7.5
* LV.AMO.2013.8.5
* LV.NOL.2005.8.3
* LV.AMO.2016.9.5


## 1.nodarbības saturs

Pirmā nodarbība ir par **procedūras uzbūvi**: kā atrast atšķirīgo priekšmetu
un - galvenais - kā to pierakstīt tā, lai der **visos** gadījumos. Sākam ar
novērojumu, ka sviras svariem ir *trīs* iznākumi, nevis divi: kreisais
smagāks, labais smagāks, līdzsvars. Tāpēc dabiskais gājiens ir dalīt priekšmetus
**trijās** daļās, nevis uz pusēm, un pēc katras svēršanas viena daļa paliek kā
"aizdomās turamā". No tā uzreiz izriet skaitļi $3, 9, 27$, un $26$ monētu
uzdevums kļūst caurskatāms. Otrā nodarbības puse ir veltīta biežākajai kļūdai:
skolēns apraksta tikai to zaru, kurā svari nosveras uz vienu pusi, un aizmirst
pateikt, ko darīt līdzsvara gadījumā. Tāpēc katru risinājumu pierakstām kā
**lēmumu koku** - katrai svēršanai visi trīs zari, katram zaram nākamais solis.
Pa ceļam parādās otra svarīga doma: dažreiz uzdevums prasa **mazāk**, nekā
šķiet ("noskaidrot, vai atšķirīgā monēta ir vieglāka vai smagāka, pašu monētu
atrast nav nepieciešams"), un tieši tāpēc pietiek ar divām svēršanām tur, kur
monētas atrašanai vajadzētu trīs.

*Aptuvenais 90 minūšu plāns:* $10$ min - sviras svaru trīs iznākumi un
dalīšana trijās daļās; $20$ min - $1.1$ piemērs pie tāfeles ar pilnu lēmumu
koku; $15$ min - iesildīšanās uzdevumi patstāvīgi; $20$ min - $1.2$ piemērs
(vājākais jautājums); $15$ min - $1.3$ piemērs; $10$ min - kopsavilkums un
mājasdarba trepes izskaidrošana.

Šai nodarbībai specifiski sasniedzamie rezultāti:

* SR: Pamato, ka viena svēršana dod **trīs** iznākumus, un izvēlas dalījumu
  trijās (nevis divās) daļās; nosauc, cik priekšmetu paliek katrā zarā.
* SR: Pieraksta risinājumu kā lēmumu koku: katrai svēršanai apraksta **visus
  trīs** iznākumus un katram - nākamo soli, nevis tikai "veiksmīgo" zaru.
* SR: Pārliecinās, ka procedūra strādā arī sliktākajā gadījumā, un pārbauda to
  uz zara ar vislielāko palikušo priekšmetu skaitu.
* SR: Izšķir uzdevumus "atrast priekšmetu" un "noskaidrot tikai virzienu
  (vieglāks/smagāks)" un paskaidro, kāpēc otrajam pietiek ar mazāk svēršanām.

### Skaidrojamie piemēri

#### 1.1. LV.NOL.2019.8.2 - kāpēc tieši trijās daļās

Zināms, ka no $26$ monētām viena ir viltota - tā ir vieglāka nekā pārējās,
kurām visām ir vienāda masa. Kā ar trīs svēršanām uz sviras svariem bez
atsvariem atrast viltoto monētu?

* *Saprašana:* Atbilde ir **procedūra**, nevis skaitlis. To var uzskatīt par
  pabeigtu tikai tad, ja cits cilvēks to var izpildīt, nekā vairāk nezinot.
* *Izpēte:* Cik dažādus iznākumus dod viena svēršana? Trīs. Cik dažādas
  atbildes ir jāatšķir? $26$. Kāda ir mazākā $k$ vērtība, ar kuru $3^k \geq 26$?
* *Pārformulēšana:* Katrai svēršanai jāsadala aizdomās turamās monētas trijās
  pēc iespējas vienādās daļās; divas no tām liek uz kausiem, trešā paliek malā.
* *Risināšana:* $26 = 9+9+8$. Sveram $9$ pret $9$. Ja viens kauss vieglāks -
  viltotā ir tur ($9$ monētas); ja līdzsvars - viltotā ir malā atstātajā
  kaudzītē ($8$ monētas). Tālāk tāpat: $9 = 3+3+3$, tad $3 = 1+1+1$. Trīs
  svēršanas. (*Piezīme:* $8$ monētu gadījumu var nepētīt atsevišķi - pievieno
  tai vienu jau zināmu īsto monētu.)
* *Atskats:* Cik monētas šī procedūra izturētu ar trim svēršanām? Ar četrām?
  Kur spriedumā tika izmantots tas, ka viltotā ir **vieglāka**, nevis vienkārši
  citāda?

#### 1.2. LV.NOL.2016.7.4 - vājāks jautājums maksā mazāk

Dotas $13$ pēc ārējā izskata vienādas monētas. No tām $12$ monētas ir ar
vienādu masu, bet viena - ar atšķirīgu. Kā ar divām svēršanām noskaidrot, vai
atšķirīgā monēta ir vieglāka vai smagāka par pārējām? Pašu monētu atrast nav
nepieciešams.

* *Saprašana:* Salīdzini ar $1.1$: tur bija zināms virziens un jāatrod monēta,
  šeit - otrādi. Cik dažādas atbildes tagad jāatšķir? Tikai **divas**.
* *Izpēte:* Ar divām svēršanām var atšķirt līdz $9$ gadījumiem. Atrast monētu
  starp $13$ nevarētu - bet atbildēt uz jautājumu "vieglāka vai smagāka" var.
* *Risināšana:* Liekam $6$ pret $6$.
  * Līdzsvars - atšķirīgā ir tā, kas nebija uz svariem. Otrā svēršana: salīdzini
    to ar jebkuru nosvērto monētu, un virziens ir redzams.
  * Nav līdzsvara - pieņemsim, ka kreisais kauss vieglāks. Otrā svēršana:
    ņemam **kreisā kausa** $6$ monētas un liekam $3$ pret $3$. Ja līdzsvars -
    visas sešas ir vienādas, tātad atšķirīgā bija labajā kausā un ir
    **smagāka**. Ja nav līdzsvara - atšķirīgā ir kreisajā sešiniekā un ir
    **vieglāka**.
* *Atskats:* Kur risinājumā izmantots, ka monētu skaits ir tieši $13$? Gandrīz
  nekur - tāpēc tas pats spriedums bez izmaiņām der $14$ monētām
  (`LV.NOL.2019.7.2`) un $25$ monētām (`LV.SOL.2020.9.3`). Kāds ir lielākais
  monētu skaits, kuram šī metode vēl strādā?

#### 1.3. LV.NOL.2020.8.5 - kad viens zars vēl nav atbilde

Dotas $8$ pēc ārējā izskata vienādas monētas. Ir zināms, ka vai nu visām tām
masas ir vienādas, vai arī $4$ monētām ir viena masa, bet $4$ monētām - cita
masa. Kā ar $2$ svēršanām uz sviras svariem bez atsvariem var noskaidrot, kura
no iespējām pastāv īstenībā?

* *Saprašana:* Atbilde ir "jā/nē" par diviem scenārijiem. Uzmanību: ja svari
  **nav** līdzsvarā, atbilde ir gatava uzreiz - bet ja ir līdzsvarā, tas vēl
  neko nenozīmē.
* *Izpēte:* Sveram $3$ pret $3$. Kādos gadījumos $3+3$ var būt līdzsvarā, ja
  monētas tomēr ir divu veidu? (Ja katrā kausā ir divas vienas un viena otras
  masas monēta.) Kas tad ir abas nesvērtās monētas?
* *Risināšana:* Ja pirmajā svēršanā nav līdzsvara - ir divu veidu monētas,
  gatavs. Ja ir līdzsvars, tad vai nu visas astoņas ir vienādas, vai arī abas
  nesvērtās ir viena veida, bet katrā kausā ir $2+1$. Otrā svēršana: no viena
  kausa noņemam divas monētas un to vietā liekam abas nesvērtās. Līdzsvars -
  visas astoņas vienādas; nav līdzsvara - divu veidu monētas.
* *Atskats:* Šis ir tipisks gadījums, kad **līdzsvars nav atbilde, bet
  jautājums**. Pārbaudi savu pierakstu: vai tajā ir teikts, ko darīt katrā no
  abiem pirmās svēršanas iznākumiem?


## 2.nodarbības saturs

Otrā nodarbība maina skatpunktu: nevis "kā izdarīt", bet **"cik ar to var
uzzināt"**. Sākam ar pretējo galu - ar uzdevumiem, kur svēršanu skaits ir liels
un pats par sevi ir atbilde ($20$ monētas, $28$ svēršanas), un parādām
turnīra ideju: vispirms sadala pa pāriem, tad atsevišķi meklē uzvarētāju starp
"uzvarētājiem" un zaudētāju starp "zaudētājiem". Tālāk apskatām gadījumu, kad
viens mērījums dod tikai **divus** iznākumus (reaģents rāda vai nerāda vīrusu),
un tad dabiskie skaitļi ir nevis $3^k$, bet $2^k$: $64$ mēģenes un $6$
pārbaudes ir tieši $2^6$. Nodarbības kulminācija ir uzdevums, kurā izrādās, ka
ar svariem **principā nevar** uzzināt visu: ja katrā kausā jāliek tieši divas
bumbiņas, tad iespējamas tikai trīs dažādas svēršanas, un divas no četrām
bumbiņām paliek neatšķiramas. Tā ir pirmā reize, kad skolēni redz, ka atbilde
"nav iespējams" pamatojama, **uzskaitot visu, ko mērinstruments spēj pateikt**,
un ka atšķirība var objektīvi pastāvēt, bet nebūt izmērāma.

*Aptuvenais 90 minūšu plāns:* $10$ min - atkārtojums: cik iznākumu dod viena
svēršana, un kāpēc tas nosaka skaitļus $3^k$; $20$ min - $2.1$ piemērs
(turnīra ideja $10+9+9$); $15$ min - iesildīšanās uzdevumi patstāvīgi;
$15$ min - $2.2$ piemērs ($2^k$ un dalīšana uz pusēm); $20$ min - $2.3$
piemērs ar pilno pārlasi un secinājumu "nav iespējams"; $10$ min -
kopsavilkums: novērtējums un konstrukcija ir **divas** atsevišķas atbildes
daļas.

Šai nodarbībai specifiskie sasniedzamie rezultāti:

* SR: Saskaita, cik dažādas atbildes uzdevumā jāatšķir, un salīdzina to ar
  $3^k$ (sviras svari) vai $2^k$ (jā/nē pārbaude), lai novērtētu vajadzīgo
  darbību skaitu.
* SR: Atšķir divas atbildes daļas - **konstrukciju** ("lūk, procedūra") un
  **novērtējumu** ("ar mazāk nepietiek") - un zina, ka katrai vajag savu
  pamatojumu.
* SR: Lieto turnīra shēmu ($n/2$ svēršanas pāriem, tad atsevišķi vieglākais un
  smagākais) un saskaita kopējo svēršanu skaitu.
* SR: Pamato, ka kaut ko noskaidrot **nav iespējams**, uzskaitot visus
  mērinstrumenta iespējamos iznākumus un parādot, ka diviem dažādiem
  stāvokļiem tie sakrīt.

### Skaidrojamie piemēri

#### 2.1. LV.NOL.2016.6.4 - turnīrs divos virzienos

Dotas $20$ pēc ārējā izskata vienādas monētas, bet visas to masas ir dažādas.
Kā, izmantojot sviras svarus bez atsvariem, ar $28$ svēršanām atrast gan pašu
vieglāko, gan pašu smagāko monētu?

* *Saprašana:* Šeit svari vienmēr nosveras (visas masas dažādas) - tātad viena
  svēršana dod tikai **divus** iznākumus, nevis trīs.
* *Izpēte:* Cik svēršanu vajag, lai atrastu tikai smagāko? ($19$ - kā izslēgšanas
  turnīrā.) Un tikai vieglāko? Arī $19$. Kopā būtu $38$ - par daudz. Kur ir
  lieks darbs?
* *Pārformulēšana:* Ja $A$ vienreiz zaudējis, tas nevar būt smagākais. Tātad
  pēc vienas svēršanas kandidātu skaits **abiem** meklējumiem samazinās uzreiz.
* *Risināšana:* Sadala $20$ monētas $10$ pāros un salīdzina katru pāri - $10$
  svēršanas. Smagākās liek vienā kaudzītē, vieglākās - otrā. Smagākā ir
  jāmeklē tikai starp $10$ "uzvarētājiem" - tur pietiek ar $9$ svēršanām
  (svaros paliek smagākā, nākamā nāk klāt). Tāpat vieglākā - starp $10$
  "zaudētājiem", vēl $9$ svēršanas. Kopā $10+9+9 = 28$.
* *Atskats:* Uzraksti formulu $n$ monētām: $\frac{n}{2} + (\frac{n}{2}-1) +
  (\frac{n}{2}-1)$. Pārbaudi ar $n=15$ (`LV.NOL.2019.5.2`, kur viena monēta
  paliek bez pāra) - vai sanāk uzdevumā prasītās $21$ svēršanas?

#### 2.2. LV.NOL.2022.6.5 - kad iznākumu ir tikai divi

Laboratorijā $64$ mēģenēs atrodas siekalu paraugi. Zināms, ka viens paraugs ir
inficēts ar vīrusu. Laborantam ir $6$ testa trauki un $6$ reaģenti; reaģents,
ielejot to traukā ar siekalu maisījumu, uzrāda vai neuzrāda vīrusa klātbūtni un
pēc tam kļūst neaktīvs. Kā ar $6$ pārbaudēm noskaidrot, kurā paraugā ir vīruss?

* *Saprašana:* Svaru te nav, bet uzdevums ir tas pats: cik daudz var uzzināt ar
  sešiem mērījumiem. Cik iznākumu dod viena pārbaude? **Divi** - rāda vai nerāda.
* *Izpēte:* Cik atbildes jāatšķir? $64$. Un $2^6 = 64$ - tieši tik. Tātad
  procedūrai jābūt tādai, kurā **katra** pārbaude nogriež tieši pusi.
* *Risināšana:* Pirmajā traukā sajauc siekalas no $32$ mēģenēm. Ja reaģents
  rāda vīrusu - tas ir starp šīm $32$; ja ne - starp pārējām $32$. Pārējās
  noliek malā. Tālāk tāpat: $32 \to 16 \to 8 \to 4 \to 2 \to 1$. Sešas
  pārbaudes.
* *Atskats:* Kāpēc šeit dalām uz **pusēm**, bet $1.1$ uzdevumā dalījām
  **trijās** daļās? Kas mainītos, ja mēģeņu būtu $65$? Un ja būtu $100$?

#### 2.3. LV.AMO.2015.7.5 - kad svari principā nevar pateikt

Uz galda stāv četras pēc izskata vienādas bumbiņas, to masas attiecīgi ir
$10, 11, 12$ un $13$ grami. Vai ar dažām svēršanām uz sviru svariem bez
atsvariem, kur katrā kausā drīkst ielikt tieši divas bumbiņas, iespējams
**(A)** atrast visvieglāko un vissmagāko bumbiņu; **(B)** noteikt katras
bumbiņas masu?

* *Saprašana:* "Ar dažām svēršanām" nozīmē, ka svēršanu skaits nav ierobežots.
  Tātad jautājums ir nevis par ātrumu, bet par to, ko svari **vispār** spēj
  pateikt.
* *Izpēte:* Ja katrā kausā jāliek tieši divas bumbiņas, tad svēršanā piedalās
  visas četras. Cik dažādu svēršanu vispār eksistē? Sadali četras bumbiņas
  pāros - tādu sadalījumu ir tikai **trīs**.
* *Risināšana:* Izdarām visas trīs: $10+11 < 12+13$; $10+12 < 11+13$;
  $10+13 = 11+12$. **(A)** Smagākā ir tā bumbiņa, kas abās nevienādajās
  svēršanās bija uz smagākā kausa; vieglākā - tā, kas abās bija uz vieglākā.
  Tātad jā. **(B)** Bumbiņas $11$ un $12$ visos trīs rezultātos uzvedas
  vienādi - tās apmainot vietām, visi trīs rezultāti paliek tie paši. Tātad nē.
* *Atskats:* Šis ir pierādījums, ka kaut kas **nav iespējams**, un tas
  neizmanto nekādu triku - tikai visu iespējamo mērījumu uzskaitījumu.
  Salīdzini ar `LV.AMO.2017.8.4`, kur atsvaru ir pieci, katrā kausā atkal tieši
  divi - un tur atbilde abām daļām ir "jā". Kas mainās, kad atsvaru ir pieci,
  nevis četri?
