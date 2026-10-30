---
layout: default
title: "Svēršanas uzdevumi, sākot ar 9.klasi"
permalink: /matf910/26_27/910AMO_PREPARATION/910_weighing_problems/
---
# AMO gatavošanās. Svēršanas uzdevumi, sākot ar 9.klasi

Svēršanas, lēmumu koki un procedūru apraksti.

* **Uzdevumu lapa:** {% include doc_links.html url="/matf910/26_27/910AMO_PREPARATION/910_weighing_problems/problems/" %}
* **1.nodarbības materiāls:** {% include doc_links.html url="/matf910/26_27/910AMO_PREPARATION/910_weighing_problems/class1/" %}
* **2.nodarbības materiāls:** {% include doc_links.html url="/matf910/26_27/910AMO_PREPARATION/910_weighing_problems/class2/" %}
{: .small}

Šis fails nosaka tematisku robežu, pārejot no 7.-8.klašu svēršanas uzdevumiem uz
konceptuāli grūtākiem uzdevumiem, ko mācīt, sākot ar 9.klasi.
Robežu nosakām, balstoties uz NMS materiāliem par svēršanu - sk. 
[NMS Teorijas materiāli](https://www.nms.lu.lv/arhivs-un-materali/materiali/teorijas-materiali/) - 
sk. 2019.g. un 2026.g. gatavošanās materiālu. 


## Tematiskā robeža

**Galvenā atšķirība.** Līdz 8.klasei skolēns veido *konkrētu procedūru*, un svari dod
tikai vienu no trim iznākumiem. Sākot ar 9.klasi, skolēnam jādarbojas ar *masām kā
skaitļiem* vai jāspriež par *visām iespējamām procedūrām* vienlaikus.

| Pazīme | Temats | Piemērs materiālos | Klases |
| :--- | :--- | :--- | :--- |
| Iznākumu šķirošana, grupas, īsts objekts | `WeighingProcedures` un tā temati | 2026: 1.-4.; 2019: 2., 3., 6. | 7.-8. |
| Jānoskaidro mazāk, nekā šķiet | `WeighingReducedGoal` | 2019: 4., 7. | 7.-8. |
| Skaitīšanas novērtējums vienam gadījumam | `WeighingInformationBound` | 2026: 1., 4. | 7.-8. |
| Dalīšana trijās vai divās daļās ar dotu svēršanu skaitu | `WeighingInformationBound`, `OtherSearchProblems` | 2019: 3., 5. | 7.-8. |
| Vieglākais un smagākais | `TournamentMinAndMax` | 2019: 1. | 7.-8. |
| Jāpārbauda, vai uzraksts ir pareizs, vai jāpierāda zināms sadalījums | `WeighingLabelledMasses` (uzraksti) | 2026: 5. | 7.-8. |
| Svari rāda skaitli | `WeighingWithNumericReadout` | 2019: 9. | no 9. |
| Jānoskaidro, kurai bumbai kura no zināmajām masām | `WeighingLabelledMasses` (bez uzrakstiem) | 2019: 10., 11. | no 9. |
| Līdzsvars ir vienādība, kas jāpierāda vai jākonstruē | `WeighingBalanceEquations` | 2026: 9., 10. | no 9. |
| Neviena stratēģija nesasniedz mērķi | `WeighingIndistinguishableStates` | 2026: 7. | no 9. |
| Atrisinājumā vajadzīgas divnieka vai trijnieka pakāpes | pazīme atrisinājuma tekstā | - | no 9. |
| Otrais vai trešais smagākais | `TournamentWithTopTwo`, `TournamentWithTopThree` | 2019: 8.; 2026: 6. | no 9. |

Skolas temati robežu parasti neietekmē; izņēmums ir eksponentnevienādības, tāpēc
pakāpes ir atsevišķa pazīme. Pats `WeighingInformationBound` temats robežu nenosaka: abos
materiālos $3^k$ ideja un vienkārša skaitīšana parādās jau pamatdaļā, un arhīvā tas
pārsvarā apzīmē konstruktīvus uzdevumus.


## SPARQL vaicājums

Vaicājums neizmanto `eliozo:problemGrade` vai citas pazīmes, kas norāda vēsturisko klasi.
Tas balstās uz tematiem, uzdevuma tekstu ("uzraksts") un atrisinājuma tekstu (pakāpes).
Datu atjaunošana ir aprakstīta failā [`index.md`](index.md), sadaļā "SPARQL vaicājums
(temati)".

```sparql
PREFIX eliozo: <http://www.dudajevagatve.lv/eliozo#>
PREFIX skos:   <http://www.w3.org/2004/02/skos/core#>

SELECT DISTINCT ?problemID ?section ?subsection
WHERE {
  ?p eliozo:problemID ?problemID .
  # Gandrīz identiskos atkārtojumus neņemam; paliek tikai "master" uzdevums
  FILTER NOT EXISTS { ?p eliozo:sameAs ?master }
  {
    # (A) Masas kā skaitļi: rādījums, zināmu masu piekārtošana, līdzsvars kā vienādojums
    ?p eliozo:topic ?topic .
    ?topic skos:broader eliozo:WeighingNumericMasses ;
           eliozo:topicName ?subsection ;
           eliozo:topicNumber ?subNumber .
    eliozo:WeighingNumericMasses eliozo:topicName ?section ;
                                 eliozo:topicNumber ?secNumber .
    # "Viens uzraksts ir nepareizs" paliek 7.-8.klasei: tur tikai pārbauda hipotēzes
    FILTER (?topic != eliozo:WeighingLabelledMasses
            || NOT EXISTS { ?p eliozo:problemText ?text .
                            FILTER (CONTAINS(?text, "uzraks")) })
  }
  UNION
  {
    # (B) Pierādījums, ka neviena svēršanu stratēģija nesasniedz mērķi
    ?p eliozo:topic eliozo:WeighingIndistinguishableStates .
    eliozo:WeighingIndistinguishableStates eliozo:topicName ?subsection ;
                                           eliozo:topicNumber ?subNumber .
    eliozo:WeighingInformationAnalysis eliozo:topicName ?section ;
                                       eliozo:topicNumber ?secNumber .
  }
  UNION
  {
    # (C) Atrisinājums tiešām izmanto divnieka vai trijnieka pakāpes
    ?p eliozo:topic ?anyTopic ;
       eliozo:problemSolution/eliozo:solutionText ?solution .
    ?anyTopic skos:broader* eliozo:WeighingProblems .
    eliozo:WeighingInformationAnalysis eliozo:topicName ?section ;
                                       eliozo:topicNumber ?secNumber .
    FILTER (CONTAINS(?solution, "2^") || CONTAINS(?solution, "3^"))
    BIND ("Spriedumi ar pakāpēm" AS ?subsection)
    BIND ("2.5.4.2.9" AS ?subNumber)
  }
  UNION
  {
    # (D) Turnīri ar otro vai trešo vietu (šobrīd arhīvā tādu nav)
    VALUES ?topic { eliozo:TournamentWithTopTwo eliozo:TournamentWithTopThree }
    ?p eliozo:topic ?topic .
    ?topic eliozo:topicName ?subsection ;
           eliozo:topicNumber ?subNumber .
    eliozo:RangingTournaments eliozo:topicName ?section ;
                              eliozo:topicNumber ?secNumber .
  }
}
ORDER BY ?secNumber ?subNumber ?problemID
```

Filtrs ar `eliozo:sameAs` izslēdz atkārtojumus: `LV.AMO.2005.6.3`, `LV.AMO.2006.6.2`
(kopijas no `LV.AMO.2003.6.5`) un `LV.VOL.2023.10.2` (kopija no `LV.VOL.2023.9.2`).


## Atlasītie uzdevumu ID

Vaicājums atgriež $15$ rindas: $13$ dažādus uzdevumus.
`LV.AMO.2008.11.5` parādās trīs apakšsadaļās. Temati `TournamentWithTopTwo` un
`TournamentWithTopThree` rezultātu nedod, jo arhīvā šādu uzdevumu nav.

### Svēršanas informācijas analīze

#### Neatšķiramas situācijas

* LV.AMO.2008.11.5
* LV.AMO.2015.7.5
* LV.AMO.2017.11.4
* LV.VOL.2011.9.4

#### Spriedumi ar pakāpēm

* LV.AMO.2008.11.5

### Masas kā skaitļi svēršanā

#### Objekti ar zināmām masām

* LV.AMO.2017.8.4

#### Svari ar skaitlisku rādījumu

* LV.AMO.2003.6.5
* LV.AMO.2006.12.4
* LV.AMO.2008.11.5
* LV.AMO.2016.12.5
* LV.VOL.2020.10.5

#### Līdzsvars kā vienādojums

* LV.NOL.2009.6.5
* LV.NOL.2009.8.4
* LV.NOL.2026.12.4
* LV.VOL.2023.9.2


## Robežgadījumi

Šie uzdevumi rāda, kur pazīmes nav pietiekamas un vajadzīgs skolotāja lēmums.

* **`LV.AMO.2015.7.5` ir arī 7.-8.klases nodarbībā.** Vaicājums to atlasa, jo tas prasa
  pierādīt, ka svari principā nevar pateikt atbildi. Failā `index.md` tas ir 2.nodarbības
  piemērs 2.3. Tas der kā izaicinājums, bet pēc šīs robežas nav pamatmateriāls.
* **`LV.NOL.2019.9.2` netiek atlasīts, lai gan tam ir līdzība ar 2026. gada 8. piemēru.**
  Abos ir iespējamo gadījumu struktūra (pa pāriem vai krāsām), bet šai pazīmei nav temata.
  To pašu 7.-8.klases tematu kombināciju izmanto `LV.VOL.2025.9.4`, kas atbilst 2026. gada
  4. piemēram pamatdaļā.
* **`LV.NOL.2006.10.5` un `LV.VOL.2004.10.5` netiek atlasīti.** Abi ir veidoti vecākajām
  klasēm, tomēr to ideja ir atskaites pāris un secīga salīdzināšana. Grūtāks ir galvenokārt
  lielais objektu skaits, nevis jēdziens, un šīm pazīmēm atbilst pamatdaļa.
* **`LV.AMO.2003.6.5` ir atlasīts, lai gan rādījums nav sarežģīts.** Tam atrisinājumā
  pietiek ar gadījumu šķirošanu un paritāti. Materiālos rādījums ir vecāko klašu daļā, tāpēc
  vaicājums to neatšķir no pārējiem.
* **`LV.AMO.2007.5.4`, `LV.NOL.2025.5.5`, `LV.NOL.2025.6.5` netiek atlasīti.** Šie ir
  "viens uzraksts ir nepareizs" uzdevumi. Filtrs atšķir tos pēc vārda "uzraksts" tekstā,
  tāpēc nākotnē uzdevums ar citu formulējumu var nokļūt nepareizajā pusē.
* **`LV.NOL.2009.6.5` ir atlasīts, lai gan tajā ir arī meklēšana.** Tā atrisinājumam vajag
  skaitlisku spriedumu par divu masu monētām ($100$ g un $101$ g) un pretrunu.
* **Uzdevumi bez svariem netiek atlasīti.** `OtherSearchProblems` un
  `ProblemsWithHiddenInformation` neprasa svēršanu, tāpēc šajā sarakstā nav tādu uzdevumu kā
  `LV.AMO.2016.9.5` un `LV.NOL.2005.8.3`.
* **Neviens uzdevums neprasa $3^k \geq N$ pierādījumu vispārīgā veidā.** Pakāpes pazīme
  šobrīd atrod tikai `LV.AMO.2008.11.5`, kur tās ir pašās masās. `LV.NOL.2019.8.2` paliek
  7.-8.klasē, jo tā atrisinājums ir konstrukcija un nevienādību neizmanto.
