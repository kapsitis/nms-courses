---
layout: default
title: "9.3.temats: Dalāmība, atlikumi un kongruences: Skaitļi pa atlikumu klasēm"
permalink: /matf910/26_27/910_congruences/
---
# 9.3.temats. Dalāmība, atlikumi un kongruences: Skaitļi pa atlikumu klasēm

**Mērķis:** Pāriet no dalāmības pazīmēm un "atlikumu klasēm" uz kongruenču
valodu $a \equiv b \pmod m$ un ar to rēķināt tikpat brīvi kā ar vienādībām:
saskaitīt, reizināt, kāpināt un aizstāt skaitli ar mazāku, kam ir tas pats
atlikums. Izmantot kongruences divos virzienos — lai **pierādītu**, ka
izteiksme dalās ar doto skaitli visiem $n$ (vai atrastu lielas pakāpes
atlikumu), un lai **pierādītu neiespējamību**: izvēlēties moduli, pēc kura
vienādojuma abas puses nevar sakrist vai izteiksme nevar būt kvadrāts.

* **Uzdevumu lapa:** {% include doc_links.html url="/matf910/26_27/910_congruences/problems/" %}
* **1.nodarbības materiāls:** {% include doc_links.html url="/matf910/26_27/910_congruences/class1/" %}
* **2.nodarbības materiāls:** {% include doc_links.html url="/matf910/26_27/910_congruences/class2/" %}
{: .small}

* SR: Sadala veselos skaitļus atlikumu klasēs pēc dotā moduļa, rēķina ar
  atlikumiem (saskaita, reizina, kāpina) un saprot, kāpēc dalīšana ar atlikumu
  klasēm vispārīgi nav atļauta.
* SR: Zina un pierāda kvadrātu un kubu atlikumus pēc mazajiem moduļiem
  (kvadrāts pēc $\bmod 4$ dod $0$ vai $1$; pēc $\bmod 3$ — $0$ vai $1$; kubs pēc
  $\bmod 9$ — $0$ vai $\pm 1$) un lieto tos neiespējamības pamatošanai.
* SR: Aprēķina lielu pakāpju pēdējos ciparus un atlikumus, izmantojot pakāpju
  atlikumu periodiskumu; rekurentām virknēm atrod atlikumu periodu un pamato,
  ka tas tiešām atkārtojas.
* SR: Kombinē dalāmības pazīmes ar sadalīšanu pirmreizinātājos; lieto īpašību
  "ja skaitlis dalās ar savstarpēji pirmskaitļiem $m$ un $n$, tad tas dalās ar
  $mn$" un atšķir to no nepareiziem vispārinājumiem.

**Daži piemēri:**

* [LV.AMO.2016.9.2](https://eliozo.dudajevagatve.lv/problem?problemid=LV.AMO.2016.9.2)
  ($x^3 - 2016xyz = 10$ — pretruna pēc moduļa $4$),
* [LV.VOL.2019.10.3](https://eliozo.dudajevagatve.lv/problem?problemid=LV.VOL.2019.10.3)
  ($13^n + 7^n + 2019$ nekad nav pilns kvadrāts — pēc moduļa $3$),
* [LV.NOL.2021.10.4](https://eliozo.dudajevagatve.lv/problem?problemid=LV.NOL.2021.10.4)
  ($n^2 - n + 36$ nedalās ar $165$ un $169$ — tabula pēc moduļa $5$; pilnais
  kvadrāts un $13$),
* [LV.NOL.2022.9.4](https://eliozo.dudajevagatve.lv/problem?problemid=LV.NOL.2022.9.4)
  (vienpadsmit secīgu skaitļu reizinājums dalās ar $12^4 = 2^8 \cdot 3^4$),
* [LV.VOL.2020.10.4](https://eliozo.dudajevagatve.lv/problem?problemid=LV.VOL.2020.10.4)
  (virkne $7; 737; 73737; \ldots$ — atlikumu periods pēc moduļa $17$),
* [LV.VOL.2025.9.3](https://eliozo.dudajevagatve.lv/problem?problemid=LV.VOL.2025.9.3)
  (virkne ar soļiem $+54$ vai $+77$ — divi vienādi pēdējie cipari; atlikumi
  pēc moduļa $100$ un Dirihlē princips).

**Kā temats sadalās divās nodarbībās.** Kritērijs ir **apgalvojuma veids**.
1.nodarbībā kongruences kalpo **aprēķinam un pozitīviem apgalvojumiem**:
"atrast pēdējo ciparu", "pierādīt, ka visiem $n$ dalās ar $m$". Šeit modulis
ir dots uzdevumā, un darbs ir to sadalīt savstarpēji pirmos reizinātājos un
pārlasīt atlikumus. 2.nodarbībā kongruences kalpo **negatīviem
apgalvojumiem**: "nav atrisinājuma", "nekad nav kvadrāts", "nav pirmskaitlis".
Šeit modulis uzdevumā **nav dots** — tas jāizvēlas pašam, un tieši tā ir
jaunā prasme.



## 1.nodarbības saturs

Pirmajā nodarbībā definējam $a \equiv b \pmod m$ kā "$m$ dala $a - b$" un
pierādām, ka kongruences drīkst saskaitīt, reizināt un kāpināt — tāpēc
garā izteiksmē katru skaitli drīkst aizstāt ar mazāko atlikumu vai pat ar
negatīvu skaitli ($19 \equiv 2$, $36 \equiv 2$, $8 \equiv -1$). Parādām, ka
**dalīt** nedrīkst ($2 \cdot 3 \equiv 2 \cdot 8 \pmod{10}$), ja dalītājs nav
savstarpēji pirms ar moduli. Pēc tam — **pakāpju periodi**: $2^n \bmod 10$
atkārtojas ik pēc $4$, $3^n \bmod 8$ — ik pēc $2$; un **rekurentas virknes**
atlikumi, kuru periodiskumu pamato ar to, ka nākamais atlikums atkarīgs tikai
no iepriekšējā (un dažādu atlikumu ir galīgi daudz). Nodarbības otrā puse —
**dalāmība visiem $n$**: moduli sadala savstarpēji pirmos reizinātājos
($10 = 2 \cdot 5$, $252 = 4 \cdot 7 \cdot 9$), katram pārlasa atlikumu tabulu
vai izteiksmi sadala secīgu skaitļu reizinājumā. Indukciju pieminam kā
alternatīvu, bet salīdzinām pieraksta garumu.

Šai nodarbībai specifiskie sasniedzamie rezultāti:

* SR: Pārveido izteiksmi pēc moduļa, aizstājot skaitļus ar ērtākiem
  atlikumiem (arī negatīviem: $8 \equiv -1 \pmod 9$, $13 \equiv -1 \pmod{14}$),
  un pamato, kāpēc kāpināšana kongruencē ir atļauta.
* SR: Atrod pakāpes vai rekurentas virknes atlikumu periodu un **pamato**, ka
  tas atkārtojas; $N$-tajam loceklim izmanto $N$ atlikumu pēc perioda garuma
  (uzmanoties no "priekšperioda").
* SR: Pierāda "$f(n)$ dalās ar $m$ visiem $n$", sadalot $m$ savstarpēji pirmos
  reizinātājos un katram pārlasot visas atlikumu klases (tabula).
* SR: Ar pretpiemēru parāda, ka nepietiek pārbaudīt reizinātājus, kas nav
  savstarpēji pirmi ($12 \mid n$ un $18 \mid n$ nenozīmē $216 \mid n$).

### Skaidrojamie piemēri

#### 1.1. LV.AMO.2022B.10.1 — pakāpes periods pēc moduļa 10

Kāds ir skaitļa $2022^{2022}$ pēdējais cipars?

* *Pārformulēšana:* Pēdējais cipars ir atlikums pēc moduļa $10$, un
  $2022 \equiv 2 \pmod{10}$, tātad $2022^{2022} \equiv 2^{2022} \pmod{10}$.
  Kāpēc kāpinātāju **nedrīkst** samazināt tāpat ($2022 \not\to 2$)?
* *Izpēte:* $2^1, 2^2, 2^3, 2^4, 2^5 \equiv 2, 4, 8, 6, 2$. Periods ir $4$.
* *Risināšana:* $2022 = 4 \cdot 505 + 2$, tātad $2^{2022} \equiv 2^2 = 4$.
  Pēdējais cipars ir $4$.
* *Atskats:* Kāpēc virkne $2^n \bmod 10$ sāk atkārtoties tieši pēc $2^5$?
  (Nākamais atlikums ir atkarīgs tikai no iepriekšējā.) Kas mainītos ar
  $2020^{2022}$ vai $2023^{2022}$?

#### 1.2. LV.VOL.2015.10.2 — dalāmība visiem n: sadalām moduli

Pierādīt, ka katram naturālam $n$ izteiksme $3n^5 + 5n^4 - 8n$ dalās ar $10$.

* *Pārformulēšana:* $10 = 2 \cdot 5$, un $2$, $5$ ir savstarpēji pirmskaitļi.
  Pietiek pierādīt dalāmību ar $2$ un ar $5$ atsevišķi.
* *Risināšana (mod 2):* $3n^5 + 5n^4 - 8n \equiv n^5 + n^4 = n^4(n+1)$ —
  reizinājumā vai nu $n$, vai $n+1$ ir pāra.
* *Risināšana (mod 5):* $5n^4 \equiv 0$, $-8n \equiv 2n$; tabula $n \equiv
  0, 1, 2, 3, 4$ dod $3n^5 \equiv 0, 3, 1, 4, 2$ un $3n^5 + 2n \equiv 0$ visos
  gadījumos.
* *Atskats:* Oficiālais atrisinājums lieto indukciju un aizņem pusi lapas.
  Salīdzini. (Kas zina mazo Fermā teorēmu, tas uzreiz redz $n^5 \equiv n$.)

#### 1.3. LV.VOL.2020.10.4 — rekurentas virknes atlikumu periods

Aplūkojam skaitļu virkni $7; 737; 73737; 7373737; \ldots$, kuras pirmais
loceklis ir $7$ un katru nākamo iegūst, iepriekšējam pierakstot galā $37$.
Pierādīt, ka neviens šīs virknes loceklis nedalās ar $17$.

* *Pārformulēšana:* Pierakstīt galā "$37$" nozīmē $s_{k+1} = 100 s_k + 37$.
  Pēc moduļa $17$: $100 \equiv -2$, $37 \equiv 3$, tātad
  $a_{k+1} \equiv -2 a_k + 3$.
* *Izpēte:* No $a_0 = 7$: $7, 6, 8, 4, 12, 13, 11, 15, 7, \ldots$ — pēc
  $8$ soļiem atkal $7$.
* *Risināšana:* Tā kā nākamais atlikums ir atkarīgs tikai no iepriekšējā,
  virkne atkārto šos $8$ atlikumus bezgalīgi. Neviens no tiem nav $0$.
* *Atskats:* Kas pamatojumā ir būtisks — tabula vai teikums "atkarīgs tikai
  no iepriekšējā"? Vai periods varētu sākties ne no paša sākuma? (Šeit nevar:
  $a \mapsto -2a + 3$ ir apgriežams pēc moduļa $17$.)


## 2.nodarbības saturs

Otrajā nodarbībā kongruences kalpo **neiespējamības pierādījumiem**. Sākam ar
tabulām: kvadrāti pēc $\bmod 3, 4, 5, 8$ un kubi pēc $\bmod 7, 9$ dod tikai
dažus atlikumus — tās skolēni aizpilda paši un iegaumē. Tad galvenā prasme —
**moduļa izvēle**: ja vienādojumā ir $2016 = 2^5 \cdot 3^2 \cdot 7$, tad
izdevīgi ir moduļi $4$, $8$, $9$, $7$, jo tad šis loceklis pazūd; ja ir kubi —
$7$ vai $9$; ja ir kvadrāti — $3$, $4$, $8$; ja ir pakāpes $13^n$, $7^n$ —
modulis, pēc kura bāzes ir $\pm 1$. Mācāmies arī "kāpēc šis modulis neder"
(pēc tā abas puses var sakrist) un ka dažreiz vajag divus moduļus vai
gadījumu šķirošanu pēc $n$ paritātes. Nodarbības beigās — atlikumu klases kā
**Dirihlē kastes**: kvadrātu ir tikai $3$ atlikumi pēc $\bmod 5$, tātad no
trim kvadrātiem divi "sadursies".

Šai nodarbībai specifiskie sasniedzamie rezultāti:

* SR: Aizpilda un pamato kvadrātu un kubu atlikumu tabulas mazajiem
  moduļiem; lieto simetriju $(-x)^2 \equiv x^2$, lai tabulu saīsinātu uz pusi.
* SR: Neiespējamības uzdevumā mērķtiecīgi izvēlas moduli (lai pazūd lielie
  koeficienti un lai pakāpēm ir maz atlikumu) un paskaidro, kāpēc citi moduļi
  neder.
* SR: Pieraksta neiespējamības pierādījumu pilnīgi: visas atlikumu klases,
  abu pušu atlikumi un secinājums "nesakrīt nevienā gadījumā".
* SR: Lieto kvadrātu vai kubu atlikumus kā Dirihlē principa "kastes".

### Skaidrojamie piemēri

#### 2.1. LV.AMO.2016.10.2 — kā izvēlēties moduli

Vai var atrast tādus veselus skaitļus $x, y$ un $z$, ka
$x^3 - 2016xyz = 120$?

* *Izpēte:* $2016 = 2^5 \cdot 3^2 \cdot 7$. Kuri moduļi "nogalina" locekli
  $2016xyz$? $2, 3, 4, 7, 8, 9, \ldots$ Pēc $\bmod 4$: $x^3 \equiv 0$ — iespējams
  ($x$ pāra). Pēc $\bmod 7$: $x^3 \equiv 120 \equiv 1$ — iespējams ($x = 1$).
  Tātad šie moduļi neko nedod.
* *Pārformulēšana:* Pēc $\bmod 9$: $x^3 \equiv 120 \equiv 3$. Kubu tabula pēc
  $\bmod 9$: $x \equiv 0, \pm 1, \pm 2, \pm 3, \pm 4$ dod $x^3 \equiv 0, \pm 1,
  \mp 1, 0, \pm 1$ — tikai $0$ un $\pm 1$.
* *Risināšana:* $3 \notin \{0, 1, 8\}$ — atrisinājumu nav.
* *Atskats:* Īsāks spriedums bez tabulas: $3 \mid x^3 \Rightarrow 3 \mid x
  \Rightarrow 27 \mid x^3$, bet $120$ nedalās ar $9$. Salīdzini ar
  $9.$ klases variantu LV.AMO.2016.9.2 (labajā pusē $10$), kur pietiek ar
  $\bmod 4$.

#### 2.2. LV.VOL.2019.10.3 — izteiksme nekad nav kvadrāts

Pierādīt, ka nevienai naturālai $n$ vērtībai izteiksmes $13^n + 7^n + 2019$
vērtība nav naturāla skaitļa kvadrāts!

* *Saprašana:* "Nav kvadrāts" — meklē moduli, pēc kura izteiksme dod
  atlikumu, kāda kvadrātiem nav.
* *Izpēte:* Pēc $\bmod 4$: $13 \equiv 1$, $7 \equiv -1$, $2019 \equiv 3$;
  izteiksme dod $3$ (nepāra $n$) vai $1$ (pāra $n$) — pāra $n$ gadījumā
  nekas neizdodas.
* *Pārformulēšana:* Pēc $\bmod 3$: $13 \equiv 7 \equiv 1$, $2019 \equiv 0$,
  tātad izteiksme $\equiv 1 + 1 + 0 = 2$ **visiem** $n$. Kvadrāti pēc
  $\bmod 3$ dod tikai $0$ vai $1$.
* *Atskats:* Labs modulis ir tāds, pēc kura **bāzes ir $\pm 1$** — tad
  pakāpes nav jāšķiro. Pārbaudi to pašu ideju LV.VOL.2019.11.3
  ($13^n + 10^n + 7^n + 3^n$).

#### 2.3. LV.NOL.2016.10.2 — kvadrātu atlikumi kā Dirihlē kastes

Pierādīt, ka no jebkuriem trim naturālu skaitļu kvadrātiem var izvēlēties
divus tā, ka to summa vai starpība dalās ar $5$.

* *Izpēte:* Kvadrātu tabula pēc $\bmod 5$: $n \equiv 0, \pm 1, \pm 2$ dod
  $n^2 \equiv 0, 1, 4$ — tikai trīs atlikumi.
* *Risināšana:* Ja diviem kvadrātiem ir vienāds atlikums, to starpība dalās
  ar $5$. Ja visi trīs atlikumi ir dažādi, tie ir $0, 1, 4$, un $1 + 4 = 5$ —
  summa dalās ar $5$.
* *Atskats:* Ar ko šis atšķiras no "tīrā" Dirihlē principa? (Kastes ir
  trīs, truši ir trīs — sadursmes var nebūt, bet tad ir pāris $1 + 4$.)
  Kāpēc ar četriem kvadrātiem pietiktu ar starpību vien? Vispārinājums:
  LV.NOL.2016.11.2 (pieci kvadrāti, modulis $13$).
