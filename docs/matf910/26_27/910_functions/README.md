# Funkcijas, to īpašības un funkcionālvienādojumi

**Tvērums.** Funkciju nosaka ne tikai formula: jāzina arī, kādus argumentus
tā pieņem un kādas vērtības tā var iegūt. Aplūkojam funkcijas reālos un
veselos skaitļos, kā arī attēlojumus starp galīgām kopām. Atlasei ir trīs
galvenie jautājumi:

1. Ko par funkciju var secināt no tās īpašībām: monotonitātes, periodiskuma,
   pāra vai nepāra simetrijas, injektivitātes vai sirjektivitātes?
2. Kā noteikt visas funkcijas, kas apmierina doto sakarību? Piemēram, ko
   vienādība $f(2x)=f(x)$ kopā ar nepārtrauktību pasaka par $f$?
3. Vai funkcijas ieviešana palīdz atrisināt uzdevumu, kura nosacījumā tā nav
   pieminēta? Piemēram, virkņu skaitu var apzīmēt ar $f(n)$ un iegūt
   sakarību starp $f(n+2)$, $f(n+1)$ un $f(n)$.

**Citu tematu robeža.** Taisnes slīpuma noteikšana, parabolas virsotnes
atrašana un konkrētas trigonometriskas, pakāpes, eksponentfunkcijas vai
logaritmiskas funkcijas aprēķini nav atlases mērķis. Turpretī jautājums,
vai dotu funkciju var izteikt kā lineāras un **periodiskas** funkcijas
summu, šeit iederas: periodiskā funkcija nav iepriekš dota ar formulu.

## SPARQL vaicājums

[Pilnais vaicājums](./problems.rq) atgriež pa vienai rindai katram uzdevuma
ID. Tas meklē gan nosacījumā (`problemText`), gan **katrā** piesaistītajā
atrisinājumā (`problemSolution` → `solutionText`). Nav vajadzīgas tēmu
birkas, un nav ierobežojumu pēc klases, gada, olimpiādes vai valodas.

Vaicājums meklē latviešu vārdu celmus (piem., `funkcij`, `attēlojum`,
`injek`), angļu terminus un matemātisku pierakstu, piemēram, $f(n)$,
$f\colon A\to B$ un $g(g(x))$. Vispārīgu trāpījumu, piemēram, vārdu
“funkcija”, neieskaita, ja tekstā vai uzdevuma nosacījumā atpazīta atsevišķa
funkciju saime. Savukārt tieša norāde uz funkcionālvienādojumu, kompozīciju
vai periodisku funkciju var saglabāt jauktu uzdevumu. Ar vārdu “periods” vien
nepietiek: periodiska ciparu virkne vēl nav uzdevums par funkcijām.

**Palaišana.** No `workspace` mapes PowerShell vidē ar `pyoxigraph` un
iestatītu `OXIGRAPH_DB_PATH`:

```powershell
python .\nms-courses\scripts\select_problems.py .\nms-courses\docs\matf910\26_27\910_functions\problems.rq
```

Ja krātuve nav aktuāla, var izmantot atsevišķu jaunu krātuvi, neaizstājot
koplietoto. Pirms vaicājuma izpilda šīs komandas tajā pašā PowerShell sesijā
(sk. arī [administrēšanas rokasgrāmatu](../../../../../eliozo-setup/ADMIN-GUIDE.md)):

```powershell
$env:OXIGRAPH_DB_PATH = Join-Path $env:TEMP ("eliozo-functions-" + [guid]::NewGuid())
python .\worksheet-generation-with-llms\scripts\eliozo_client.py ingest-rdf $env:OXIGRAPH_DB_PATH .\worksheet-generation-with-llms\scripts\setup\rdf_problems
```

## Atlases rezultāts

Pārbaudot visus 192 `rdf_problems` Turtle failus (6671 unikāls uzdevuma ID),
vaicājums atgrieza **153 kandidātus**. Abas skaitliskās kolonnas norāda,
kurā avotā atrasta pazīme, nevis uzdevuma grūtību vai atbilstības pakāpi.

| `nosacijums` | `atrisinajums` | Uzdevumu skaits |
|---:|---:|---:|
| 1 | 0 | 28 |
| 0 | 1 | 48 |
| 1 | 1 | 77 |

**Ar kuriem uzdevumiem sākt:**

| Uzdevuma ID | Kāpēc tas ir atlasē |
|---|---|
| `LV.AMO.1986.9.1` | Nepārtraukta funkcija apmierina $f(2x)=f(x)$. |
| `LV.NOL.1983.9.2` | Funkcionālvienādojumā dota sākumvērtība $f(1)=1$. |
| `LV.AMO.1992.10.4` | Jāatrod visas monotoni augošās funkcijas ar doto kompozīcijas īpašību. |
| `LV.AMO.2005.10.4` | Gan definīcijas apgabals, gan vērtību apgabals ir galīga kopa. |
| `LV.TST.1984.10.5` | Stingri augoša funkcija ar naturāliem argumentiem un vērtībām. |
| `LV.AMO.1974.11.3` | Lineāras un periodiskas funkcijas summa: apzināti saglabāts jaukts uzdevums. |
| `LV.VOL.1987.9.4` | Par funkcijām runā tikai atrisinājumā: identitāti pierāda, pārveidojot grafikus. |
| `LV.VOL.2003.11.4` | Tikai atrisinājumā ieviesta skaitīšanas funkcija $f(n)$. |

Pilnu, pēc ID sakārtotu sarakstu izdrukā vaicājums. Tā ir kandidātu atlase,
nevis visu 153 uzdevumu didaktisks vērtējums: funkcijas pieraksts var būt
palīgapzīmējums, un vārdos neizteiktu attēlojumu vai netipisku formulas
pierakstu meklēšana var nepamanīt.
