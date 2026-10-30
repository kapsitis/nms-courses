---
layout: default
title: "9.AMO.B. Svēršanas uzdevumi: Ko svari nevar pateikt"
permalink: /matf910/26_27/910AMO_PREPARATION/910_weighing_problems/class2/

docx_header: "9.AMO.B. Svēršanas uzdevumi: Ko svari nevar pateikt"
docx_footer: "ĀVĢ 9.-10.klašu matemātikas fakultatīvs"
docx_font: "Calibri"
docx_fontsize: 10
docx_heading_font: "Calibri Light"
docx_heading_color: "2F5496"
docx_heading1_size: 14
geometry: "a4paper, top=2.54cm, bottom=2.54cm, left=2.54cm, right=2.54cm"
---

# 9.AMO.B. Svēršanas uzdevumi: Ko svari nevar pateikt

> Kā pamatot apgalvojumu par **visām** iespējamām svēršanu procedūrām, nevis tikai par vienu?

<!--
90 minūtes: 30 min metodes un īsie piemēri, 50 min uzdevumi, 10 min kopsavilkums.
Temati: WeighingIndistinguishableStates, WeighingInformationBound, WeighingWithNumericReadout.
-->

**1. Visas atļautās svēršanas.** Ja atļauto svēršanu ir maz, var izskatīt tās visas un
saskaitīt, cik reižu katrs objekts vai pāris ir bijis uz smagākā kausa.

* *Piemērs:* no $4$ objektiem pa diviem katrā kausā var izveidot tikai $3$ svēršanas, bet no
  $5$ objektiem - $15$ svēršanas.

**2. Neatšķiramas situācijas.** Lai pierādītu "nav iespējams", atrodi divas dažādas
situācijas, kurās **katra** atļautā svēršana dod to pašu rezultātu.

* *Piemērs:* ja objekti $a$ un $b$ vienmēr atrodas uz viena kausa, tad neviena svēršana tos
  neatšķirs.

**3. Novērtējums katrai stratēģijai.** Saskaiti iespējamās situācijas un parādi, ka jebkura
pirmā svēršana atstāj zaru, kurā to ir pārāk daudz.

* *Piemērs:* $13$ monētām ar nezināmu virzienu ir $26$ situācijas. Sverot $4$ pret $4$, līdzsvars
  atstāj $10$ situācijas; sverot $5$ pret $5$, nevienādība arī atstāj $10$. Citi dalījumi ir vēl sliktāki,
  bet ar $2$ svēršanām var atšķirt tikai $3^2=9$ situācijas.

**4. Turnīrs otrajai vietai.** Otrais smagākais var būt tikai tas, kurš tieši zaudēja
smagākajam.

* *Piemērs:* no $16$ akmeņiem smagāko atrod $15$ svēršanās, un tas uzvar $4$ akmeņus. Starp
  tiem otro atrod vēl $3$ svēršanās.

**5. Atļautie stāvokļi.** Ja nosacījumi ierobežo situācijas, izraksti tikai tās, kas
ir iespējamas, un izvēlies svēršanu, kas šo sarakstu dala vienmērīgi.

* *Piemērs:* $6$ monētas ir $3$ kaudzītēs pa divām ar vienādu masu, un $3$ monētas ir viltotas. Tad katrā
  kaudzītē ir tieši viena viltota, un ir tikai $2^3=8$ stāvokļi.

**6. Pakāpes un vienozīmīga izteikšana.** Skaitļa $3$ pakāpju kombinācijas ar koeficientiem
$-1, 0, 1$ ir dažādas, tāpēc viens rādījums var pateikt, kura monēta uz kura kausa atrodas.

* *Piemērs:* $5=9-3-1$ ir vienīgais veids, kā izteikt $5$ ar masām $1, 3, 9$.


---

## LV.NOL.2019.9.2

Dotas divas melnas, divas sarkanas un divas zaļas lodītes. Vienas lodītes masa ir
$99~\mathrm{g}$, bet tādas pašas krāsas otras lodītes masa ir $101~\mathrm{g}$. Pārējās četras
lodītes katra sver $100~\mathrm{g}$. Kā, lietojot sviras svarus bez atsvariem, ar divām
svēršanām atrast vieglāko lodīti?

* *Saprašana:* Cik pavisam ir iespējamo stāvokļu, ja zināms, ka abas īpašās lodītes ir vienā krāsā?
* *Izpēte:* Sver vienu sarkano pret vienu melno. Ko nozīmē līdzsvars, un kādi stāvokļi paliek,
  ja svari nosveras?

<!--
Sarkanā pret melno. Līdzsvars: īpašās ir zaļās, salīdzina tās.
Sarkanā smagāka: vieglākā ir vai nu melnā no svariem, vai otra sarkanā; salīdzina šīs abas.
-->


## LV.VOL.2011.9.4

Doti četri atsvari, kuru masas ir savā starpā atšķirīgas. Šie atsvari visos iespējamos
veidos tika sadalīti pāros, un katrā gadījumā uz sviras svariem tika salīdzinātas abu pāru
masas. Vai, zinot visu šo svēršanu rezultātus (nevienā svēršanā svaru kausi nebija
līdzsvarā), iespējams noteikt: **(A)** vienu atsvaru, kurš ir **vai nu** vissmagākais,
**vai** visvieglākais; **(B)** **gan** vissmagāko, **gan** visvieglāko atsvaru? (Svari
nerāda masu starpību, bet ļauj tikai noteikt, uz kura kausa ir lielāks smagums.)

* *Izpēte:* Pieņem, ka $x>y>z>t$. Kuru svēršanu rezultāts ir noteikts, un kuras svēršanas
  rezultāts ir atkarīgs no konkrētām masām?
* *Pārformulēšana:* Saskaiti katram atsvaram, cik reižu tas bijis uz smagākā kausa.

<!--
(A) jā: atsvars, kas visas 3 reizes bija uz smagākā vai visas 3 reizes uz vieglākā kausa.
(B) nē: pārējiem trim atsvariem rezultāti ir vienādi (1 un 2 reizes).
-->


## LV.AMO.2015.7.5

Uz galda stāv četras pēc izskata vienādas bumbiņas, to masas attiecīgi ir $10, 11, 12$ un
$13$ grami. Vai ar dažām svēršanām uz sviru svariem bez atsvariem, kur katrā kausā drīkst
ielikt tieši divas bumbiņas, iespējams **(A)** atrast visvieglāko un vissmagāko bumbiņu;
**(B)** noteikt katras bumbiņas masu?

* *Saprašana:* Svēršanu skaits nav ierobežots, tātad vari izdarīt visas. Cik to ir?
* *Pārformulēšana:* Izraksti visu svēršanu rezultātus. Vai ir divas bumbiņas, kuras
  apmainot neviens rezultāts nemainās?

<!--
(A) jā, (B) nē. 10+13=11+12, tāpēc 11 un 12 nevar atšķirt.
-->


## LV.AMO.2017.8.4

Doti pieci pēc izskata vienādi atsvari. Katra atsvara masa izsakāma veselā skaitā gramu,
turklāt šie skaitļi ir pēc kārtas esoši naturāli skaitļi. Atsvaru masu salīdzināšanai
atļauts izmantot sviru svarus, kur katrā svaru kausā drīkst likt tieši divus atsvarus. Vai
iespējams **(A)** noteikt visvieglāko un vissmagāko no atsvariem; **(B)** sarindot visus
atsvarus pēc kārtas no smagākā līdz vieglākajam? *Piezīme.* Ar sviru svariem nevar noteikt,
tieši par cik gramiem viens svaru kauss ir smagāks nekā otrs.

* *Pārformulēšana:* Apzīmē masas ar $x-2, x-1, x, x+1, x+2$. Katru pāri salīdzini ar visiem
  pārējiem pāriem un pieraksti uzvaras, neizšķirtus un zaudējumus.
* *Atskats:* Kuriem pāriem ir rezultāts $3/0/0$, un kuriem $0/0/3$? Kas ir kopīgs šiem pāriem?

<!--
Var abos gadījumos. Pāriem 3/0/0 kopīgais ir smagākais, pāriem 0/0/3 kopīgais ir vieglākais;
atsvars, kas ir abos sarakstos, ir vidējais; no tā nosaka otro un ceturto.
-->


## LV.AMO.2017.11.4

Doti pieci pēc izskata vienādi atsvari, bet ar dažādām masām. Doti arī tādi sviras svari,
kuru katrā kausā drīkst likt tieši divus atsvarus. Vai ar patvaļīgi daudzām svēršanām vienmēr
iespējams noteikt, kurš atsvars ir vissmagākais?

* *Pārformulēšana:* "Vienmēr" nozīmē, ka pretpiemēram pietiek ar vienu masu komplektu. Mēģini
  izvēlēties divus ļoti tuvus smagos atsvarus un trīs vieglākus ar lielām atšķirībām.
* *Izpēte:* Pārbaudi, vai divu smagāko atsvaru apmaiņa var mainīt kādas svēršanas rezultātu.

<!--
Nē. Masas 100, 99, 30, 20, 10: katrā svēršanā kausu starpība ir vismaz 9, bet 100 un 99
apmaiņa to maina ne vairāk kā par 2.
-->


## LV.AMO.2008.11.5

Doti sviras svari un $9$ pēc ārējā izskata vienādas monētas; zināms, ka to masas ir
$1 \mathrm{~g}, 3 \mathrm{~g}, 3^{2} \mathrm{~g}, 3^{3} \mathrm{~g}, \ldots, 3^{8} \mathrm{~g}$.
Ar kādu mazāko svēršanu skaitu var noskaidrot katras monētas masu? Uz katra no kausiem var
vienlaicīgi likt arī vairākas monētas. Svari parāda uz kausiem uzlikto masu starpību.

* *Izpēte:* Vai pietiek ar vienu svēršanu? Cik grupās tā sadala monētas, un ko var pateikt par
  divām monētām vienā grupā?
* *Pārformulēšana:* Pierādi, ka viens rādījums nosaka, kuras masas ir uz katra kausa. Pēc tam
  sakārto monētas $3 \times 3$ tabulā.

<!--
2 svēršanas. Viena nepietiek: kādā no 3 grupām ir vismaz 2 monētas, un tās nevar atšķirt.
Stratēģija: tabula 3x3; pirmajā svēršanā uz kausiem divas rindas, otrajā divas kolonnas.
-->
