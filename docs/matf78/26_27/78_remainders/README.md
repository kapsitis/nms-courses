# 7.4. Dalāmība un atlikumi

**Tvērums:**  
Dalīšana ar atlikumu $a = bq + r$, $0 \le r < b$, un naturālo skaitļu
sadalīšana atlikumu klasēs ("dažādu krāsu skaitļi") pēc maza moduļa
($2, 3, 4, 5, 9, 10, \ldots$). Darbības ar atlikumiem: summas, starpības un
reizinājuma atlikumu nosaka saskaitāmo/reizinātāju atlikumi — to pieraksta
vārdiski vai ar tabulu (piem., "kvadrāts, dalot ar $3$, dod atlikumu $0$ vai
$1$; dalot ar $4$ — $0$ vai $1$"). No tā izriet trīs galvenās prasmes:
(1) lielu pakāpju pēdējā cipara un atlikuma aprēķins ar *periodiskumu*
($2^n, 3^n, 7^n \bmod 10$; rekurentas virknes atlikumi); (2) atlikumu klašu
*pārlase* neiespējamības pierādījumos ("neviens kvadrāts nedod atlikumu $2$
dalot ar $3$") un skaitīšanā ("cik skaitļu no $1$ līdz $N$ dod atlikumu $r$";
cik daudz var izvēlēties, lai neviena summa nedalītos ar $3$); (3) dalāmības
pazīmju kombinēšana ar pirmreizinātājiem — "dalās ar $m$ un ar $n$, kas
savstarpēji pirmskaitļi $\Rightarrow$ dalās ar $mn$" ($18 = 2 \cdot 9$,
$72 = 8 \cdot 9$) — un pretpiemēri nepareiziem vispārinājumiem (dalāmība ar
$4$ un $6$ nedod dalāmību ar $24$; ciparu summa, kas dalās ar $27$, negarantē
dalāmību ar $27$).

Ciparu pieraksta un dalāmības pazīmju ($2, 3, 4, 5, 9, 11$) *pamatojums*
ir A gada 4. temats; šeit pazīmes jau ir instruments, ko pārvērš par
atlikumu pazīmēm ("skaitlis un tā ciparu summa dod vienādus atlikumus,
dalot ar $9$"). Kongruenču pierakstu $a \equiv b \pmod{m}$ var parādīt kā
saīsinājumu, bet pamatojumos tas nav obligāts — $7.-8.$ klases oficiālajos
atrisinājumos dominē vārdisks "dod atlikumu".

Tvērumā **neietilpst**: Ķīnas atlikumu teorēma vispārīgā veidā (tikai
konkrēti mazi gadījumi ar pārlasi, piem. [LV.AMO.2011.7.3](https://eliozo.dudajevagatve.lv/problem?problemid=LV.AMO.2011.7.3)),
Fermā mazā teorēma un Eilera funkcija, lineāru kongruenču risināšana ar
apgriezto elementu, $\mathrm{LKD}$ Eiklīda algoritms kā metode. Atlikumu
invarianti procesos (gājieni, krāsu maiņa) ir B gada 2. temats
(invarianti), un Dirihlē princips ar atlikumu klasēm kā "būriem" — 3. temats;
šeit tos tikai atkārtojam. Diofanta vienādojumi, kur atlikumi ierobežo
atrisinājumu apgabalu, turpinās 10. tematā.

**Dažādu uzdevumu avoti:**

* `./nms-courses/avg-pulcins-2025/class04-decimal-notation/class04-decimal-notation.rst`
  — decimālpieraksts, dalāmības pazīmes, ciparu summa.
* `./nms-courses/avg-pulcins-2025/class13-prime-factors/class13-prime-factors.rst`
  — pirmreizinātāji, savstarpēji pirmskaitļi.
* `./nms-courses/avg-pulcins-2025/class10-sequences/class10-sequences.rst`
  — virkņu periodiskums.
* A. Engel. *Problem-Solving Strategies.* Springer, 1998, 6. nodaļa
  "Number Theory" (atlikumu klases, pēdējie cipari).


## SPARQL vaicājums

Vaicājumu (zemāk) saglabā kā `.rq` failu, piem. `problems.rq`, un izpilda ar

```
python nms-courses/scripts/select_problems.py problems.rq
```

(Vajag `pyoxigraph` un vides mainīgo `OXIGRAPH_DB_PATH`; abi ir uzstādīti
virtuālajā vidē `qualification-project/venv-eliozo`.)

```sparql
PREFIX eliozo: <http://www.dudajevagatve.lv/eliozo#>

SELECT ?problemID ?grade ?diff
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
  OPTIONAL { ?p eliozo:_readingDifficulty ?diff }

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
        "^(DivisionWithRemainder|ModularArithmetic|ModularArithmeticContradiction|",
        "CongruenceClasses|RemaindersInCombinatorics|DivisibilityRulesForRemainders|",
        "ParityOrModularArgumentForEquations|ChineseRemainderTheorem|CongruenceEquationsLinear|",
        "LastDigit|LastDigitAnalysis|PeriodicRemainders|PeriodicSequence|",
        "PeriodicSequenceForLongIndex|DetectPeriodInRecursiveSequence|",
        "CoprimeIntegers|CoprimeFactorsDivisibility|MutualPrimes|DivisibilityByConsecutive)$")))
    }
    UNION
    {
      ?p eliozo:_hasSolutionConcept "DigitSum" .
      { ?p eliozo:_hasSolutionConcept "DivisibilityRules" }
      UNION
      { ?p eliozo:_hasReasoningMethod "DivisibilityRules" }
      BIND ("DigitSum+DivisibilityRules" AS ?tag)
    }
    UNION
    {
      ?p eliozo:problemSolution ?sol .
      ?sol eliozo:solutionText ?solText .
      FILTER (REGEX(STR(?solText), "atlikum", "i"))
      BIND ("SolutionMentionsRemainder" AS ?tag)
    }
  }

  BIND (
    IF (REGEX(?tag, "LastDigit|Period"),                 "Period",
    IF (REGEX(?tag, "Coprime|MutualPrimes|Consecutive"), "Coprime",
    IF (?tag = "DigitSum+DivisibilityRules",             "DigitSum",
    IF (?tag = "SolutionMentionsRemainder",              "Text",
                                                         "Classes")))) AS ?family )

  FILTER (LANGMATCHES(LANG(?text), "lv"))
  FILTER (?grade >= 6 && ?grade <= 9)
  FILTER (?year >= 2003 && ?year <= 2026)
  FILTER (?questionType != "ShortAnswer")
  FILTER (!CONTAINS(?problemID, "TEST"))
}
GROUP BY ?problemID ?grade ?diff
ORDER BY ?families ?grade ?problemID
```

**Kāpēc tieši tā atlasīts.**

* *Precīzs birku saraksts, nevis plašs regulārs izteikums.* Birka
  `DivisibilityRelation` (148 uzdevumi $6.-9.$ klasē) un `PrimeFactorization`,
  `PrimeNumbers`, `DivisorsSet` apzīmē jebkuru dalāmības lietojumu, arī
  dalītāju pārlasi un vienādojumus — tie pieder A gada 4. tematam un B gada
  10. tematam. Tāpēc birkas ir uzskaitītas pa vienai (ar `^(...)$`) un
  sagrupētas pēc temata sasniedzamajiem rezultātiem:
  * **SR a (periodiskums)** — `LastDigit`, `LastDigitAnalysis`,
    `PeriodicRemainders`, `PeriodicSequence*`, `DetectPeriodInRecursiveSequence`;
  * **SR b (atlikumu klases)** — `DivisionWithRemainder`, `ModularArithmetic*`,
    `CongruenceClasses`, `RemaindersInCombinatorics`,
    `DivisibilityRulesForRemainders`, `ParityOrModularArgumentForEquations`,
    `ChineseRemainderTheorem`, `CongruenceEquationsLinear`;
  * **SR c (savstarpēji pirmskaitļi)** — `CoprimeIntegers`,
    `CoprimeFactorsDivisibility`, `MutualPrimes`, `DivisibilityByConsecutive`.
* *Ciparu summa + dalāmības pazīme (otrais `UNION` zars).* Programmas
  piemērs [LV.NOL.2022.7.2](https://eliozo.dudajevagatve.lv/problem?problemid=LV.NOL.2022.7.2)
  (vai ciparu summas dalāmība ar $27$ garantē skaitļa dalāmību ar $27$?)
  nav atzīmēts ne ar vienu atlikumu birku. To noķer tikai abu birku
  `DigitSum` un `DivisibilityRules` *vienlaicīga* klātbūtne; atsevišķi tās ir
  pārāk plašas (44 un 61 uzdevums).
* *Atrisinājuma teksts kā trešais avots.* Daļai uzdevumu atlikumu birku
  nav, bet oficiālais atrisinājums lieto vārdu "atlikums" (piem.,
  [LV.VOL.2018.9.2](https://eliozo.dudajevagatve.lv/problem?problemid=LV.VOL.2018.9.2) —
  reizinājumu atlikumi, dalot ar $4$). Šis zars dod arī viltus trāpījumus,
  jo "atlikums" nozīmē arī "atlikusī nauda" (LV.SOL.2016.6.2) — tie
  sarakstā atzīmēti.
* *Kas apzināti netiek ņemts.* `ParityInvariant`, `InvariantRemainder`,
  `ModularInvariant` — B gada 2. temats (invarianti); `PigeonholeInNT` —
  3. temats (Dirihlē princips); `DivisibilityRulesFor3And9`,
  `DivisibilityRuleFor11` u.c. bez atlikumiem — A gada 4. temats;
  `EvenOddParity` (102 uzdevumi) — pārāk vispārīgs.
* *`?family` — šķirošana pa sasniedzamajiem rezultātiem.* `Period` (SR a),
  `Classes` (SR b), `Coprime` (SR c), `DigitSum` (ciparu summa un
  dalāmība), `Text` (atrasts tikai pēc atrisinājuma teksta).
* *Klašu un gadu robežas.* $6.-9.$ klase: $6.$ klases uzdevumi der
  iesildīšanai, $9.$ klases — spēcīgākajiem (tur parādās arī kvadrātu
  atlikumi un Diofanta vienādojumi).
* *`?questionType != "ShortAnswer"` un `!CONTAINS(?problemID, "TEST")`.*
  Atlikumu tematā vērtīgs ir pilns pamatojums (visu klašu pārlase), nevis
  skaitliska atbilde. LV.NOL.2021TEST komplekta uzdevumi ir īsās atbildes
  testa jautājumi ("Kāds atlikums rodas, ja $2021$ dala ar $4$?"), bet
  datubāzē tiem ir pilnā uzdevuma `questionType`, tāpēc tos izslēdzam pēc ID.

**Teksta meklēšanas pārbaude.** Papildus meklēts "atlikum", "mod" un
"\equiv" failos `math/problembase/LV.{AMO,NOL,VOL}/*/content_lv.md`
($6.-9.$ klase). Visi atrastie uzdevumi ir Oxigraph krātuvē, un lielākā
daļa, kurus nenoķer birkas, nonāk vaicājuma `Text` zarā. Trīs uzdevumi
(atlikumi minēti tikai formulējumā, ne birkās vai atrisinājumā) ir
uzskaitīti atsevišķi saraksta beigās.

**Pārklāšanās ar citiem tematiem.** LV.AMO.2019.7.5 un LV.AMO.2019.8.5
($10^n$ reizinātāji bez nullēm) ir arī A gada 4. temata piemēri;
LV.NOL.2006.8.3, LV.NOL.2005.9.5, LV.NOL.2007.9.5 ir arī Dirihlē principa
($7.3.$) sarakstā; LV.AMO.2022A.7.2, LV.AMO.2022A.8.2, LV.AMO.2024.7.3 ir
invariantu ($7.2.$) temata piemēri. Trepēs tos labāk neatkārtot.


## Atlasītie uzdevumu ID

Garais saraksts — $145$ uzdevumi no vaicājuma un $3$ no teksta meklēšanas,
sagrupēti pēc kolonnas
`?families` (uzdevums ar vairākām saimēm ierakstīts pirmajā no secības
`Period` → `Classes` → `Coprime` → `DigitSum` → `Text`); katrā grupā
sakārtoti pēc klases.

**SR a — pēdējais cipars, pakāpju un virkņu atlikumu periodiskums** (36 uzd.)

* LV.AMO.2012.6.5
* LV.AMO.2018.6.2
* LV.AMO.2022B.6.3
* LV.AMO.2023.6.2
* LV.NOL.2016.6.5
* LV.NOL.2018.6.4
* LV.NOL.2020.6.2
* LV.NOL.2024.6.4
* LV.AMO.2005.7.4
* LV.AMO.2008.7.1
* LV.AMO.2008.7.2
* LV.AMO.2009.7.1
* LV.AMO.2011.7.1
* LV.AMO.2018.7.2
* LV.AMO.2019.7.5
* LV.AMO.2024.7.3
* LV.NOL.2011.7.1
* LV.AMO.2006.8.3
* LV.AMO.2011.8.5
* LV.AMO.2012.8.4
* LV.AMO.2014.8.1
* LV.AMO.2018.8.2
* LV.AMO.2019.8.5
* LV.NOL.2006.8.3
* LV.NOL.2008.8.1
* LV.NOL.2008.8.4
* LV.NOL.2009.8.3
* LV.NOL.2023.8.1
* LV.AMO.2016.9.4
* LV.NOL.2004.9.2
* LV.NOL.2005.9.2
* LV.NOL.2005.9.5
* LV.NOL.2007.9.1
* LV.NOL.2012.9.4
* LV.NOL.2013.9.1
* LV.NOL.2023.9.1

**SR b — atlikumu klases: pārlase, neiespējamība, skaitīšana** (44 uzd.)

* LV.AMO.2003.6.2
* LV.AMO.2003.6.5
* LV.AMO.2004.6.5
* LV.AMO.2005.6.3
* LV.AMO.2006.6.2
* LV.AMO.2007.6.3
* LV.AMO.2011.6.4
* LV.AMO.2022A.6.2
* LV.NOL.2009.6.5
* LV.NOL.2013.6.2
* LV.NOL.2014.6.5
* LV.NOL.2017.6.1
* LV.NOL.2018.6.5
* LV.AMO.2006.7.1
* LV.AMO.2011.7.3
* LV.AMO.2013.7.3
* LV.AMO.2016.7.4
* LV.AMO.2018.7.5
* LV.AMO.2022A.7.2
* LV.AMO.2022A.7.3
* LV.AMO.2022A.7.4
* LV.AMO.2024.7.4
* LV.NOL.2007.7.2
* LV.NOL.2013.7.4
* LV.NOL.2016.7.1
* LV.NOL.2018.7.1
* LV.AMO.2010.8.4
* LV.AMO.2016.8.2
* LV.AMO.2022A.8.2
* LV.AMO.2023.8.4
* LV.AMO.2024.8.3
* LV.NOL.2009.8.1
* LV.NOL.2010.8.3
* LV.NOL.2011.8.1
* LV.NOL.2015.8.1
* LV.NOL.2015.8.2
* LV.AMO.2012.9.1
* LV.AMO.2012.9.3
* LV.AMO.2012.9.4
* LV.AMO.2016.9.2
* LV.NOL.2012.9.3
* LV.NOL.2015.9.4
* LV.NOL.2016.9.2
* LV.NOL.2019.9.5

(LV.AMO.2004.6.5, LV.AMO.2007.6.3, LV.AMO.2022A.7.2, LV.AMO.2022A.8.2 u.c.
ar birku `ParityOrModularArgumentForEquations` bieži ir paritātes
spriedumi — tie vairāk der invariantu tematam vai iesildīšanai.)

**SR c — savstarpēji pirmskaitļi, dalāmības pazīmju kombinēšana** (32 uzd.)

* LV.AMO.2005.6.4
* LV.AMO.2022B.6.1
* LV.NOL.2016.6.2
* LV.NOL.2022.6.3
* LV.NOL.2025.6.1
* LV.AMO.2004.7.3
* LV.AMO.2005.7.2
* LV.AMO.2015.7.3
* LV.AMO.2016.7.2
* LV.AMO.2022B.7.1
* LV.AMO.2023.7.2
* LV.NOL.2008.7.3
* LV.NOL.2009.7.1
* LV.NOL.2013.7.2
* LV.NOL.2014.7.3
* LV.NOL.2016.7.2
* LV.NOL.2017.7.2
* LV.NOL.2024.7.2
* LV.AMO.2022B.8.1
* LV.AMO.2023.8.1
* LV.NOL.2007.8.4
* LV.NOL.2019.8.5
* LV.NOL.2022.8.5
* LV.NOL.2025.8.2
* LV.AMO.2005.9.1
* LV.AMO.2015.9.3
* LV.AMO.2022B.9.1
* LV.NOL.2006.9.4
* LV.NOL.2007.9.5
* LV.NOL.2009.9.2
* LV.NOL.2012.9.5
* LV.NOL.2022.9.4

**Ciparu summa un dalāmība** (17 uzd.)

* LV.AMO.2008.6.3
* LV.AMO.2009.6.1
* LV.AMO.2013.6.2
* LV.AMO.2019.6.5
* LV.NOL.2007.6.4
* LV.NOL.2012.6.1
* LV.NOL.2017.6.2
* LV.AMO.2007.7.3
* LV.NOL.2020.7.5
* LV.NOL.2022.7.2
* LV.AMO.2016.8.3
* LV.AMO.2023.8.2
* LV.NOL.2018.8.4
* LV.AMO.2006.9.1
* LV.AMO.2007.9.1
* LV.AMO.2008.9.1
* LV.AMO.2022A.9.2

**Atrasts tikai pēc atrisinājuma teksta ("atlikum")** (16 uzd.)

* LV.SOL.2015.6.1
* LV.SOL.2016.6.2
* LV.VOL.2026.6.4
* LV.SOL.2005.7.4
* LV.SOL.2006.7.3
* LV.VOL.2026.7.4
* LV.AMO.2004.8.5
* LV.AMO.2011.8.4
* LV.NOL.2018.9.4
* LV.NOL.2026.9.4
* LV.SOL.2005.9.2
* LV.VOL.2004.9.3
* LV.VOL.2014.9.2
* LV.VOL.2017.9.3
* LV.VOL.2018.9.2
* LV.VOL.2024.9.4

(LV.SOL.2016.6.2 ir viltus trāpījums — "atlikusī nauda"; to trepēs neizmanto.)

**Teksta meklēšanas papildinājums — vaicājums nenoķer** (3 uzd.)

* LV.AMO.2017.6.5
* LV.VOL.2016.9.4
* LV.VOL.2019.9.3
