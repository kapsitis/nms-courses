Svēršanas uzdevumi matemātikas olimpiādēs parasti prasa noskaidrot atbildi uz 
kādu jautājumu, izmantojot iespējami maz svēršanu uz sviras svariem bez atsvariem. 
Tie mēdz izmantot vairākus tipiskus spriedumu veidus: 
* Daži no tiem balstīti uz entropiju un informācijas teoriju (cik daudz informācijas rodas 1 svēršanā), 
* Daži mēģina heiristiski sākt ar "sliktākā" jeb "neizdevīgākā" svēršanas rezultāta apskatīšanu, 
* Daži izmanto rūpīgu gadījumu šķirošanu un analīzi, 
* Daži izmanto iespēju grupēt objektus ar vienādu svaru, citos uzdevumos ir jēga tikai svērt 1 pret 1. 
* Daži izmanto uzdevuma nosacījumos sniegtās informācijas īpatnības vai arī atbildamo jautājumu, 
lai atrastu loģiski īsāko salīdzināšanu virkni vai veidotu spriedumu no pretējā. 

Dažādi spriedumu veidi apkopoti olimpiāžu tematos - sk. 
`worksheet-generation-with-llms\scripts\setup\resources\skos-topics.csv`
(šajā tabulā pievērsiet uzmanību rindiņām, kurām Label ir "Weighing.*".)

Failā `nms-courses\docs\matf78\26_27\78AMO_PREPARATION\78_weighing_problems\index.md` 
(zem virsraksta "### Atlasītie uzdevumu ID") ir atrasti olimpiāžu uzdevumi - aptuveni 51, 
kas ir par svēršanu. Pilnus uzdevumu tekstus var atrast `
direktorijā `.\math\problembase\` - dažādās apakšdirektorijās "LV.AMO", "LV.NOL", "LV.VOL" 
(failos index_lv.md). 

Izmantojot šo informāciju, lūdzu izveidot teorijas materiālu, kuru ievietot 
failā `nms-courses\docs\matf78\26_27\78AMO_PREPARATION\78_weighing_problems\index.md`
sadaļā "## Teorija" - kurā būtu izstāstīti daži pamatrezultāti par monētu svēršanu 
ar īsiem piemēriem. Teorijas mērķis - precizēt to, kā tiek klasificēti svēršanas 
uzdevumi (kādas tieši priekšzināšanas vai iemaņas katram no tiem nepieciešamas). 
Katram teorijas tematam var izvēlēties kādu "Label". 
Var izmantot tos label, kuri jau ir "skos-topics.csv" - WeighingProblems 
(augšējā līmeņa temats), WeighingComparisonsToCases, WeighingConclusionsByContradiction, 
WeighingToFindAuthenticObject, WeighingAmongGroups (un varbūt citus, kuri jau ir skos-topics.csv),  
un arī piedāvāt savus. 
Ja ir teorijas temati, kuri nav specifiski par svēršanu, bet bieži nepieciešami, 
teorijas materiālā var īsumā atgādināt arī tos.

Zemāk seko teorijas sadaļas pirmais uzmetums (varat to pamainīt atbilstoši saviem ieskatiem, 
piedāvāt citu tematu taksonomiju, vai papildināt esošo; arī pielabot dotos piemērus
un piedāvāt citus). 

```
## Teorija

Svēršanas uzdevumos mēdz būt izmantojami šādi spriešanas paņēmieni:


## 1. Trīs iespējamie svēršanas rezultāti (Label = WeighingComparisonsToCases)

Katras svēršanas rezultāts var būt viens no trim: līdzsvars, kreisais kauss ir smagāks (zemāks) vai labais kauss ir smagāks (zemāks). Risinot uzdevumu, jāizmanto informācija, ko dod katrs no šiem rezultātiem.

> *Piemērs.* Dotas 3 monētas, no kurām viena ir vieglāka par pārējām. Nosveram vienu monētu pret otru.
>
> *Novērojums.* Ja svari ir līdzsvarā, tad vieglāka ir trešā monēta. Ja svari nav līdzsvarā, tad vieglāka ir monēta uz augstākā kausa.

## 2. Līdzsvara izmantošana (Label = WeighingConclusionsByContradiction)

Līdzsvars bieži ļauj uzreiz izslēgt vairākus no iespējamiem atšķirīgajiem objektiem. Ja uz abiem kausiem atrodas vienāds skaits objektu, kuriem vajadzētu būt vienādas masas, un svari atrodas līdzsvarā, tad atšķirīgais objekts neatrodas uz neviena no šiem kausiem.

> *Piemērs.* Dotas 9 monētas, no kurām viena ir vieglāka par pārējām. Trīs monētas nosveram pret trim citām, un svari ir līdzsvarā.
>
> *Novērojums.* Tātad vieglākā monēta noteikti ir starp tām monētām, kuras netika svērtas.

## 3. Noteikti īstā objekta atrašana (Label = WeighingToFindAuthenticObject)

Dažos uzdevumos ir izdevīgi vispirms atrast objektu, par kuru noteikti zināms, ka tas nav atšķirīgais. Šādu objektu pēc tam var izmantot kā atskaiti citās svēršanās.

> *Piemērs.* Dotas 4 monētas, no kurām viena ir viltota, bet nav zināms, vai tā ir smagāka vai vieglāka par pārējām. Nosauksim tās par \(A, B, C, D\). Nosveram monētu \(A\) pret monētu \(B\).
>
> *Novērojums.* Ja svari ir līdzsvarā, tad gan \(A\), gan \(B\) ir īstas. Ja svari nav līdzsvarā, tad monētas \(C\) un \(D\) noteikti ir īstas. Tātad ar vienu svēršanu varam iegūt monētu, par kuru noteikti zinām, ka tā ir īsta.

## 4. Objektu grupu salīdzināšana (Label = WeighingAmongGroups)

Ne vienmēr jānosver objekti pa vienam. Dažkārt izdevīgāk ir salīdzināt uzreiz divas vai vairākas objektu grupas.

> *Piemērs.* Dotas 6 monētas, nosauksim tās par \(A, B, C, D, E, F\), no kurām viena ir vieglāka par pārējām. Nosveram monētas \(A + B\) pret \(C + D\).
>
> *Novērojums.* Ja svari ir līdzsvarā, vieglākā monēta ir starp \(E\) un \(F\). Ja svari nav līdzsvarā, vieglākā monēta atrodas uz augstākā kausa. Tādējādi viena svēršana ļauj sadalīt visas sešas iespējamās monētas divās vai trīs mazākās grupās.
```