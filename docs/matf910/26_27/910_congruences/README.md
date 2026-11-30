# 9.3. Dalāmība, atlikumi un kongruences

**Tvērums:**  
Kongruenču valoda $a \equiv b \pmod m$ ("$a - b$ dalās ar $m$") kā īsāks un
drošāks pieraksts tam, ko $7.-8.$ klasē sauca par "atlikumu klasēm". Kongruences
drīkst saskaitīt, atņemt, reizināt un kāpināt; **dalīt** drīkst tikai ar
skaitli, kas ir savstarpēji pirmskaitlis ar moduli ($2 \cdot 3 \equiv 2 \cdot 8
\pmod{10}$, bet $3 \not\equiv 8 \pmod{10}$). Saīsināšana pa labi un pa kreisi
(piem., $36^n + 19^n - 2^{n+1} \equiv 2^n + 2^n - 2 \cdot 2^n \pmod{17}$) aizstāj
garus indukcijas pierādījumus. No tā izriet trīs galvenās tehnikas:

1. **Pakāpju un virkņu atlikumi** — periods pēc moduļa $10$, $100$, $m$;
   rekurentai virknei ($s_{k+1} = 100 s_k + 37$) atlikumu virkne arī ir
   rekurenta, tātad periodiska, un periods jāpamato, nevis tikai "jāredz".
   Kāpinātāju samazina pēc **perioda garuma**, nevis pēc tā paša moduļa
   ($3^6 \equiv 1 \pmod 7$, tātad $3^{100} \equiv 3^{4} \pmod 7$). Šī
   novērojuma vispārinājumu — **mazo Fermā teorēmu** $a^{p-1} \equiv 1 \pmod p$
   ($p$ pirmskaitlis, $p \nmid a$) — formulējam un lietojam (1. nodarbības
   teorijā); tās pierādījums nav obligāts.
2. **Dalāmība visiem $n$** — sadala moduli savstarpēji pirmos reizinātājos
   ($252 = 4 \cdot 7 \cdot 9$, $120 = 8 \cdot 3 \cdot 5$) un katram pārlasa
   atlikumu tabulu; vai sadala izteiksmi secīgu skaitļu reizinājumā.
3. **Neiespējamība pēc moduļa** — kvadrāti $\bmod 3, 4, 5, 8$ un kubi
   $\bmod 7, 9$ dod tikai dažus atlikumus; galvenā prasme ir **izvēlēties
   moduli**, kurā abas puses "nesatiekas" (piem., $x^3 - 2016xyz = 120$:
   $\bmod 4$ un $\bmod 7$ neko nedod, $\bmod 9$ — dod).

Tvērumā ietilpst arī atlikumu klases kā Dirihlē "kastes" (kvadrātu atlikumi
$\bmod 5, 7, 13$) un vienkārša Ķīnas atlikumu teorēma divu–trīs savstarpēji
pirmu moduļu gadījumā (aritmētisko progresiju kopīgie locekļi).

**Neietilpst** (atliekam uz $11.-12.$ klasi vai citiem tematiem): mazās
Fermā teorēmas pierādījums un Eilera teorēma $a^{\varphi(m)} \equiv 1 \pmod m$
saliktam modulim (tur periodu atrod ar konkrētu atlikumu tabulu),
kvadrātiskie atlikumi un Ležandra simbols, pirmreizinātāja pakāpe faktoriālā
(Ležandra formula), polinomu kongruences. Pirmskaitļu un dalītāju uzbūve un
vienādojumi veselos skaitļos ar dalītāju pārlasi ir 8. temats; procesu
invarianti pēc moduļa — 5. temats.

**Citi materiāli zem `./nms-courses`:**

* `docs/matf78/26_27/78_remainders/` — iepriekšējais līmenis ($7.-8.$ kl.):
  atlikumu klases, periodiskums, dalāmības pazīmes. Daļa $9.$ klases
  uzdevumu ir arī tā sarakstā.
* `ntjun-textbook/ntjun02-modular-arithmetic/ntjun02-modular-arithmetic.rst` —
  NMS juniori, "Modulārā aritmētika" (kongruenču īpašības, atlikumu tabulas,
  pakāpes, uzdevumi).
* `ntjun-textbook/ntjun03-crt/ntjun03-crt.rst` — "Ķīniešu atlikumu
  teorēma"; arī `legacy-slides/tale-numtheory-jun03-crt/content.md`.
* `legacy-slides/tale-numtheory-jun01-divisibility/content.md` — dalāmība,
  pirmskaitļi, LKD (NMS juniori, 2019).
* `numtheory-olympiads/source/02-modular-arithmetic.rst` — uzdevumu
  komplekts par modulāro aritmētiku.
* `guest-worksheets/pigeonhole-and-number-theory/pigeonhole-and-number-theory.rst` —
  Dirihlē princips skaitļu teorijā (atlikumu sadursmes, reizināšana pēc
  pirmskaitļa moduļa).
* `problems/cheat-sheet/nt-cheat-sheet.tex` — skaitļu teorijas
  "špikeris" (kongruences, mazā Fermā teorēma, LKD).
* A. Engel. *Problem-Solving Strategies.* Springer, 1998, 6. nodaļa
  "Number Theory".


## SPARQL vaicājums

Vaicājumu (zemāk) saglabā kā `.rq` failu, piem. `problems.rq`, un izpilda ar

```
python nms-courses/scripts/select_problems.py problems.rq
```

(Vajag `pyoxigraph` un vides mainīgo `OXIGRAPH_DB_PATH`; abi ir uzstādīti
virtuālajā vidē `qualification-project/venv-eliozo`.)

```sparql
PREFIX eliozo: <http://www.dudajevagatve.lv/eliozo#>

SELECT ?problemID ?grade
       (GROUP_CONCAT(DISTINCT ?family;       separator="+") AS ?families)
       (GROUP_CONCAT(DISTINCT ?questionType; separator="/") AS ?questionTypes)
       (GROUP_CONCAT(DISTINCT ?tag;          separator=",") AS ?tags)
WHERE {
  ?p a eliozo:Problem ;
     eliozo:problemID ?problemID ;
     eliozo:problemGrade ?grade ;
     eliozo:problemYear ?year ;
     eliozo:questionType ?questionType ;
     eliozo:problemText ?text .

  {
    {
      { ?p eliozo:_hasSolutionConcept ?tag }
      UNION
      { ?p eliozo:_hasReasoningMethod ?tag }
      UNION
      { ?p eliozo:topic  ?topicIRI  . BIND(REPLACE(STR(?topicIRI),  "^.*#", "") AS ?tag) }
      UNION
      { ?p eliozo:method ?methodIRI . BIND(REPLACE(STR(?methodIRI), "^.*#", "") AS ?tag) }
      FILTER (REGEX(STR(?tag), CONCAT(
        "^(ModularArithmetic|ModularArithmeticContradiction|ModularParity|CongruenceClasses|",
        "DivisionWithRemainder|DivisibilityRulesForRemainders|ParityOrModularArgumentForEquations|",
        "ChineseRemainderTheorem|CongruenceEquationsLinear|PolynomialDifferenceDivisibility|",
        "LastDigit|LastDigitAnalysis|PeriodicRemainders|PeriodicSequence|PeriodicSequenceForLongIndex|",
        "DetectPeriodInRecursiveSequence|SequencePeriodicity|PeriodicDigitGroups|MTH_PeriodicInvariant|",
        "CoprimeIntegers|CoprimeFactorsDivisibility|MutualPrimes|DivisibilityByConsecutive)$")))
    }
    UNION
    {
      ?p eliozo:problemSolution ?sol .
      ?sol eliozo:solutionText ?solText .
      FILTER (REGEX(STR(?solText), "atlikum|pmod|bmod|equiv", "i"))
      BIND ("SolutionMentionsRemainder" AS ?tag)
    }
  }

  BIND (
    IF (REGEX(?tag, "LastDigit|Period"),                 "Period",
    IF (REGEX(?tag, "Coprime|MutualPrimes|Consecutive"), "Coprime",
    IF (?tag = "SolutionMentionsRemainder",              "Text",
                                                         "Mod"))) AS ?family )

  FILTER (LANGMATCHES(LANG(?text), "lv"))
  FILTER (?grade >= 9 && ?grade <= 11)
  FILTER (?year >= 2003 && ?year <= 2026)
  FILTER (?questionType != "ShortAnswer")
  FILTER (!CONTAINS(?problemID, "TEST"))
}
GROUP BY ?problemID ?grade
ORDER BY ?families ?grade ?problemID
```

**Ko vaicājums dara.**

* *Pirmais `UNION` zars — birkas.* Tas pats birku saraksts, kas
  [`78_remainders`](../../../matf78/26_27/78_remainders/README.md) tematā,
  papildināts ar $9.-10.$ klases birkām: `ModularParity`,
  `PolynomialDifferenceDivisibility` ($f(a) - f(b)$ dalās ar $a - b$),
  `SequencePeriodicity`, `PeriodicDigitGroups`, `MTH_PeriodicInvariant`.
  Plašās birkas `DivisibilityRelation`, `PrimeFactorization`, `PerfectSquares`
  netiek ņemtas — tās apzīmē jebkuru dalāmības vai kvadrātu lietojumu
  (8. temats).
* *Otrais zars — atrisinājuma teksts.* **Svarīgi:** Oxigraph krātuvē $10.-12.$
  klases uzdevumiem nav nevienas `_hasSolutionConcept` birkas (sk. vaicājumu
  `COUNT` pa klasēm), tāpēc $10.-11.$ klasei gandrīz visi trāpījumi nāk no
  šī zara. Meklējam "atlikum" un kongruenču pierakstu `\pmod`, `\bmod`,
  `\equiv` (regulārajā izteiksmē bez `\`, jo `\p` Oxigraph regulārajās
  izteiksmēs nozīmē Unicode klasi un salauž visu filtru). Vārdu "kongruen"
  **neņemam** — tas atrod arī "kongruenti trijstūri".
* *`?family`.* `Mod` — kongruenču aritmētika, neiespējamība (SR a, b);
  `Period` — periodiskums (SR c); `Coprime` — savstarpēji pirmi reizinātāji
  (SR d); `Text` — atrasts tikai pēc atrisinājuma teksta (sašķirots ar roku).
* *Klases.* $9.-11.$; $8.$ klases trāpījumi ($30$) gandrīz visi jau ir
  `78_remainders` sarakstā, tāpēc šeit tos neatkārtojam. $11.$ klase —
  spēcīgākajiem un kā "pakāpiens uz augšu".

**Teksta meklēšanas pārbaude.** Failos
`math/problembase/LV.{AMO,NOL,VOL}/*/content_lv.md` ($9.-11.$ kl.) papildus
meklēti formulējumi ar "pēdējais cipars", "pilns kvadrāts", "naturāla
skaitļa kvadrāts", "pilns kubs". No $33$ uzdevumiem, ko vaicājums nenoķer,
tematam atbilst $5$ (uzskaitīti saraksta beigās); pārējie ir vienādojumi ar
dalītāju pārlasi, konstrukcijas vai invarianti.


## Atlasītie uzdevumu ID

Visu 22 grupas `Mod` uzdevumu [Lean 4 formulējumi un pierādījumi](../../../proofs/910_congruences/)
atrodami failos ar attiecīgā uzdevuma ID. Sk. [Lean uzstādīšanu un pierādījumu pārbaudi](../../../proofs/README.md).

$99$ uzdevumi no vaicājuma un $5$ no teksta meklēšanas. Uzdevums ar vairākām
saimēm ierakstīts pirmajā no secības `Mod` → `Period` → `Coprime` → `Text`;
katrā grupā sakārtoti pēc klases.

**Kongruenču aritmētika, dalāmība, neiespējamība (`Mod`)** (22 uzd.)

* LV.AMO.2012.9.1
* LV.AMO.2012.9.3
* LV.AMO.2012.9.4
* LV.AMO.2016.9.2
* LV.AMO.2023.9.5
* LV.AMO.2024.9.3
* LV.NOL.2012.9.3
* LV.NOL.2015.9.4
* LV.NOL.2016.9.2
* LV.NOL.2019.9.5
* LV.AMO.2012.10.1
* LV.AMO.2014.10.4
* LV.AMO.2016.10.2
* LV.AMO.2018.10.4
* LV.NOL.2010.10.4
* LV.NOL.2015.10.4
* LV.NOL.2016.10.2
* LV.VOL.2011.10.4
* LV.VOL.2013.10.4
* LV.VOL.2015.10.2
* LV.VOL.2017.10.2
* LV.VOL.2019.10.1

(LV.AMO.2023.9.5 un LV.AMO.2024.9.3 ir paritātes/invariantu uzdevumi —
5. tematam.)

**Pakāpju un virkņu periodiskums (`Period`)** (10 uzd.)

[Lean 4 formulējumi un pierādījumi visiem 10 uzdevumiem](../../../proofs/910_periodicity/).

* LV.AMO.2016.9.4
* LV.NOL.2004.9.2
* LV.NOL.2005.9.2
* LV.NOL.2005.9.5
* LV.NOL.2007.9.1
* LV.NOL.2012.9.4
* LV.NOL.2013.9.1
* LV.NOL.2023.9.1
* LV.VOL.2012.10.3
* LV.VOL.2019.10.3

**Savstarpēji pirmi reizinātāji (`Coprime`)** (8 uzd.)

[Lean 4 formulējumi un pierādījumi visiem 8 uzdevumiem](../../../proofs/910_coprime/).

* LV.AMO.2005.9.1
* LV.AMO.2015.9.3
* LV.AMO.2022B.9.1
* LV.NOL.2006.9.4
* LV.NOL.2007.9.5
* LV.NOL.2009.9.2
* LV.NOL.2012.9.5
* LV.NOL.2022.9.4

**Atrasts pēc atrisinājuma teksta (`Text`)** (59 uzd., sašķiroti ar roku)

*Kongruences, dalāmība, neiespējamība* (35):

* LV.NOL.2018.9.4
* LV.NOL.2026.9.4
* LV.SOL.2005.9.2
* LV.VOL.2016.9.4
* LV.VOL.2017.9.3
* LV.VOL.2019.9.3
* LV.VOL.2024.9.4
* LV.AMO.2022A.10.4
* LV.NOL.2021.10.4
* LV.NOL.2026.10.5
* LV.SOL.2007.10.2
* LV.SOL.2013.10.3
* LV.VOL.2014.10.2
* LV.VOL.2014.10.3
* LV.VOL.2020.10.4
* LV.VOL.2025.10.1
* LV.VOL.2025.10.3
* LV.AMO.2009.11.3
* LV.AMO.2010.11.1
* LV.AMO.2016.11.2
* LV.AMO.2022B.11.1
* LV.AMO.2023.11.5
* LV.AMO.2024.11.3
* LV.NOL.2019.11.5
* LV.NOL.2020.11.1
* LV.NOL.2023.11.4
* LV.SOL.2011.11.1
* LV.SOL.2013.11.3
* LV.VOL.2004.11.2
* LV.VOL.2005.11.4
* LV.VOL.2007.11.1
* LV.VOL.2008.11.3
* LV.VOL.2011.11.3
* LV.VOL.2019.11.3
* LV.VOL.2026.11.4

*Periodiskums* (4):

* LV.VOL.2014.9.2
* LV.AMO.2022B.10.1
* LV.NOL.2008.11.4
* LV.VOL.2010.11.4

*Atlikumu klases kā Dirihlē kastes* (8):

* LV.VOL.2004.9.3
* LV.VOL.2018.9.2
* LV.AMO.2004.10.5
* LV.SOL.2018.10.1
* LV.NOL.2016.11.2
* LV.SOL.2018.11.1
* LV.VOL.2017.11.4
* LV.VOL.2019.11.5

*Procesi un invarianti — 5. tematam* (6):

* LV.NOL.2005.10.1
* LV.VOL.2023.10.5
* LV.AMO.2024.11.5
* LV.NOL.2015.11.2
* LV.SOL.2017.11.2
* LV.VOL.2022.11.3

*Viltus trāpījumi — "atlikušie skaitļi", nevienādības u.c.* (6):

* LV.AMO.2022B.9.2
* LV.AMO.2022B.10.4
* LV.AMO.2023.10.5
* LV.NOL.2023.10.1
* LV.AMO.2008.11.2
* LV.NOL.2023.11.1

**Teksta meklēšanas papildinājums — vaicājums nenoķer** (5 uzd.)

* LV.VOL.2025.9.3
* LV.AMO.2025.9.4
* LV.VOL.2021.10.1
* LV.NOL.2018.10.4
* LV.NOL.2011.11.4
