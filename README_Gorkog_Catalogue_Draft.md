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
- This catalogue is now maintained directly on `main`. The canonical shared system is `Ravaged_Star.gst` revision 5. Test the Gorkog catalogue against that system in New Recruit. `Ravaged_Star_v4.gst` is retained as a historical checkpoint.

## Validation snapshot

- 27 unit entries.
- 46 weapon profiles.
- 269 unit-to-shared-rule InfoLinks.
- 14 new concrete shared-rule variants added to system revision 4.
- All InfoLink targets resolve to rule IDs in the accompanying system file.


## Main-branch corrections

- Corrected Gorkog category target IDs so Commander, Core, Elite, and Support resolve to the GST category entries.
- Corrected unit and weapon characteristic type IDs to the exact profile characteristic IDs in the GST.
- Added concrete exact-name shared rules and InfoLinks for Crushing (8+, 2), Crushing (8+, 3), and Reaping (7+, 3).
- Updated the catalogue to GST revision 5. The Veil-Touched catalogue's system revision was also advanced to 5 to remain paired with the canonical shared system.
- The `Unique` label remains a unit uniqueness flag/characteristic for now. It is not an entry in the core Universal Special Rules glossary; no definition has been invented.


## Unique keyword — shared rule and army limit

The shared glossary now defines `Unique` as: "A unit with this keyword can only be included once in your army roster. You cannot include more than one copy of the same Unique unit in an army."

Each unit marked Unique in the currently published Gorkog and Veil-Touched catalogue has both:

- A clickable `Unique` InfoLink to the shared rule.
- A roster-scoped maximum of one selection in the New Recruit catalogue.

The source-data audit also found four Unique Immari units and Yurion Lazgore in Mercenaries. These will receive the same InfoLink and roster limit when those catalogues are built. No Steel Specters units are marked Unique in the current JSON.


## Character / Stealth rule-link update — shared system revision 8

Character-bearing units now link to the generic Stealth rule and its conditional Stealth (6") and Stealth (3") variants. The existing Gorkog Stealth (12") and Stealth (3") definitions also have their range values correctly substituted in both sentences.


Character/Stealth link fix is now paired with shared system revision 9. The rulebook Character entry has a concrete Stealth (6") definition, and Character units link to Stealth, Stealth (6"), and Stealth (3").


## Shared system revision 10 alignment

The shared system now includes the Steel Specters concrete rule variants (Heal target/value variants, Piercing (9+, 1), Reaping (9+, 3), and Stealth (18")). This catalogue's gameSystemRevision has been advanced to 10; no faction unit data was otherwise changed in this alignment commit.
