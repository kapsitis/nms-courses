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

**1.piemērs:** Kāda lielākā ciparu summa var būt desmitciparu skaitlim, kas
dalās ar $18$?

* *Pārformulēšana:* $18 = 2 \cdot 9$. Kādām divām prasībām jāizpildās? Kāpēc
  ciparu summa $90$ neder?

<!--
LV.NOL.2024.7.2 — atbilde 81, piem., 9999999990. Summa 90 tikai skaitlim
9999999999 (nepāra); summas 82–89 nedalās ar 9.
-->

**2.piemērs:** Vai visi naturāli skaitļi, kuru ciparu summa dalās ar $27$,
arī paši dalās ar $27$?

* *Saprašana:* Lai apgāztu apgalvojumu "visi", pietiek ar **vienu**
  pretpiemēru — bet tas ir jāpārbauda.
* *Izpēte:* Kāpēc pazīme strādā ar $9$? Vai $9$, $99$, $999$ dalās ar $27$?

<!--
LV.NOL.2022.7.2 — nē; piem., 9981 (ciparu summa 27), 9981 = 27·369 + 18.
-->

**3.piemērs:** Vai naturāla skaitļa kvadrāta ciparu summa var būt
**(A)** $19$, **(B)** $2019$?

* *Pārformulēšana:* Kvadrāta ciparu summa un pats kvadrāts dod vienādus
  atlikumus, dalot ar $9$. Kādus atlikumus var dot kvadrāts? Kādu atlikumu
  dod $2019$?

<!--
LV.VOL.2019.9.3 — (A) var: 17^2 = 289. (B) nevar: 2019 dalās ar 3 ⇒ n^2
dalās ar 3 ⇒ n dalās ar 3 ⇒ n^2 dalās ar 9, bet 2019 ar 9 nedalās.
-->


---

## 1.uzdevums (LV.VOL.2026.6.4)

Kāds ir lielākais septiņciparu palindroms, kas dalās ar $18$?

*Piezīme.* Palindroms ir naturāls skaitlis, kuru, lasot no otra gala (no
labās puses uz kreiso), iegūst to pašu skaitli. Piemēram, palindromi ir
$77, 151, 8338$ u.c.

<!--
Atbilde: 8992998. Pēdējais (= pirmais) cipars pāra, lielākais 8; tad
899d998, ciparu summa 52 + d dalās ar 9 ⇒ d = 2.
-->


## 2.uzdevums (LV.AMO.2016.7.2)

Karlsons sev pusdienām nopirka $8$ pīrādziņus un $15$ magoņmaizītes, bet
Brālītis -- vienu pīrādziņu un vienu magoņmaizīti. Karlsons par savām
pusdienām samaksāja tieši divus eiro (katra maizīte un pīrādziņš maksā veselu
skaitu centu). Cik samaksāja Brālītis?

<!--
8p + 15m = 200 ⇒ 15m = 200 − 8p dalās ar 8; LKD(15, 8) = 1 ⇒ m dalās ar 8.
15m < 200 ⇒ m = 8, p = 10. Brālītis samaksāja 18 centus.
-->


## 3.uzdevums (LV.AMO.2022B.8.1)

Uz tāfeles bija uzrakstīts šāds teksts: $N597M$. Katrs no burtiem $N$ un $M$
jāaizstāj ar vienu ciparu (tie var būt arī vienādi) tā, lai iegūtais
piecciparu skaitlis dalītos ar $12$. Cik dažādos veidos to var izdarīt?

<!--
12 = 4·3. Dalāmība ar 4: 7M dalās ar 4 ⇒ M = 2 vai 6. Ciparu summa
N + 21 + M dalās ar 3: M = 2 ⇒ N ∈ {1, 4, 7}; M = 6 ⇒ N ∈ {3, 6, 9}.
Atbilde: 6 veidos.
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
