---
layout: default
title: "7.4.B. Dalāmība un atlikumi: Dalāmības pazīmes un neiespējamība"
permalink: /matf78/26_27/78_remainders/class2/

docx_header: "7.4.B. Dalāmība un atlikumi: Dalāmības pazīmes un neiespējamība"
docx_footer: "ĀVĢ 7.-8.klašu matemātikas fakultatīvs"
docx_font: "Calibri"
docx_fontsize: 10
docx_heading_font: "Calibri Light"
docx_heading_color: "2F5496"
docx_heading1_size: 14
geometry: "a4paper, top=2.54cm, bottom=2.54cm, left=2.54cm, right=2.54cm"
---
# 7.4.B. Dalāmība un atlikumi: Dalāmības pazīmes un neiespējamība

> **Šodienas metodes karte.**
> ① Skaitlis un tā ciparu summa dod vienādus atlikumus, dalot ar $9$ un ar $3$.
> ② Dalāmību ar saliktu skaitli pārbauda pa savstarpēji pirmiem reizinātājiem
> ($18 = 2 \cdot 9$).
> ③ "Nevar" pierāda, pārlasot **visas** atlikumu klases pēc piemērota moduļa.

## Starta jautājumi (0.–5. minūte — raksta visi)

Atbildi rakstiski savā lapiņā; pēc 3 minūtēm dažas atbildes nolasīsim.

**S1.** Kādus atlikumus, dalot ar $3$, dod skaitļi $17$ un $45$? Kādu
atlikumu dod to summa $62$ — *nedalot* $62$ stabiņā?

**S2.** Nerēķinot stabiņā: vai $111\,111$ dalās ar $3$? Un ar $9$?

**S3.** Uzraksti kādu skaitli, kas dalās gan ar $2$, gan ar $9$. Vai tavs
skaitlis dalās arī ar $18$? Vai tā būs vienmēr?

<!--
S1: 17 ≡ 2, 45 ≡ 0 (mod 3); summa ≡ 2 + 0 = 2 — darbības ar atlikumiem no
A nodarbības. S2: ciparu summa 6 ⇒ dalās ar 3, nedalās ar 9 (pazīmi lielākā
daļa zina no skolas — šodien to pamatosim). S3: jā un vienmēr, jo 2 un 9 ir
savstarpēji pirmskaitļi — tilts uz teorijas kodolu. Ja A nodarbības izejas
biļetēs parādījās cita tipiska kļūda, aizstāj S1 ar "atrodi kļūdu" jautājumu
par to (sk. instructor_guide.md, 5. sadaļu).
-->

## Teorijas kodols

**Ciparu summa.** Tā kā $10, 100, 1000, \ldots$ dod atlikumu $1$, dalot ar
$9$ (un ar $3$), tad

> skaitlis un tā ciparu summa dod vienādus atlikumus, dalot ar $9$ (un ar $3$).

Piemēram, $\overline{abcd} = 999a + 99b + 9c + (a+b+c+d)$. Ar citiem
dalītājiem ($27$, $7$, $11$, ...) šī pazīme **nedarbojas**.

**Savstarpēji pirmi reizinātāji.** Ja skaitlis dalās ar $m$ un ar $n$, un
$m$, $n$ ir savstarpēji pirmskaitļi, tad tas dalās ar $mn$. Tāpēc dalāmību
ar $12 = 4 \cdot 3$, $18 = 2 \cdot 9$, $72 = 8 \cdot 9$ pārbauda pa
reizinātājiem. **Uzmanību:** $12$ dalās ar $4$ un ar $6$, bet ne ar $24$.

**Neiespējamība.** Lai pierādītu, ka kaut kas **nav** iespējams, izvēlas
piemērotu moduli un pārlasa **visas** atlikumu klases. Piemēram, kvadrāti
dod tikai atlikumus

* $0$ vai $1$, dalot ar $3$ un ar $4$;
* $0, 1, 4, 7$, dalot ar $9$.

## Piemēri (pie tāfeles)

**1.piemērs *(pasniedzējs rāda; pauzēs raksta visi)*:** Kāda lielākā ciparu
summa var būt desmitciparu skaitlim, kas dalās ar $18$?

* **1. pauze (visi raksta):** $18 = 2 \cdot 9$. Uzraksti **divas** prasības,
  kurām skaitlim jāatbilst.
* **2. pauze (visi raksta):** Lielākā iespējamā ciparu summa desmitciparu
  skaitlim vispār ir $90$. Pieraksti *vienīgo* desmitciparu skaitli, kuram
  tā ir. Vai tas der?

<!--
LV.NOL.2024.7.2 — atbilde 81, piem., 9999999990.
Demonstrācijas gaita: Saprašana (ko nozīmē "lielākā" — vajadzēs piemēru UN
novērtējumu); 1. pauze → pēdējais cipars pāra + ciparu summa dalās ar 9;
2. pauze → 9999999999 ir nepāra, neder; summas 82–89 nedalās ar 9, tātad
nākamā kandidāte ir 81; Atskats — atbildes struktūra "piemērs + kāpēc vairāk
nevar" (sal. 1. tematu). Pie tāfeles pierakstīt pilnu pamatojumu kā paraugu.
-->

**2.piemērs *(sāk pasniedzējs, pabeidz pāros)*:** Vai visi naturāli
skaitļi, kuru ciparu summa dalās ar $27$, arī paši dalās ar $27$?

* *Pasniedzējs iesāk:* lai apgāztu apgalvojumu "visi", pietiek ar **vienu**
  pretpiemēru — bet tas ir jāatrod un jāpārbauda. Kāpēc pazīme strādā ar
  $9$? Vai $99$ dalās ar $27$?
* **Pāru darbs (5 min):** atrodiet pretpiemēru — skaitli, kura ciparu summa
  ir $27$, bet kurš pats nedalās ar $27$. *Ieteikums:* izmēģiniet
  četrciparu skaitļus ar cipariem $9, 9, 8, 1$ dažādās secībās.

<!--
LV.NOL.2022.7.2 — nē; piem., 9981 (ciparu summa 27), 9981 = 27·369 + 18.
Pāru fāzē pasniedzējs klusē un staigā; viens pāris nolasa atrasto skaitli un
dalīšanas pārbaudi. Noslēgumā uzsvērt: pretpiemērs bez pārbaudes nav
pamatojums.
-->

**3.piemērs *(ātrākajiem vai kopā, ja atliek laiks)*:** Vai naturāla
skaitļa kvadrāta ciparu summa var būt **(A)** $19$, **(B)** $2019$?

* *Pārformulēšana:* Kvadrāta ciparu summa un pats kvadrāts dod vienādus
  atlikumus, dalot ar $9$. Kādus atlikumus var dot kvadrāts? Kādu atlikumu
  dod $2019$?

<!--
LV.VOL.2019.9.3 — (A) var: 17^2 = 289. (B) nevar: 2019 dalās ar 3 ⇒ n^2
dalās ar 3 ⇒ n dalās ar 3 ⇒ n^2 dalās ar 9, bet 2019 ar 9 nedalās.
Ja 1. piemērs ievilkās, šo izlaiž un atgriežas pie tā uzvedņu sarunās.
-->

---

## Otrās sesijas starts (ap 45. minūti)

> **Ja tikko pienāci:** šodien strādājam ar dalāmības pazīmēm. Izlasi
> metodes karti lapas sākumā un teorijas kodolu, paņem pie pasniedzēja
> temata atgādni un sāc ar 1.–2. uzdevumu. Jautā pasniedzējam pusbalsī —
> pārējie strādā klusumā.

Pirmās ~10 minūtes katrs risina **viens pats** savā kladē; pēc tam drīkst
apspriesties pāros. Ja pie kāda uzdevuma esi iestrēdzis ilgāk par
~5 minūtēm, paņem pie pasniedzēja uzvedni (U1–U8).

## Uzdevumu kāpnes

### Iesilde

## 1.uzdevums (LV.VOL.2026.6.4)

Kāds ir lielākais septiņciparu palindroms, kas dalās ar $18$?

*Piezīme.* Palindroms ir naturāls skaitlis, kuru, lasot no otra gala (no
labās puses uz kreiso), iegūst to pašu skaitli. Piemēram, palindromi ir
$77, 151, 8338$ u.c.

<!--
Atbilde: 8992998. Pēdējais (= pirmais) cipars pāra, lielākais 8; tad
899d998, ciparu summa 52 + d dalās ar 9 ⇒ d = 2.
-->

## 2.uzdevums (LV.AMO.2022B.8.1)

Uz tāfeles bija uzrakstīts šāds teksts: $N597M$. Katrs no burtiem $N$ un $M$
jāaizstāj ar vienu ciparu (tie var būt arī vienādi) tā, lai iegūtais
piecciparu skaitlis dalītos ar $12$. Cik dažādos veidos to var izdarīt?

<!--
12 = 4·3. Dalāmība ar 4: 7M dalās ar 4 ⇒ M = 2 vai 6. Ciparu summa
N + 21 + M dalās ar 3: M = 2 ⇒ N ∈ {1, 4, 7}; M = 6 ⇒ N ∈ {3, 6, 9}.
Atbilde: 6 veidos.
-->

### Tiešais lietojums

## 3.uzdevums (LV.AMO.2016.7.2)

Karlsons sev pusdienām nopirka $8$ pīrādziņus un $15$ magoņmaizītes, bet
Brālītis -- vienu pīrādziņu un vienu magoņmaizīti. Karlsons par savām
pusdienām samaksāja tieši divus eiro (katra maizīte un pīrādziņš maksā veselu
skaitu centu). Cik samaksāja Brālītis?

<!--
8p + 15m = 200 ⇒ 15m = 200 − 8p dalās ar 8; LKD(15, 8) = 1 ⇒ m dalās ar 8.
15m < 200 ⇒ m = 8, p = 10. Brālītis samaksāja 18 centus.
-->

## 4.uzdevums (LV.NOL.2019.8.5)

Izmantojot divus atšķirīgus nenulles ciparus $x$ un $y$, ir izveidoti divi
trīsciparu skaitļi $\overline{xyx}$ un $\overline{yxy}$. Zināms, ka
$\overline{xyx}$ dalās ar $3$, bet $\overline{yxy}$ dalās ar $4$. Kāds var
būt izveidotais trīsciparu skaitlis $\overline{yxy}$?

<!--
2x + y dalās ar 3; 10x + y = 8x + (2x + y) dalās ar 4 ⇒ 2x + y dalās ar 4.
Tātad 2x + y dalās ar 12: 2x + y = 12 vai 24. Pārlase dod
yxy ∈ {828, 636, 252, 696}.
-->

## 5.uzdevums (LV.AMO.2016.8.2)

Vai var atrast tādus veselus skaitļus $a$ un $b$, ka $ab(a+43b)=434343$?

<!--
Nē. Labā puse ir nepāra ⇒ a un b abi nepāra (citādi ab pāra). Bet tad
a + 43b ir divu nepāra skaitļu summa — pāra ⇒ kreisā puse pāra. Pretruna.
Atlikumu pārlase pēc moduļa 2 (visi četri gadījumi).
-->

### Kombinācijas

## 6.uzdevums (LV.AMO.2005.9.1)

Atrast mazāko naturālo skaitli, kas dalās ar $225$ un kura decimālajā
pierakstā neizmanto nevienu no cipariem $3;\ 4;\ 5;\ 6;\ 7;\ 8;\ 9$.

<!--
225 = 9·25. Dalāmība ar 25 ⇒ beidzas ar 00 (25, 50, 75 satur aizliegtus
ciparus). Pārējo ciparu (tikai 0, 1, 2) summai jādalās ar 9 — vismazāk
ciparu: 1 + 2 + 2 + 2 + 2. Atbilde: 1222200.
-->

## 7.uzdevums (LV.AMO.2011.8.4)

Leonards izvēlējās patvaļīgu trīsciparu skaitli, pareizināja to ar $2$ un
tam galā pierakstīja sākotnējo skaitli. Vai viņa jauniegūtais skaitlis
noteikti dalās ar **(A)** $17$; **(B)** $23$?

<!--
Jaunais skaitlis ir 2x·1000 + x = 2001x = 3·23·29·x.
(A) Nē, pretpiemērs x = 444: 888444 = 17·52261 + 7.
(B) Jā, jo 2001 = 23·87. Kombinācija: decimālpieraksts + sadalīšana
pirmreizinātājos + pretpiemērs.
-->

## 8.uzdevums (LV.NOL.2018.8.4)

No cipariem $1,\ 2,\ 3,\ 4,\ 5,\ 6,\ 7,\ 8,\ 9$, katru izmantojot vienu
reizi, izveidoti trīs trīsciparu skaitļi. Ar kādu lielāko nuļļu skaitu var
beigties šo trīs skaitļu summa?

<!--
Atbilde: 2, piem., 195 + 762 + 843 = 1800.
Novērtējums: summa = 99(a+d+g) + 9(b+e+h) + 45 dalās ar 9 un ir mazāka par
3000; ar trim nullēm beidzas tikai 1000 un 2000, kas nedalās ar 9.
Kombinācija: ciparu summas atlikums + novērtējums + piemērs.
-->

---

## Izejas biļete (pēdējās 5 minūtes — raksta visi)

**I1.** Dots četrciparu skaitlis $4\square 32$ (kvadrātiņa vietā ir viens
cipars). Atrodi **visus** ciparus, ar kuriem iegūtais skaitlis dalās ar
$18$, un vienā teikumā pamato, kāpēc citu nav.

**I2.** Novērtē sevi: 🟢 metodi sapratu / 🟡 daļēji / 🔴 vajag vēlreiz —
un uzraksti vienu jautājumu vai vietu, kur iestrēgi.

<!--
I1: ciparu summa 9 + d dalās ar 9 ⇒ d = 0 vai 9; pēdējais cipars 2 ir pāra
abos gadījumos. Atbilde: 0 un 9 (4032 = 18·224, 4932 = 18·274). Pārbauda gan
pazīmju lietojumu, gan "atrast visus" atbildes struktūru. Lapiņas savāc un
izmanto nākamā temata starta jautājumu izvēlei (sk. instructor_guide.md).
-->

---

## Uzvednes U1–U8

*Drukājot nodarbībai, šo daļu atgriež vai noloka: uzvedni izsniedz
pasniedzējs. Mājaslapā uzvednes atveras pa vienai.*

* **U1.** Palindroma pēdējais cipars sakrīt ar pirmo. Kādam jābūt pēdējam
  ciparam, lai skaitlis dalītos ar $2$, un kādu lielāko ciparu tad var
  likt sākumā?
* **U2.** $12 = 4 \cdot 3$. Dalāmību ar $4$ nosaka pēdējie divi cipari
  $\overline{7M}$ — kuras $M$ vērtības der? Tikai tad skaties ciparu summu.
* **U3.** Pieraksti pirkumu kā vienādojumu centos: $8p + 15m = 200$. Ar ko
  noteikti dalās $200 - 8p$? Ievēro, ka $8$ un $15$ ir savstarpēji
  pirmskaitļi.
* **U4.** Izsaki abus nosacījumus ar vienu un to pašu izteiksmi $2x + y$:
  ciparu summas un $10x + y = 8x + (2x + y)$.
* **U5.** Paskaties uz paritāti (moduli $2$): kādas paritātes var būt $a$
  un $b$, ja reizinājums ir nepāra? Kas tad notiek ar $a + 43b$?
* **U6.** $225 = 9 \cdot 25$. Ar kādiem diviem cipariem beidzas skaitļi,
  kas dalās ar $25$, un kuras no šīm beigām izmanto tikai atļautos ciparus?
* **U7.** Pieraksti jauniegūto skaitli ar izteiksmi: $1000 \cdot 2x + x$.
  Sadali koeficientu pirmreizinātājos. "Noteikti" prasa pamatojumu visiem
  $x$, bet "nē" — vienu pretpiemēru ar pārbaudi.
* **U8.** Visu deviņu ciparu summa ir $45$. Kādu atlikumu, dalot ar $9$,
  tāpēc dod trīs skaitļu summa? Ar cik nullēm var beigties skaitlis, kas
  dalās ar $9$ un ir mazāks par $3000$?
