# Steel Specters catalogue — revision 1 draft

## Contents
- `Steel_Specters_rules.cat`: 26 Steel Specters units.
- `Ravaged_Star.gst`: shared system revision 10.

## Roster
- 7 Commander, 4 Core, 8 Elite, 7 Support.
- 51 weapon profiles.
- No Unique units in the source JSON.
- 296 unit-to-shared-rule links, including the conditional Character links to Stealth, Stealth (6"), and Stealth (3").

## Shared rule variants added in system revision 10
- `Heal (MAR Turrets, 2)`
- `Heal (Self, 2)`
- `Heal (Self, 5)`
- `Heal (Support, 5)`
- `Heal (Telrathi Drones, 2)`
- `Heal (Telrathi Steel Core or Elite, 5)`
- `Piercing (9+, 1)`
- `Reaping (9+, 3)`
- `Stealth (18")`

The concrete variants are generated from the corresponding shared generic rule descriptions, with parameter values substituted.

## Source and selection notes
- Unit names, categories, points, model counts, base sizes, unit stats, weapons, weapon special rules, special rules, and boosts are taken from `data/Steel_Specters.json`.
- Weapon profiles are included as reference profiles. Any source-described loadout or conditional choice text remains in the unit's Special Rules / Boosts descriptions; this catalogue does not add new interactive loadout selection controls.

## Validation
- 26 unit entries and 51 weapon profiles.
- 296 unit-to-shared-rule links.
- All rule target IDs resolve to the shared system.
- All category links target the exact GST category IDs.
- No duplicate catalogue IDs or unbalanced XML tags.
