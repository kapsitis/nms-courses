## Kopīgais vaicājums

**SPARQL vaicājums, izmantojot jaunos tematus:** 

```sparql
PREFIX eliozo: <http://www.dudajevagatve.lv/eliozo#>
PREFIX skos:   <http://www.w3.org/2004/02/skos/core#>

SELECT DISTINCT ?problemID ?section ?subsection
WHERE {
  ?p eliozo:problemID ?problemID ;
     eliozo:topic ?topic .
  ?topic eliozo:topicNumber ?topicNumber .
  {
    # Temati zem trim grupām: grupa ir sadaļa, temats ir apakšsadaļa
    ?topic skos:broader ?group ;
           eliozo:topicName ?subsection .
    ?group skos:broader eliozo:WeighingProblems ;
           eliozo:topicName ?section ;
           eliozo:topicNumber ?sectionNumber .
  }
  UNION
  {
    # Sakne, grupas un radniecīgie meklēšanas temati: sadaļa bez apakšsadaļām
    VALUES ?topic {
      eliozo:WeighingProblems
      eliozo:WeighingProcedures
      eliozo:WeighingInformationAnalysis
      eliozo:WeighingNumericMasses
      eliozo:OtherSearchProblems
      eliozo:ProblemsWithHiddenInformation
    }
    ?topic eliozo:topicName ?section ;
           eliozo:topicNumber ?sectionNumber .
  }
}
ORDER BY ?sectionNumber ?topicNumber ?problemID
```

Vaicājums ir veidots paplašinātajai meklēšanai: tā parāda `?problemID` vērtības un
sagrupē tās pēc `?section` un `?subsection`, saglabājot `ORDER BY` secību. Sadaļas
ir sakārtotas pēc tematu numuriem (`topicNumber`), nevis pēc alfabēta.

`WeighingProblems` ir `skos-topics.csv` koka sakne, bet `OtherSearchProblems` un
`ProblemsWithHiddenInformation` ir atsevišķi temati ārpus tā, tāpēc tie ir norādīti
sarakstā `VALUES`. Uzdevums ar vairākiem tematiem parādās zem katra no tiem.

Paplašinātā meklēšana rāda ne vairāk kā $100$ rindas (noklusējums ir $20$), bet šis
vaicājums atgriež $128$. Pilnu rezultātu dod tieši `pyoxigraph`
(`Store.read_only(...).query(...)`); tā iegūts arī zemāk esošais saraksts.

### Atlasītie uzdevumu ID (izmantojot tematisko SPARQL)

Vaicājums atgriež $128$ rindas: $51$ dažādus uzdevumus, no kuriem daudzi ir vairākās sadaļās.

#### Svēršanas uzdevumi

* LV.NOL.2016.6.4
* LV.NOL.2019.5.2

#### Svēršanas procedūras veidošana

##### Svēršanas iznākumu šķirošana

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.5.2
* LV.AMO.2007.5.4
* LV.AMO.2015.5.5
* LV.AMO.2017.8.4
* LV.NOL.2005.7.5
* LV.NOL.2006.10.5
* LV.NOL.2006.7.2
* LV.NOL.2007.10.1
* LV.NOL.2012.11.5
* LV.NOL.2013.11.3
* LV.NOL.2015.7.5
* LV.NOL.2016.7.4
* LV.NOL.2019.10.2
* LV.NOL.2019.6.2
* LV.NOL.2019.7.2
* LV.NOL.2019.8.2
* LV.NOL.2019.9.2
* LV.NOL.2020.8.5
* LV.NOL.2025.5.5
* LV.NOL.2025.6.5
* LV.SOL.2020.9.3
* LV.VOL.2004.10.5
* LV.VOL.2025.11.1
* LV.VOL.2025.9.4

##### Svēršanas secinājumi no pretējā

* LV.NOL.2009.6.5
* LV.NOL.2019.9.2
* LV.NOL.2020.8.5
* LV.VOL.2025.11.1
* LV.VOL.2025.9.4
* LV.VOL.2026.5.4

##### Objektu grupu svēršana

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.5.2
* LV.AMO.2015.5.5
* LV.NOL.2005.7.5
* LV.NOL.2006.10.5
* LV.NOL.2006.7.2
* LV.NOL.2007.10.1
* LV.NOL.2009.6.5
* LV.NOL.2012.11.5
* LV.NOL.2013.11.3
* LV.NOL.2015.7.5
* LV.NOL.2016.7.4
* LV.NOL.2019.10.2
* LV.NOL.2019.6.2
* LV.NOL.2019.7.2
* LV.NOL.2019.8.2
* LV.NOL.2019.9.2
* LV.NOL.2020.8.5
* LV.SOL.2020.9.3
* LV.VOL.2004.10.5
* LV.VOL.2025.11.1
* LV.VOL.2025.9.4

##### Īsta objekta atrašana un izmantošana

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.12.4
* LV.AMO.2006.5.2
* LV.AMO.2016.12.5
* LV.NOL.2006.10.5
* LV.NOL.2007.10.1
* LV.NOL.2015.7.5
* LV.NOL.2016.7.4
* LV.NOL.2019.7.2
* LV.SOL.2020.9.3
* LV.VOL.2004.10.5
* LV.VOL.2026.5.4

#### Svēršanas informācijas analīze

##### Svēršana ar vājāku mērķi

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.5.2
* LV.NOL.2005.7.5
* LV.NOL.2006.10.5
* LV.NOL.2006.7.2
* LV.NOL.2007.10.1
* LV.NOL.2012.11.5
* LV.NOL.2013.11.3
* LV.NOL.2016.7.4
* LV.NOL.2019.10.2
* LV.NOL.2019.7.2
* LV.NOL.2020.8.5
* LV.SOL.2020.9.3
* LV.VOL.2004.10.5
* LV.VOL.2026.5.4

##### Svēršanu skaita novērtējums

* LV.AMO.2003.5.2
* LV.AMO.2005.5.2
* LV.AMO.2006.5.2
* LV.AMO.2015.5.5
* LV.NOL.2019.6.2
* LV.NOL.2019.8.2

##### Neatšķiramas situācijas

* LV.AMO.2008.11.5
* LV.AMO.2015.7.5
* LV.AMO.2017.11.4
* LV.VOL.2011.9.4

#### Masas kā skaitļi svēršanā

##### Objekti ar zināmām masām

* LV.AMO.2007.5.4
* LV.AMO.2017.8.4
* LV.NOL.2025.5.5
* LV.NOL.2025.6.5

##### Svari ar skaitlisku rādījumu

* LV.AMO.2003.6.5
* LV.AMO.2005.6.3
* LV.AMO.2006.12.4
* LV.AMO.2006.6.2
* LV.AMO.2008.11.5
* LV.AMO.2016.12.5
* LV.VOL.2020.10.5

##### Līdzsvars kā vienādojums

* LV.NOL.2009.6.5
* LV.NOL.2009.8.4
* LV.NOL.2026.12.4
* LV.VOL.2023.10.2
* LV.VOL.2023.9.2

#### Citi meklēšanas uzdevumi

* LV.AMO.2008.6.5
* LV.AMO.2013.8.5
* LV.AMO.2016.9.5
* LV.NOL.2005.8.3
* LV.NOL.2007.7.5
* LV.NOL.2012.6.5
* LV.NOL.2022.6.5

#### Uzdevumi ar apslēptu informāciju

* LV.AMO.2008.6.5
* LV.AMO.2013.8.5
* LV.AMO.2015.7.5
* LV.AMO.2016.9.5
* LV.AMO.2017.8.4
* LV.NOL.2005.8.3
* LV.NOL.2007.7.5
* LV.NOL.2012.6.5
* LV.NOL.2022.6.5
