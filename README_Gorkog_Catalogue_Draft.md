# Gorkog catalogue draft — revision 1

## Files

- `Gorkog_rules.cat`: Gorkog faction catalogue, containing 27 native Gorkog unit entries.
- `Ravaged_Star_v4.gst`: draft system revision 4, adding concrete parameterized rule variants required by Gorkog.

## Source handling

- Detailed unit profiles, weapon characteristics, special rules, boosts, model counts, base sizes, and draft point values are taken from the repository's `data/Gorkog.json`.
- The uploaded `Ravaged Star Army Builder v0.15` workbook was used as a roster and legacy-point cross-check. Its Gorkog rows include an additional `Yurion Lazgore` Commander entry, but the repository stores Yurion in `data/Mercenaries.json`. Yurion is intentionally not duplicated as a native Gorkog unit; mercenary access should be added through the shared Mercenaries catalogue step.
- This draft follows the detailed JSON values where workbook points differ. Verify these differences before main-branch release.

## Workbook vs detailed JSON point differences

| Unit | Builder v0.15 | Detailed JSON draft |
|---|---:|---:|
| Ryavis, the Flesh Eater | 100 | 95 |
| Grudge-Jammers | 35 | 40 |
| Plasma-Spitters / Ankarrian Plasma-Spitters | 40 | 50 |
| Razorbacks | 70 | 75 |
| Rage Terrors | 75 | 80 |
| Razorworm | 150 | 145 |
| Fleshscorchers | 100 | 90 |
| Macidon | 110 | 105 |
| Aegidon | 100 | 95 |
| Ankarrian Fleshmelter | 140 | 130 |

The Builder workbook calls three Ankarrian entries `Grudge-Belcher`, `Plasma-Retchers`, and `Plasma-Spitters`; the detailed JSON labels them `Ankarrian Grudge Belcher`, `Ankarrian Plasma-Retchers`, and `Ankarrian Plasma-Spitters`. The JSON display names are retained in this draft. It also spells the Elite entry `Flameterrors`, whereas the JSON uses `Flame Terrors`.

## Current limitations

- Boosts are preserved as text profiles; the source JSON does not model interactive boost selection, leader option selection, or weapon/loadout choice controls.
- The workbook's stat columns are blank, so the detailed JSON supplies movement, wounds, defense, leadership, weapon, and ability data.
- This catalogue is not merged into `main`. Test it in New Recruit with `Ravaged_Star_v4.gst` before consolidating the final shared system revision and re-linking the other faction catalogues.

## Validation snapshot

- 27 unit entries.
- 46 weapon profiles.
- 269 unit-to-shared-rule InfoLinks.
- 14 new concrete shared-rule variants added to system revision 4.
- All InfoLink targets resolve to rule IDs in the accompanying system file.
