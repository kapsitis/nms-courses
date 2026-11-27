---
layout: default
title: "7.4.A. Dalāmība un atlikumi: Atlikumu klases un periodi"
permalink: /matf78/26_27/78_remainders/class1/

docx_header: "7.4.A. Dalāmība un atlikumi: Atlikumu klases un periodi"
docx_footer: "ĀVĢ 7.-8.klašu matemātikas fakultatīvs"
docx_font: "Calibri"
docx_fontsize: 10
docx_heading_font: "Calibri Light"
docx_heading_color: "2F5496"
docx_heading1_size: 14
geometry: "a4paper, top=2.54cm, bottom=2.54cm, left=2.54cm, right=2.54cm"
---

# 7.4.A. Dalāmība un atlikumi: Atlikumu klases un periodi

> Katru veselu skaitli $a$ var vienā vienīgā veidā uzrakstīt kā
> $a = mq + r$, kur $0 \le r < m$. Skaitli $r$ sauc par $a$ **atlikumu**,
> dalot ar $m$.

**Atlikumu klases.** Dalot ar $m$, visi skaitļi sadalās $m$ "krāsās"
(klasēs) pēc atlikuma $0, 1, \ldots, m-1$. Piemēram, dalot ar $3$:
$3k$, $3k+1$, $3k+2$.

**Darbības ar atlikumiem.** Summas, starpības un reizinājuma atlikums ir
atkarīgs **tikai** no saskaitāmo (reizinātāju) atlikumiem. To ērti pierakstīt
tabulā. Pēdējais cipars ir atlikums, dalot ar $10$.

**Periodiskums.** Ja nākamais virknes loceklis (pēdējais cipars, atlikums)
ir atkarīgs tikai no iepriekšējā, tad, līdzko kāda vērtība atkārtojas,
atkārtojas arī viss turpinājums. Lai atrastu $N$-to locekli, atrod $N$
atlikumu, dalot ar perioda garumu.

*Kāpēc daļskaitļa decimāldaļa ir periodiska?* Dalot, piemēram, $1$ ar $7$
stabiņā, katrā solī pašreizējam atlikumam $r$ "pieraksta nulli" un dala
$10r$ ar $7$: iegūst nākamo ciparu un jaunu atlikumu. Tātad nākamais cipars un
nākamais atlikums ir atkarīgi **tikai no pašreizējā atlikuma**. Atlikumi var
būt tikai $1, 2, \ldots, 6$ (ja parādās $0$, dalīšana beidzas), tāpēc ne
vēlāk kā pēc $6$ soļiem kāds atlikums atkārtojas — un no tā brīža atkārtojas
arī cipari:

| atlikums | $1$ | $3$ | $2$ | $6$ | $4$ | $5$ | $1$ | $\ldots$ |
|---|---|---|---|---|---|---|---|---|
| cipars | | $1$ | $4$ | $2$ | $8$ | $5$ | $7$ | $\ldots$ |

Tātad $\frac{1}{7} = 0{,}(142857)$. Vispār, dalot ar $b$, periods nav garāks
par $b - 1$ cipariem.

**1.piemērs:** Māris saskaitīja visus naturālos skaitļus no $1$ līdz $n$.
Vai var gadīties, ka summas pēdējais cipars ir **(A)** $8$, **(B)** $9$?

* *Izpēte:* Izraksti summu $1, 3, 6, 10, 15, \ldots$ pēdējos ciparus: nākamo
  iegūst, iepriekšējam pieskaitot $n$ pēdējo ciparu.
* *Pārformulēšana:* Kāpēc pēc $20$ soļiem viss atkārtojas? (Ko var teikt par
  summu $(n+1) + (n+2) + \ldots + (n+20)$?)

<!--
LV.AMO.2022B.6.3 — (A) 1+...+7 = 28; (B) pēdējie cipari periodā ar garumu 20
ir tikai 0, 1, 3, 5, 6, 8, tātad 9 nevar.
-->

**2.piemērs:** Skaitli $\frac{1}{13}$ pārveidoja par bezgalīgu decimāldaļu
un tajā izsvītroja $2014.$ ciparu aiz komata. Kurš skaitlis lielāks —
sākotnējais vai iegūtais?

* *Izpēte:* Dali stabiņā un pieraksti arī atlikumus. Kad atlikums
  atkārtojas, atkārtojas arī cipari.
* *Atskats:* $2014 = 335 \cdot 6 + 4$. Kurš perioda cipars atbilst atlikumam
  $4$, un kurš — atlikumam $0$?

<!--
LV.AMO.2014.8.1 — 1/13 = 0,(076923); 2014. cipars ir 9, aiz tā seko 2;
iegūtais skaitlis ir mazāks.
-->

**3.piemērs:** Kādu lielāko daudzumu naturālo skaitļu no $1$ līdz $2004$
var izvēlēties tā, lai nekādu divu izvēlēto skaitļu summa nedalītos ar $3$?

* *Pārformulēšana:* Sadali skaitļus trīs klasēs pēc atlikuma, dalot ar $3$.
  Kuras divas klases nedrīkst "satikties"? Cik skaitļu drīkst ņemt no klases
  ar atlikumu $0$?

<!--
LV.SOL.2005.7.4 — atbilde 669: skaitlis 3 un visi 3k+1. Novērtējums: pāri
(3k+1; 3k+2) — no katra ne vairāk kā viens, un ne vairāk kā viens skaitlis,
kas dalās ar 3.
-->


---

## 1.uzdevums (LV.SOL.2015.6.1)

**a)** Vai var atrast tādu skaitli, kas, dalot ar $11$, dod atlikumu $5$,
bet, dalot ar $13$, dod atlikumu $9$?  
**b)** Vai var atrast tādu skaitli, kas, dalot ar $4$, dod atlikumu $1$,
bet, dalot ar $8$, dod atlikumu $2$?

<!--
a) Jā, piem., 126 = 11·11 + 5 = 13·9 + 9.
b) Nē: no pirmā nosacījuma skaitlis ir nepāra, no otrā — pāra.
-->


## 2.uzdevums (LV.AMO.2011.7.3)

Atrodi naturālu skaitli, kuru, dalot ar $2010$, atlikumā iegūst $13$, bet,
dalot ar $2011$, atlikumā iegūst $3$.

<!--
2010·10 + 13 = 2011·10 + 3 = 20113. Ideja: a = 2010q + 13 = 2011q + 3 ⇒ q = 10.
-->


## 3.uzdevums (LV.AMO.2006.7.1)

Vilcienā Rīga-Mehiko vietas numurētas ar naturāliem skaitļiem, sākot ar $1$
(numerācija ir vienota visam vilcienam, t.i., ir tikai viena vieta ar numuru
$1$, viena vieta ar numuru $2$ utt; numuri piešķirti virzienā no lokomotīves
uz vilciena "asti"). Visos vagonos ir vienāds vietu skaits. Vietas ar
numuriem $1996$ un $2015$ ir vienā vagonā, bet vietas ar numuriem $630$ un
$652$ - dažādos vagonos, kas pie tam nav blakus viens otram. Cik vietu ir
katrā vagonā?

<!--
Atbilde: 21. No 1996 līdz 2015 ir 20 vietas ⇒ k ≥ 20; starp 630 un 652 ir
tikai 21 vieta (631–651), kas aizpilda vismaz vienu veselu vagonu ⇒ k ≤ 21.
k = 20 neder: 2000 dalās ar 20, tātad 2000. vieta beidz vagonu un 1996, 2015
ir dažādos vagonos. k = 21: 1995 = 95·21, tātad 1996–2016 ir 96. vagons;
630 = 30·21 (30. vagons), 652 ir 32. vagonā.
Ideja: vagona numurs ir dalījums, dalot (vietas numurs − 1) ar k.
-->


## 4.uzdevums (LV.SOL.2006.7.3)

Andris uzrakstīja piecciparu skaitli, izsvītroja no tā vienu ciparu un iegūto
četrciparu skaitli saskaitīja ar sākotnējo. Rezultātā viņš ieguva summu
$38207$. Kādu skaitli Andris uzrakstīja sākumā?

<!--
Ja izsvītrots nav pēdējais cipars, abiem skaitļiem ir vienāds pēdējais cipars
un summa ir pāra — bet 38207 ir nepāra. Tātad izsvītrots pēdējais cipars e:
11·abcd + e = 38207, un e ir atlikums, dalot 38207 ar 11, t.i., e = 4,
abcd = 3473. Atbilde: 34734.
-->


## 5.uzdevums (LV.AMO.2016.9.4)

Naturālu skaitļu virknes $1; 2; 2; 4; 8; 32; 48; \ldots$ katrs loceklis,
sākot ar trešo, ir vienāds ar divu iepriekšējo locekļu nenulles ciparu
reizinājumu. Kāds ir šīs virknes $2016.$ loceklis?

<!--
Virkne: 1, 2, 2, 4, 8, 32, 48, 192, 576, 3780, 35280, 40320, 5760, 5040,
4200, 160, 48, 192, ... Katrs loceklis atkarīgs no DIVIEM iepriekšējiem, tāpēc
periods sākas, kad atkārtojas pāris (48; 192): no 7. locekļa periods ir 10.
2016 = 6 + 10·201 ⇒ a_2016 = a_16 = 160.
-->


## 6.uzdevums (LV.NOL.2023.9.1)

Dots, ka $x$ ir naturāls skaitlis. Kāds lielākais skaits skaitļu $x$;
$x+2$; $x+4$; $x+6$; $x+8$ vienlaicīgi var būt pirmskaitļi?

<!--
Atbilde: 4 (piem., x = 3: 3, 5, 7, 11; vai x = 5: 5, 7, 11, 13).
Novērtējums: x, x+2, x+4, x+6, x+8 dod visus piecus dažādos atlikumus, dalot
ar 5 (jo 0, 2, 4, 6, 8 dod atlikumus 0, 2, 4, 1, 3), tātad viens no tiem
dalās ar 5; ja tas nav pats 5, tas nav pirmskaitlis. Pāra x un mazie
gadījumi jāpārbauda atsevišķi. Kombinācija: atlikumu klases + pirmskaitļi.
-->


## 7.uzdevums (LV.VOL.2018.9.2)

Izvēlēti trīs dažādi naturāli skaitļi un aprēķināti to reizinājumi pa
pāriem, iegūstot trīs reizinājumus. Pierādīt, ka šos reizinājumus, dalot ar
$4$, vismaz divi dod vienādus atlikumus!

<!--
Gadījumi pēc atlikumiem, dalot ar 4:
1) kāds skaitlis dalās ar 4 ⇒ divi reizinājumi ar to dod atlikumu 0;
2) diviem skaitļiem vienāds atlikums q, trešajam p ⇒ abi reizinājumi ar trešo
   dod atlikumu qp;
3) atlikumi 1, 2, 3 ⇒ 1·2 ≡ 2 un 2·3 = 6 ≡ 2.
Kombinācija: atlikumu reizināšana + pilna gadījumu pārlase.
-->


## 8.uzdevums (LV.VOL.2004.9.3)

Jānītis grib uzrakstīt $n$ dažādus naturālus skaitļus tā, lai nekādu sešu
uzrakstīto skaitļu summa nedalītos ar $6$. Vai tas ir iespējams, ja
**(A)** $n=10$, **(B)** $n=11$?

<!--
(A) Jā: pieci skaitļi, kas dalās ar 6, un pieci, kas dod atlikumu 1 —
jebkuros sešos ir k skaitļu ar atlikumu 1, 1 ≤ k ≤ 5, summa dod atlikumu k.
(B) Nē. No 11 skaitļiem ar Dirihlē principu (paritāte) var izveidot 5 pārus
ar pāra summu. Starp šīm 5 pāru summām atlikumi, dalot ar 3: ja ir visi
trīs (0+1+2), vai kāds atkārtojas 3 reizes — trīs pāru (sešu skaitļu) summa
dalās ar 3 un ar 2, tātad ar 6. Kombinācija: atlikumi + Dirihlē princips.
-->
