---
layout: default
title: "9.3. Dalāmība, atlikumi un kongruences: Uzdevumi"
permalink: /matf910/26_27/910_congruences/problems/

docx_header: "9.3. Dalāmība, atlikumi un kongruences: Uzdevumi"
docx_footer: "ĀVĢ 9.-10.klašu matemātikas fakultatīvs"
docx_font: "Calibri"
docx_fontsize: 10
docx_heading_font: "Calibri Light"
docx_heading_color: "2F5496"
docx_heading1_size: 14
geometry: "a4paper, top=2.54cm, bottom=2.54cm, left=2.54cm, right=2.54cm"
---
# 9.3. Dalāmība, atlikumi un kongruences: Skaitļi pa atlikumu klasēm


## 1.daļa. Kongruenču aritmētika: periodi un dalāmība visiem n

## LV.SOL.2007.10.2

Vienu un to pašu naturālo skaitli dalīja ar atlikumu ar $3$, ar $24$ un ar
$50$ (varbūt kāds atlikums bija $0$). Iegūto triju atlikumu summa bija $17$.
Pierādīt, ka, dalot ar $3$, ieguva atlikumu $1$.

* *Izpēte*: Skaitlis $N = 24q_1 + r_1 = 50q_2 + r_2$. Ko var teikt par
  atlikumu $r_1$ un $r_2$ paritāti? Kāda tad ir $r_1 + r_2$ paritāte?


## LV.AMO.2025.9.4

Bezgalīgā veselu skaitļu virknē $1, 2, 3, 6, 1, \ldots$ katrs loceklis,
sākot ar ceturto, ir iepriekšējo $3$ locekļu summas kvadrāta pēdējais
cipars. Aprēķiniet šīs virknes $2025.$ locekli.

* *Atskats*: Nākamais loceklis ir atkarīgs no **trim** iepriekšējiem —
  periods sākas tad, kad atkārtojas viss trijnieks, un tas var nebūt pašā
  sākumā ("priekšperiods"). No kura locekļa sāc skaitīt, dalot ar perioda
  garumu?


## LV.AMO.2018.10.4

Pierādīt, ja $x$ - naturāls skaitlis, tad $x^{8}-x^{2}$ dalās ar $252$.

* *Pārformulēšana*: $252 = 4 \cdot 7 \cdot 9$ — savstarpēji pirmi
  reizinātāji. Sadali $x^8 - x^2 = x^2(x^3 - 1)(x^3 + 1)$ un katram modulim
  pārlasi atlikumus. Pēc $\bmod 7$ un $\bmod 9$ palīdz kubu tabula: $x^3$ dod
  tikai $0$ vai $\pm 1$.


## LV.NOL.2020.11.1

Pierādīt, ka visām naturālām $n$ vērtībām $6^{2n}+19^{n}-2^{n+1}$ dalās ar
$17$.

* *Pārformulēšana*: $6^{2n} = 36^n$. Ar ko kongruenti $36$ un $19$ pēc
  moduļa $17$? Pēc aizstāšanas indukcija vairs nav vajadzīga.


## LV.VOL.2021.10.1

Naturāls skaitlis $S$ ir izsakāms formā $S=9n^{2}+42n$, kur $n$ ir kāds
naturāls skaitlis. Pierādīt, ka, ja $S$ pēdējais cipars ir $6$, tad tā
priekšpēdējais cipars ir $7$.

* *Pārformulēšana*: Papildini līdz pilnam kvadrātam: $S + 49 = (3n + 7)^2$.
  Ar kādu ciparu beidzas $S + 49$? Ko zini par kvadrātiem, kas beidzas ar
  $5$ (pēc moduļa $100$)?


## LV.NOL.2008.11.4

Apzīmējam $f(n)=1^{n}+2^{n}+3^{n}+4^{n},\ n=1; 2; 3; \ldots$. Ar kādu
lielāko daudzumu nuļļu var beigties skaitlis $f(n)$?

* *Izpēte*: Aprēķini $f(1), f(2), f(3)$. Lai pierādītu, ka vairāk nuļļu
  nevar būt, pietiek parādīt, ka $f(n)$ nedalās ar $8$ (vai ar $125$). Kurš
  no moduļiem ir ērtāks — un kādi ir $3^n$ atlikumi pēc $\bmod 8$?


## LV.AMO.2010.11.1

Dotas trīs aritmētiskas progresijas:

(1) $8,\ 19,\ 30,\ 41,\ 52,\ \ldots$  
(2) $8,\ 21,\ 34,\ 47,\ 60,\ \ldots$  
(3) $4,\ 21,\ 38,\ 55,\ 72,\ \ldots$

**(A)** Atrodi mazāko skaitli, kas pieder visām trim dotajām virknēm!  
**(B)** Pierādi, ka ir bezgalīgi daudz tādu skaitļu, kas pieder visām trim
dotajām virknēm!

* *Pārformulēšana*: Pieraksti katru virkni kā kongruenci:
  $x \equiv 8 \pmod{11}$, $x \equiv 8 \pmod{13}$, $x \equiv 4 \pmod{17}$.
  Pirmās divas kopā nozīmē $x \equiv 8 \pmod{143}$ (kāpēc?). Tad pārlasi
  $8, 151, 294, \ldots$ pēc moduļa $17$.


## LV.VOL.2025.9.3

Bezgalīgā naturālu skaitļu virknē katru nākamo skaitli, sākot no otrā, var
iegūt iepriekšējam pieskaitot vai nu $54$, vai $77$. Pierādīt, ka šajā virknē
ir skaitlis, kuram divi pēdējie cipari ir vienādi!

* *Pārformulēšana*: Divi pēdējie cipari ir atlikums pēc $\bmod 100$, un
  $2 \cdot 77 = 154 \equiv 54$. Tātad solis "$+54$" ir tas pats, kas divi soļi
  "$+77$". Virkne lēkā pa virkni $a_1 + 77i$ ar soli $1$ vai $2$.
* *Izpēte*: Vai skaitļi $a_1 + 77i$, $i = 0, 1, \ldots, 99$, dod visus $100$
  dažādos atlikumus pēc $\bmod 100$? Kāpēc lēcieni ar soli $1$ vai $2$ nevar
  "pārlēkt" visus atlikumus ar vienādiem cipariem $00, 11, \ldots, 99$?


# 2.daļa. Neiespējamība pēc moduļa

## LV.AMO.2022B.11.1

Vai skaitli $2022$ var izteikt kā divu veselu skaitļu kubu summu?

* *Izpēte*: Kubi pēc $\bmod 9$ dod tikai $0, \pm 1$. Kādus atlikumus var dot
  divu kubu summa? Un $2022$? (Pārbaudi arī, kāpēc $\bmod 7$ šeit neder.)


## LV.VOL.2025.10.1

Vai eksistē tādi veseli skaitļi $a, b, c, d$, ka
$|a-b|+|b-c|+|c-d|+|d-a|=2025$?

* *Pārformulēšana*: Moduļa zīme traucē — bet pēc $\bmod 2$ tā "pazūd":
  $|x - y| \equiv x - y \equiv x + y \pmod 2$. Kāda ir kreisās puses
  paritāte?


## LV.NOL.2021.10.4

Pierādīt, ka nevienai naturālai $n$ vērtībai izteiksmes $n^{2}-n+36$
vērtība nedalās ar **(A)** $165$; **(B)** $169$.

* *Izpēte*: (A) $165 = 3 \cdot 5 \cdot 11$ — pietiek atrast **vienu**
  reizinātāju, ar kuru izteiksme nekad nedalās. Aizpildi tabulu pēc
  $\bmod 5$.
* *Pārformulēšana*: (B) $4(n^2 - n + 36) = (2n - 1)^2 + 143$ un
  $143 = 11 \cdot 13$. Ja izteiksme dalās ar $13^2$, tad ar $13$ dalās
  $(2n-1)^2$, tātad arī $2n - 1$ — ko tas nozīmē $(2n-1)^2$ un $143$?


## LV.NOL.2023.11.4

Pierādīt, ka nekādu divu secīgu naturālu skaitļu reizinājums nav izsakāms
formā $36n+8$, kur $n$ ir naturāls skaitlis!

* *Izpēte*: Pēc kura moduļa salīdzināt? $36n + 8 \equiv 8 \pmod 9$.
  Aizpildi tabulu $x \mapsto x(x+1) \bmod 9$. (Vai: $4x(x+1) + 1 =
  (2x+1)^2$ — kvadrāts, kas dalās ar $3$, bet ne ar $9$?)


## LV.AMO.2016.11.2

Vai var atrast tādus naturālus skaitļus $x, y$ un $z$, ka
$x^{2}+y^{2}+z^{2}=\underbrace{1111 \ldots 1}_{2016}$?

* *Izpēte*: Kvadrāti pēc $\bmod 8$ dod tikai $0, 1, 4$. Kāds ir labās puses
  atlikums pēc $\bmod 8$? (Pietiek ar pēdējiem trim cipariem — kāpēc?)


## LV.VOL.2019.11.3

Pierādīt, ka nevienai naturālai $n$ vērtībai izteiksmes
$13^{n}+10^{n}+7^{n}+3^{n}$ vērtība nav naturāla skaitļa kvadrāts!

* *Izpēte*: Pēc $\bmod 4$: $13 \equiv 1$, $10 \equiv 2$, $7 \equiv 3 \equiv
  -1$. Kas notiek ar $2^n$, ja $n \ge 2$? Gadījumu $n = 1$ pārbaudi
  atsevišķi.


## LV.SOL.2013.10.3

Pierādīt, ka izteiksmes $19\cdot 8^n+17$ vērtība nav pirmskaitlis nevienai
veselai nenegatīvai $n$ vērtībai!

* *Izpēte*: Aprēķini dažas vērtības un sadali tās reizinātājos: $n = 0, 1,
  2, 3$. Pamani, ka dalītājs mainās atkarībā no $n$ atlikuma pēc $\bmod 4$.
* *Risināšana*: Pāra $n$: pēc $\bmod 9$ ir $8 \equiv -1$. Nepāra $n$
  sadali vēlreiz pēc paritātes un izmanto $64 \equiv -1 \pmod{13}$ un
  $64 \equiv -1 \pmod 5$.


## LV.NOL.2026.9.4

Atrast visus tādus naturālos skaitļus $n$, ka **(A)** $n! - 8$;
**(B)** $n! - 1$ ir naturāla skaitļa kvadrāts!

*Piezīme:* Ar $n!$ apzīmē visu to naturālo skaitļu reizinājumu, kuri
nepārsniedz $n$. Piemēram, $5! = 1 \cdot 2 \cdot 3 \cdot 4 \cdot 5 = 120$.

* *Pārformulēšana*: Lieliem $n$ skaitlis $n!$ dalās ar jebkuru mazu moduli.
  (B) Pēc $\bmod 4$: $n! - 1 \equiv -1$, ja $n \ge 4$. (A) Pēc $\bmod 16$:
  $n! - 8 \equiv 8$, ja $n \ge 6$ — vai kvadrāts var dalīties ar $8$, bet ne ar
  $16$? Mazos $n$ pārbaudi ar roku.
