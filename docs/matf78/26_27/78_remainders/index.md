---
layout: default
title: "7.4.temats: Dalāmība un atlikumi: Darbības ar dažādu krāsu skaitļiem"
permalink: /matf78/26_27/78_remainders/
---
# 7.4.temats. Dalāmība un atlikumi: Darbības ar dažādu krāsu skaitļiem

**Mērķis:** Sadalīt veselos skaitļus atlikumu klasēs ("nokrāsot" tos pēc
atlikuma, dalot ar $m$) un rēķināt ar atlikumiem, nevis ar pašiem skaitļiem:
summas, reizinājuma un pakāpes atlikumu nosaka saskaitāmo un reizinātāju
atlikumi. Izmantot to, lai atrastu lielu skaitļu pēdējo ciparu vai atlikumu
(periodiskums), lai pamatotu neiespējamību (pārlasot visas atlikumu klases)
un lai kombinētu dalāmības pazīmes, sadalot dalītāju savstarpēji pirmos
reizinātājos.

* **Uzdevumu lapa:** {% include doc_links.html url="/matf78/26_27/78_remainders/problems/" %}
* **1.nodarbības materiāls:** {% include doc_links.html url="/matf78/26_27/78_remainders/class1/" %}
* **2.nodarbības materiāls:** {% include doc_links.html url="/matf78/26_27/78_remainders/class2/" %}
{: .small}

* SR: Aprēķina lielu pakāpju un rekurentu virkņu atlikumus, izmantojot
  pēdējo ciparu / atlikumu periodiskumu.
* SR: Sadala naturālos skaitļus atlikumu klasēs pēc dotā moduļa un lieto šo
  sadalījumu gan skaitīšanas, gan neiespējamības uzdevumos (piem., kvadrāta
  atlikums, dalot ar $4$, ir tikai $0$ vai $1$).
* SR: Kombinē dalāmības pazīmes ar sadalīšanu pirmreizinātājos; lieto
  savstarpēju pirmskaitļu īpašību (ja skaitlis dalās ar $m$ un $n$, kas ir
  savstarpēji pirmskaitļi, tad tas dalās ar $mn$) un atšķir to no nepareiziem
  vispārinājumiem.

**Daži piemēri:**

* [LV.AMO.2011.7.3](https://eliozo.dudajevagatve.lv/problem?problemid=LV.AMO.2011.7.3)
  (skaitlis ar dotiem atlikumiem, dalot ar $2010$ un $2011$ — dalīšana ar
  atlikumu $a = bq + r$),
* [LV.AMO.2012.8.4](https://eliozo.dudajevagatve.lv/problem?problemid=LV.AMO.2012.8.4)
  ($11$ skaitļi pa apli, katru trīs pēc kārtas summa dalās ar $5$ — vienādi
  atlikumi ik pēc trim vietām),
* [LV.NOL.2015.8.1](https://eliozo.dudajevagatve.lv/problem?problemid=LV.NOL.2015.8.1)
  ($49^5 \pm 7^9$ dalās ar $2$ un ar $6$ — pakāpju atlikumi),
* [LV.AMO.2023.7.2](https://eliozo.dudajevagatve.lv/problem?problemid=LV.AMO.2023.7.2)
  (lielākais septiņciparu skaitlis, kas dalās ar $12 = 4 \cdot 3$ —
  dalāmības pazīmju kombinēšana),
* [LV.NOL.2022.7.2](https://eliozo.dudajevagatve.lv/problem?problemid=LV.NOL.2022.7.2)
  (vai ciparu summas dalāmība ar $27$ garantē skaitļa dalāmību ar $27$? —
  pretpiemērs nepareizam vispārinājumam).



## 1.nodarbības saturs

Pirmajā nodarbībā ieviešam **dalīšanu ar atlikumu** $a = bq + r$,
$0 \le r < b$, un **atlikumu klases**: dalot ar $3$, visi skaitļi sadalās
trīs "krāsās" $3k$, $3k+1$, $3k+2$. Galvenais novērojums — summas un
reizinājuma atlikums ir atkarīgs tikai no saskaitāmo/reizinātāju atlikumiem —
tiek pierakstīts kā saskaitīšanas un reizināšanas tabula (vispirms pēc
moduļa $2$ un $3$, pēc tam pēc moduļa $10$, t.i., pēdējais cipars). No tā
izriet **periodiskums**: ja nākamais virknes loceklis (pēdējais cipars,
atlikums, decimāldaļas cipars) atkarīgs tikai no iepriekšējā atlikuma, tad,
līdzko atlikums atkārtojas, atkārtojas viss turpinājums. Tad, lai atrastu
$2014$. locekli, pietiek atrast $2014$ atlikumu, dalot ar perioda garumu.
Nodarbības otrajā pusē — skaitīšanas un optimizācijas uzdevumi, kuros
atlikumu klases kalpo par "kastēm" (saikne ar Dirihlē principu, 3. temats).

Šai nodarbībai specifiskie sasniedzamie rezultāti:

* SR: Pieraksta skaitli formā $mk + r$ un no tā secina summas, starpības un
  reizinājuma atlikumu; aizpilda atlikumu saskaitīšanas un reizināšanas
  tabulu nelielam modulim.
* SR: Atrod virknes (pakāpju pēdējo ciparu, summu $1+2+\ldots+n$,
  decimāldaļas ciparu) periodu un **pamato**, kāpēc tas tiešām atkārtojas —
  nevis tikai "redzams no pirmajiem locekļiem".
* SR: Atrod $N$-tā locekļa vērtību, izmantojot $N$ atlikumu, dalot ar perioda
  garumu, un pārbauda "par vienu nobīdes" kļūdas (vai numerācija sākas ar
  $0$ vai $1$?).
* SR: Saskaita, cik skaitļu no $1$ līdz $N$ pieder katrai atlikumu klasei, un
  izmanto klases kā "kastes" skaitīšanas un optimizācijas uzdevumos.

### Skaidrojamie piemēri

#### 1.1. LV.AMO.2022B.6.3 — pēdējā cipara tabula un periods

Tumšā rudens vakarā Māris izdomāja saskaitīt visus naturālos skaitļus no $1$
līdz $n$, kur $n$ ir kāds naturāls skaitlis. Vai var gadīties, ka Māris
ieguva summu, kuras pēdējais cipars ir **(A)** $8$, **(B)** $9$?

* *Saprašana:* Jautājums "vai var gadīties" prasa vai nu **piemēru**, vai
  **pierādījumu visiem $n$**. Kurai daļai, visticamāk, pietiks ar piemēru?
* *Izpēte:* Aprēķini summu $S_n = 1 + 2 + \ldots + n$ pēdējos ciparus pēc
  kārtas: $1, 3, 6, 0, 5, 1, 8, \ldots$ Lai iegūtu nākamo, pietiek iepriekšējās
  summas pēdējam ciparam pieskaitīt $n$ pēdējo ciparu. (A) daļai jau ir
  piemērs: $S_7 = 28$.
* *Pārformulēšana:* Vai pēdējie cipari atkārtojas? Pēc $20$ soļiem
  $S_{n+20} - S_n = (n+1) + \ldots + (n+20) = 20n + 210$ beidzas ar $0$.
  Tātad pēdējo ciparu virknei ir periods $20$, un pietiek izrakstīt pirmos
  $20$.
* *Risināšana:* Pirmajos $20$ pēdējos ciparos ir tikai $0, 1, 3, 5, 6, 8$.
  Cipars $9$ neparādās nevienā periodā — (B) nevar.
* *Atskats:* Ar tabulu vien nepietiek — vajadzīgs teikums, **kāpēc** pēc $20$
  locekļiem viss atkārtojas. Kuri vēl pēdējie cipari nekad neparādās? (Un kā
  to var redzēt no formulas $S_n = n(n+1)/2$?)

#### 1.2. LV.AMO.2014.8.1 — periods dalīšanā "stabiņā"

Skaitli $\frac{1}{13}$ pārveidoja par bezgalīgu decimāldaļu un tajā
izsvītroja $2014.$ ciparu aiz komata. Kurš skaitlis lielāks — sākotnējais vai
iegūtais?

* *Izpēte:* Izdali $1$ ar $13$ stabiņā un pieraksti katrā solī arī
  **atlikumu**: $10, 9, 12, 3, 4, 1, \ldots$ — atlikums $1$ atkārtojas, un
  dalījums sākas no jauna. $\frac{1}{13} = 0{,}(076923)$.
* *Pārformulēšana:* Kāpēc periods ir garantēts? Katrs nākamais cipars
  atkarīgs tikai no iepriekšējā atlikuma, bet dažādu atlikumu ir ne vairāk
  kā $12$. (Dirihlē princips!)
* *Risināšana:* $2014 = 335 \cdot 6 + 4$, tātad $2014.$ cipars ir tāds pats kā
  $4.$ cipars — tas ir $9$. Pēc izsvītrošanas tā vietā stājas nākamais cipars
  $2$. Pirmie $2013$ cipari sakrīt, $2 < 9$, tātad iegūtais skaitlis ir
  **mazāks**.
* *Atskats:* Pārbaudi nobīdi: ja atlikums, dalot ar $6$, būtu $0$, kurš perioda
  cipars tas būtu — pirmais vai sestais? Kāda būtu atbilde, ja izsvītrotu
  $2016.$ ciparu?

#### 1.3. LV.SOL.2005.7.4 — atlikumu klases kā kastes; piemērs + novērtējums

Kādu lielāko daudzumu naturālo skaitļu no $1$ līdz $2004$ var izvēlēties tā,
lai nekādu divu izvēlēto skaitļu summa nedalītos ar $3$?

* *Saprašana:* Summas dalāmība ar $3$ ir atkarīga tikai no saskaitāmo
  atlikumiem. Sadali skaitļus trīs klasēs — atlikums $0$, $1$, $2$; katrā
  klasē ir $668$ skaitļi.
* *Izpēte:* Aizpildi atlikumu saskaitīšanas tabulu pēc moduļa $3$. Kuri pāri
  dod summu ar atlikumu $0$? $0+0$ un $1+2$.
* *Pārformulēšana:* Tātad no klases "$0$" drīkst ņemt **ne vairāk kā vienu**
  skaitli, un nedrīkst vienlaikus ņemt skaitli no klases "$1$" un no klases
  "$2$". Labākais: visa klase "$1$" (vai "$2$") un viens skaitlis no klases
  "$0$".
* *Risināšana:* Piemērs: $3$ un visi skaitļi $1, 4, 7, \ldots, 2002$ — kopā
  $669$. Novērtējums: sadali skaitļus pāros $(1;2), (4;5), \ldots,
  (2002;2003)$ — $668$ pāri — un vēl $668$ skaitļi, kas dalās ar $3$. No
  katra pāra var ņemt ne vairāk kā vienu, no dalāmajiem ar $3$ — arī ne
  vairāk kā vienu. Kopā ne vairāk kā $668 + 1 = 669$.
* *Atskats:* Atbildē ir divas daļas — piemērs un novērtējums. Novērtējumā
  pāri $(3k+1; 3k+2)$ ir Dirihlē "kastes". Kas mainās, ja summa nedrīkst
  dalīties ar $4$?


## 2.nodarbības saturs

Otrajā nodarbībā atlikumi kalpo **neiespējamības pierādījumiem** un
**dalāmības pazīmju kombinēšanai**. Vispirms atgādinām, ka skaitlis un tā
ciparu summa dod vienādus atlikumus, dalot ar $3$ un ar $9$ (jo $10, 100,
1000, \ldots$ dod atlikumu $1$), un ka tas **nav** spēkā ar $27$ vai citiem
dalītājiem. Tad — ja dalītājs ir savstarpēji pirmu skaitļu reizinājums
($12 = 4 \cdot 3$, $18 = 2 \cdot 9$, $72 = 8 \cdot 9$), dalāmību pārbauda pa
reizinātājiem, bet $24 = 4 \cdot 6$ tā sadalīt nedrīkst. Trešais pavediens —
**kvadrātu atlikumi**: pārlasot visas atlikumu klases, redzam, ka $n^2$,
dalot ar $3$, dod tikai $0$ vai $1$, dalot ar $4$ — tikai $0$ vai $1$, dalot
ar $9$ — tikai $0, 1, 4, 7$. No tā iegūst īsus pierādījumus, ka kāds
vienādojums vai kāda ciparu summa nav iespējama. Nodarbības beigās —
uzdevumi, kuros atlikumu spriedumu kombinē ar optimizāciju (lielākais
skaitlis ar dotām īpašībām) vai ar pārlasi.

Šai nodarbībai specifiskie sasniedzamie rezultāti:

* SR: Pamato, kāpēc skaitlis un tā ciparu summa dod vienādus atlikumus,
  dalot ar $9$, un lieto to atlikuma (ne tikai dalāmības) aprēķinam.
* SR: Sadala dalītāju **savstarpēji pirmos** reizinātājos un pārbauda katru
  atsevišķi; ar pretpiemēru parāda, ka bez savstarpējas pirmības apgalvojums
  ir nepareizs (piem., $12$ dalās ar $4$ un ar $6$, bet ne ar $24$).
* SR: Neiespējamības pierādījumā izvēlas piemērotu moduli un **pārlasa visas**
  atlikumu klases (tabula $n \mapsto n^2$), nevis tikai dažus piemērus.
* SR: Optimizācijas uzdevumā ("lielākais skaitlis / lielākā ciparu summa")
  uzraksta abas daļas: piemēru un pamatojumu, kāpēc lielāks nav iespējams.

### Skaidrojamie piemēri

#### 2.1. LV.NOL.2024.7.2 — $18 = 2 \cdot 9$ un ciparu summa

Kāda lielākā ciparu summa var būt desmitciparu skaitlim, kas dalās ar $18$?

* *Saprašana:* Kāda ir lielākā iespējamā desmitciparu skaitļa ciparu summa
  vispār? $10 \cdot 9 = 90$ — tikai skaitlim $9999999999$.
* *Pārformulēšana:* $18 = 2 \cdot 9$, un $2$ un $9$ ir savstarpēji
  pirmskaitļi. Tātad skaitlis dalās ar $18$ tieši tad, ja tas ir pāra skaitlis
  un tā ciparu summa dalās ar $9$.
* *Risināšana:* Summa $90$ nav iespējama, jo $9999999999$ ir nepāra.
  Nākamā summa, kas dalās ar $9$, ir $81$ — piemēram, $9999999990$ (pāra,
  ciparu summa $81$). Summas no $82$ līdz $89$ nedalās ar $9$.
* *Atskats:* Kāpēc novērtējumā nedrīkst aplūkot summas $82, \ldots, 89$?
  Vai to pašu spriedumu varētu veikt ar $36 = 4 \cdot 9$? (Pēdējie divi
  cipari $99$ vairs neder.)

#### 2.2. LV.NOL.2022.7.2 — kad ciparu summas pazīme nedarbojas

Vai visi naturāli skaitļi, kuru ciparu summa dalās ar $27$, arī paši dalās ar
$27$?

* *Saprašana:* Apgalvojums "visi ... dalās" ir vispārīgs; lai to apgāztu,
  pietiek ar **vienu pretpiemēru**, bet tas ir jāpārbauda pilnībā.
* *Izpēte:* Kāpēc pazīme strādā ar $9$? $\overline{abcd} = 1000a + 100b + 10c
  + d = 999a + 99b + 9c + (a+b+c+d)$, un $999, 99, 9$ dalās ar $9$. Vai $999$,
  $99$, $9$ dalās ar $27$? Nē — tātad pazīmei nav pamata.
* *Risināšana:* Pretpiemērs: $9981$ — ciparu summa $27$, bet
  $9981 = 27 \cdot 369 + 18$. Der arī $1899$ un $2799$ (bet ne $3699 = 27 \cdot 137$!).
  Atbilde: nē.
* *Atskats:* Kā ātri atrast pretpiemēru? Skaitlis ar ciparu summu $27$
  noteikti dalās ar $9$; starp $9$ reizinātājiem tikai katrs trešais dalās ar
  $27$. Tātad "nejauši izvēlēts" skaitlis ar ciparu summu $27$ visticamāk
  der.

#### 2.3. LV.VOL.2019.9.3 — kvadrātu atlikumi neiespējamības pierādījumā

Vai naturāla skaitļa kvadrāta ciparu summa var būt **(A)** $19$,
**(B)** $2019$?

* *Saprašana:* Ciparu summa un pats skaitlis dod vienādus atlikumus, dalot ar
  $3$ un ar $9$. Tātad jautājums ir par $n^2$ atlikumiem.
* *Izpēte:* Aizpildi tabulu $n \bmod 9 \mapsto n^2 \bmod 9$: kvadrāti dod
  tikai atlikumus $0, 1, 4, 7$. $19$ dod atlikumu $1$ — iespējams; $2019$ dod
  atlikumu $3$ — aizdomīgs.
* *Risināšana:* (A) Var: $17^2 = 289$, $2 + 8 + 9 = 19$. (B) Ja $n^2$ ciparu
  summa ir $2019$, tad $n^2$ dalās ar $3$, tātad arī $n$ dalās ar $3$, un
  $n^2$ dalās ar $9$. Bet tad arī ciparu summai jādalās ar $9$, un $2019$ ar
  $9$ nedalās. Nevar.
* *Atskats:* Pamatojumā izmantots "ja $n^2$ dalās ar $3$, tad $n$ dalās ar
  $3$" — kā to pierāda ar atlikumiem? Kā (A) daļai atrast piemēru,
  nevis minēt? (Meklē $n$, kas dod atlikumu $1$ vai $8$, dalot ar $9$.) Šis
  ir $9.$ klases uzdevums — spēcīgākajiem.
