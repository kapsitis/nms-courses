---
layout: default
title: "9.3.A. Kongruences: Periodi un dalāmība visiem n"
permalink: /matf910/26_27/910_congruences/class1/

docx_header: "9.3.A. Kongruences: Periodi un dalāmība visiem n"
docx_footer: "ĀVĢ 9.-10.klašu matemātikas fakultatīvs"
docx_font: "Calibri"
docx_fontsize: 10
docx_heading_font: "Calibri Light"
docx_heading_color: "2F5496"
docx_heading1_size: 14
geometry: "a4paper, top=2.54cm, bottom=2.54cm, left=2.54cm, right=2.54cm"
---

# 9.3.A. Kongruences: Periodi un dalāmība visiem n

> $a \equiv b \pmod m$ nozīmē: $a - b$ dalās ar $m$ (jeb $a$ un $b$ dod
> vienādus atlikumus, dalot ar $m$).

**Ko drīkst darīt.** Ja $a \equiv b$ un $c \equiv d \pmod m$, tad
$a \pm c \equiv b \pm d$, $\;ac \equiv bd$, $\;a^k \equiv b^k \pmod m$.
Tāpēc garā izteiksmē katru skaitli drīkst aizstāt ar ērtāku atlikumu — arī
negatīvu: $19 \equiv 2 \pmod{17}$, $8 \equiv -1 \pmod 9$.

**Ko nedrīkst.** Dalīt: $2 \cdot 3 \equiv 2 \cdot 8 \pmod{10}$, bet
$3 \not\equiv 8$. Samazināt kāpinātāju pēc tā paša moduļa:
$2^{12} \not\equiv 2^{2} \pmod{10}$.

**Kāpinātāju samazina pēc *cita* moduļa — pēc perioda garuma.** Pēc
moduļa $7$, piemēram, $3^1, 3^2, \ldots, 3^6 \equiv 3, 2, 6, 4, 5, 1$. Tā kā
$3^6 \equiv 1 \pmod 7$, tad $3^{n+6} = 3^n \cdot 3^6 \equiv 3^n$ — pakāpes
atkārtojas ik pēc $6$. Tātad pēc moduļa $7$ kāpinātāju drīkst samazināt
pēc moduļa $6$:
$3^{100} \equiv 3^{4} = 81 \equiv 4 \pmod 7$, jo $100 = 6 \cdot 16 + 4$.
Tas pats notiek ar jebkuru $a$, kas nedalās ar $7$, jo vienmēr
$a^6 \equiv 1 \pmod 7$. Vispārīgi:

> **Mazā Fermā teorēma.** Ja $p$ ir pirmskaitlis un $a$ nedalās ar $p$, tad
> $a^{p-1} \equiv 1 \pmod p$.

Tāpēc pēc pirmskaitļa moduļa $p$ kāpinātāju drīkst samazināt pēc moduļa
$p - 1$. (Dažreiz periods ir vēl īsāks: $2^3 \equiv 1 \pmod 7$.)

**Periodi.** Ja nākamais loceklis (pakāpe, virknes loceklis) ir atkarīgs
tikai no iepriekšējā atlikuma, tad, līdzko atlikums atkārtojas, atkārtojas
viss turpinājums. $N$-tajam loceklim izmanto $N$ atlikumu pēc perioda
garuma.

**Dalāmība visiem $n$.** Moduli sadala savstarpēji pirmos reizinātājos
($10 = 2 \cdot 5$, $252 = 4 \cdot 7 \cdot 9$) un katram pārlasa visas
atlikumu klases. **Uzmanību:** $12 \mid 36$ un $18 \mid 36$, bet
$216 \nmid 36$.

**1.piemērs:** Kāds ir skaitļa $2022^{2022}$ pēdējais cipars?

* *Pārformulēšana:* $2022^{2022} \equiv 2^{2022} \pmod{10}$. Atrodi $2^n$
  pēdējo ciparu periodu un $2022$ atlikumu pēc perioda garuma.

<!--
LV.AMO.2022B.10.1 — 2, 4, 8, 6, periods 4; 2022 = 4·505 + 2 ⇒ pēdējais cipars 4.
-->

**2.piemērs:** Pierādīt, ka katram naturālam $n$ izteiksme
$3n^5 + 5n^4 - 8n$ dalās ar $10$.

* *Pārformulēšana:* $10 = 2 \cdot 5$. Pēc $\bmod 2$ izteiksme ir
  $\equiv n^4(n+1)$; pēc $\bmod 5$ — aizpildi tabulu $n \equiv 0, 1, 2, 3, 4$.
* *Atskats:* Salīdzini ar indukcijas pierādījumu — kurš ir īsāks?

<!--
LV.VOL.2015.10.2 — mod 5: 5n^4 ≡ 0, −8n ≡ 2n, 3n^5 ≡ 0, 3, 1, 4, 2;
3n^5 + 2n ≡ 0 visām klasēm.
-->

**3.piemērs:** Aplūkojam skaitļu virkni $7; 737; 73737; 7373737; \ldots$,
kuras pirmais loceklis ir $7$ un katru nākamo iegūst, iepriekšējam
pierakstot galā $37$. Pierādīt, ka neviens šīs virknes loceklis nedalās ar
$17$.

* *Pārformulēšana:* $s_{k+1} = 100 s_k + 37$, un pēc $\bmod 17$:
  $a_{k+1} \equiv -2a_k + 3$.
* *Atskats:* Kāds teikums pamato, ka atrastais periods tiešām atkārtojas
  bezgalīgi?

<!--
LV.VOL.2020.10.4 — atlikumi 7, 6, 8, 4, 12, 13, 11, 15, 7, ... (periods 8),
neviens nav 0.
-->


---

## 1.uzdevums (LV.AMO.2015.9.3)

Pierādi, ka $x^{5}-5x^{3}+4x$ dalās ar $120$, ja $x$ ir vesels skaitlis!

<!--
x^5 − 5x^3 + 4x = (x−2)(x−1)x(x+1)(x+2) — piecu secīgu skaitļu reizinājums;
dalās ar 8 (divi pāra, viens no tiem dalās ar 4), ar 3 un ar 5;
120 = 8·3·5, savstarpēji pirmi.
-->


## 2.uzdevums (LV.NOL.2009.9.2)

Kuri četrciparu naturāli skaitļi vienādi ar savu divu pēdējo ciparu veidotā
naturālā skaitļa kvadrātu?

<!--
100a + b = b^2 ⇒ 100a = b(b−1). LKD(b, b−1) = 1, tātad 25 dala b vai b−1, un
4 dala b vai b−1 ⇒ b ∈ {00, 01, 25, 76} (pēc mod 100). Divciparu a iznāk tikai
b = 76: a = 57. Atbilde: 5776.
-->


## 3.uzdevums (LV.NOL.2006.9.4)

Kuri naturālie skaitļi $x$ apmierina vienlaicīgi visas sekojošās prasības:

* $x \leq 2006$,
* $x$ dalās ar $5$,
* $x+1$ dalās ar $7$,
* $x+2$ dalās ar $9$,
* $x+3$ dalās ar $11$?

<!--
Visas četras prasības pārraksta vienādi: 2x − 5 ≡ 0 (mod 5),
2(x+1) − 7 ≡ 0 (mod 7), 2(x+2) − 9 ≡ 0 (mod 9), 2(x+3) − 11 ≡ 0 (mod 11).
5, 7, 9, 11 pa pāriem savstarpēji pirmi ⇒ 2x − 5 dalās ar 3465.
3 ≤ 2x − 5 ≤ 4007 ⇒ 2x − 5 = 3465 ⇒ x = 1735 (vienīgais).
Ideja: atrast vienu izteiksmi, kas ≡ 0 pēc visiem moduļiem (Ķīnas
atlikumu teorēmas vienkāršākais gadījums).
-->


## 4.uzdevums (LV.VOL.2011.10.4)

Dots polinoms $f(x)$ ar veseliem koeficientiem. Vai iespējams, ka
$f(2011)=100$, bet $f(11)=1000$?

<!--
Ja a ≡ b (mod m), tad f(a) ≡ f(b) (mod m) (kongruences drīkst kāpināt,
reizināt un saskaitīt). 2011 ≡ 11 (mod 2000), bet 100 ≢ 1000 (mod 2000),
jo 900 nedalās ar 2000. Nē.
-->


## 5.uzdevums (LV.NOL.2022.9.4)

Pierādīt, ka katru $11$ pēc kārtas sekojošu naturālu skaitļu reizinājums
dalās ar $12^{4}$.

<!--
12^4 = 2^8 · 3^4. No 11 secīgiem: vismaz 5 pāra, no tiem vismaz 2 dalās ar 4
un vismaz 1 ar 8 ⇒ 2^(5+2+1) = 2^8. Vismaz 3 dalās ar 3, no tiem vismaz viens
ar 9 ⇒ 3^4. 2^8 un 3^4 savstarpēji pirmi.
-->


## 6.uzdevums (LV.SOL.2013.11.3)

Pierādīt, ka ir bezgalīgi daudz tādu naturālu skaitļu $k$, ka $11k-2$ ir
skaitļa $3$ pakāpe.

<!--
Jāpierāda, ka bezgalīgi daudziem m ir 3^m ≡ −2 ≡ 9 (mod 11).
3^m mod 11: 3, 9, 5, 4, 1, 3, ... — periods 5 (3^5 ≡ 1).
3^m ≡ 9 ⇔ m ≡ 2 (mod 5): m = 2, 7, 12, ... ⇒ k = (3^m + 2)/11 (k = 1, 199, ...).
-->


## 7.uzdevums (LV.NOL.2011.11.4)

Zināms, ka $a$ un $b$ ir naturāli skaitļi, pie tam $a^{b}+1$ dalās ar
$21$. Kāda ir mazākā iespējamā summas $a+b$ vērtība?

<!--
Atbilde: 8 (a = 5, b = 3: 126 = 6·21). Novērtējums: pēc mod 3 ir a^b ≡ −1,
bet kvadrāts pēc mod 3 dod 0 vai 1, tātad b nepāra un a ≡ 2 (mod 3).
Pēc mod 7: a^b ≡ −1. Gadījumi ar a + b ≤ 7 jāpārbauda (b = 1 ⇒ a ≥ 20).
Kombinācija: kongruences pēc diviem moduļiem + pārlase.
-->


## 8.uzdevums (LV.AMO.2009.11.3)

Dots, ka $a$ un $b$ - naturāli skaitļi un skaitļa $S=a^{2}+ab+b^{2}$
pēdējais cipars ir $0$. Kāds ir skaitļa $S$ priekšpēdējais cipars?

<!--
Atbilde: 0. S pāra ⇒ a, b abi pāra ⇒ 4 | S. Pēc mod 5:
a^3 − b^3 = (a − b)S ≡ 0 ⇒ a^3 ≡ b^3 ⇒ a ≡ b (kubi pēc mod 5 ir dažādi visām
klasēm) ⇒ S ≡ 3a^2 ≡ 0 ⇒ a ≡ 0 ⇒ 25 | S. Tātad 100 | S.
Kombinācija: algebriska identitāte + kongruences.
-->
