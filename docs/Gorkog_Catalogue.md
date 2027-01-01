# Gorkog catalogue

## Canonical New Recruit files

- Catalogue: `Gorkog_rules.cat` — revision 9.
- Shared game system: `Ravaged_Star.gst` — revision 10.
- Source data: `data/Gorkog.json`.

The catalogue contains 27 native Gorkog units plus Yurion Lazgore as a mercenary Commander (28 selectable entries total). The native roster has 46 weapon profiles and 3 Unique units. Yurion is also Unique and is available in the Commander category.

## Source reconciliation

Detailed profiles, points, model counts, base sizes, weapons, special rules, boosts, and Unique flags come from the repository's JSON source. The original Builder workbook was used as a roster and legacy-points cross-check.

The workbook and JSON differ on several point values:

| Unit | Builder workbook | JSON source |
|---|---:|---:|
| Ryavis, the Flesh Eater | 100 | 95 |
| Grudge-Jammers | 35 | 40 |
| Ankarrian Plasma-Spitters | 40 | 50 |
| Razorbacks | 70 | 75 |
| Rage Terrors | 75 | 80 |
| Razorworm | 150 | 145 |
| Fleshscorchers | 100 | 90 |
| Macidon | 110 | 105 |
| Aegidon | 100 | 95 |
| Ankarrian Fleshmelter | 140 | 130 |

Where names or values differ, the catalogue follows the detailed JSON source. The JSON names include the `Ankarrian` prefix on several units and use `Flame Terrors`.

## Current implementation status

- Commander, Core, Elite, and Support categories are linked to the shared system.
- Shared rules are linked by exact-name InfoLinks.
- Unique units have clickable Unique rules and roster-wide maximum-one constraints.
- Character units include the conditional Stealth links.
- Yurion Lazgore is available as a Commander without a separate Mercenaries force.
- The weapon-selection review found no confirmed roster-time weapon choices that require interactive Builder groups. Effects selected through runtime Boosts or other in-game timing remain descriptive rather than becoming roster selections.


## Runtime effects and Boosts

Boosts are determined during play through the activation draw bag. Their effects remain descriptive in the Boosts profile; they are not modeled as permanent weapon rules or roster-time selections. The same principle applies to choices made during activation or an individual attack.
