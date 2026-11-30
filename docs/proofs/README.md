# Olimpiādes uzdevumu pierādījumi Lean 4 valodā

[Atlasīto uzdevumu sarakstam](../matf910/26_27/910_congruences/README.md#atlasītie-uzdevumu-id)
atbilst šādas pierādījumu mapes:

* [910_congruences](./910_congruences/) — 22 kongruenču aritmētikas uzdevumi (`Mod`).
* [910_periodicity](./910_periodicity/) — 10 pakāpju un virkņu periodiskuma grupas uzdevumi (`Period`).
  Divi uzdevumi atkārtojas citos gados: `LV.NOL.2004.9.2` un `LV.NOL.2023.9.1`
  par pieciem skaitļiem ar soli 2; `LV.NOL.2005.9.2` un `LV.NOL.2007.9.1` par četru pirmskaitļu summu.
* [910_coprime](./910_coprime/) — 8 savstarpēji pirmu reizinātāju grupas uzdevumi (`Coprime`).

Katram ID ir savs fails ar paplašinājumu `.lean`. Faili ir neatkarīgi un
izmanto tikai Lean standarta bibliotēku `Std`. Nav jāinstalē Mathlib vai
jāveido Lake projekts.

## Uzstādīšana

1. Uzstādi Lean versiju pārvaldnieku **Elan**. Windows 11 PowerShell vidē:
   ```powershell
   winget install --id Lean.Elan --exact
   ```
   Pēc instalēšanas atver jaunu termināli. Citās operētājsistēmās seko
   [Lean uzstādīšanas norādēm](https://lean-lang.org/install/).
2. No `nms-courses` repozitorija saknes pārej uz šo mapi un pārbaudi versiju:
   ```powershell
   cd docs\proofs
   lean --version
   ```
   Elan izmanto [lean-toolchain](./lean-toolchain), lai izvēlētos Lean **4.36.0**.
   Ja versija vēl nav instalēta, to var uzstādīt ar
   `elan toolchain install leanprover/lean4:v4.36.0`. Lejupielādei nepieciešams
   internets; pēc tam pārbaudes var veikt bez tīkla.

## Viena uzdevuma pārbaude

Atrodoties šajā mapē, izpildi:

```powershell
lean -DwarningAsError=true .\910_congruences\LV.VOL.2017.10.2.lean
```

Veiksmīga pārbaude neko neizdrukā; procesa izejas kods ir `0`.
Kļūdas gadījumā Lean norāda failu, rindu un iemeslu. Opcija
`-DwarningAsError=true` arī brīdinājumus (piemēram, par `sorry`) uzskata par kļūdām.

## Visu uzdevumu pārbaude

PowerShell vidē no tās pašas mapes:

```powershell
$files = @(Get-ChildItem -Recurse -File -Filter '*.lean')
if ($files.Count -eq 0) { throw 'Nav atrasts neviens .lean fails' }
foreach ($file in $files) {
    lean -DwarningAsError=true $file.FullName
    if ($LASTEXITCODE -ne 0) { throw "Pārbaude neizdevās: $($file.Name)" }
}
"Pārbaudīti faili: $($files.Count)"
```

Komanda pārbauda arī jaunus uzdevumus apakšmapēs; nav jāuztur atsevišķs
importu saraksts.
