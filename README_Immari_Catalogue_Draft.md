# Immari catalogue — revision 1 draft

## Contents
- `Immari_rules.cat`: 24 native Immari units.
- `Ravaged_Star.gst`: shared system revision 7, with concrete Immari rule variants.
 
## Source reconciliation
- Profiles, points, model counts, base sizes, weapons, weapon rules, special rules, boosts, and Unique flags come from `data/Immari.json`.
- The uploaded Ravaged Star Army Builder v0.15 workbook Data sheet was used to cross-check unit names and force-organization categories. It lists 24 native Immari units and also Yurion Lazgore under Immari Commanders. Yurion is held for the separate Mercenaries catalogue because the repository data stores him in `data/Mercenaries.json`.
- The workbook spells one Mechmaster variant "Strategem Subclass"; the detailed JSON uses "Stratagem Subclass". The detailed JSON spelling is used here.
- The workbook lists "Modifier LOM-6 Excavator"; the detailed JSON uses "Modified LOM-6 Excavator". The detailed JSON spelling is used here.
- The workbook's Data sheet is a roster lookup, not a detailed stat/weapon source; JSON supplies the detailed values.

## Roster
- 9 Commander, 3 Core, 7 Elite, 5 Support.
- 52 weapon profiles.
- 4 Unique units: General Alaghast Tarkonn; Colonel Beauburron Trax; Colonel Cullferaut Carbine (C-3); Morag "the Rocket" Trax.
- Each Unique unit has a clickable InfoLink and a roster-scoped max-one selection constraint.

## Concrete shared rule variants added to system revision 7
- `Crushing (7+, 5)`
- `Heal (Armored, 2)`
- `Heal (Armored, 5)`
- `Heal (IWD Drones, 2)`
- `Inspiring (24")`
- `Multifire (2)`
- `Nova (3)`
- `Piercing (7+, 5)`
- `Piercing (8+, 1)`
- `Piercing (8+, 5)`
- `Point Blank (3)`
- `Point Blank (4)`
- `Rallying (24")`
- `Scout (8")`
- `Target Coordination (36")`
- `Target Lock (36")`

The source spelling `Multifire (2)` is retained as an exact-name alias linked to the shared Multi-Fire definition.

## Interactive choices not yet enforced
The source data gives descriptive text but not a complete selectable-option tree. Weapon choices are preserved as unit abilities/special-rules text rather than as interactive Builder controls in this draft. In particular:
- IWD PL-16 Scout Mechs: one of the listed weapon packages.
- IWD Diplomat: choose two of four listed weapons.
- IWD Oppressor: choose one of two weapon arrays.
- IWD Pacifier: conditional melee weapon rules before attacking.
All weapon profiles are included for testing and reference; these choices are not yet enforced by New Recruit.

## Validation snapshot
- 24 unit entries.
- 52 weapon profiles.
- 224 unit-to-shared-rule links.
- 4 roster maximum-one constraints.
- No unresolved rule targets, malformed category targets, duplicate catalogue IDs, or unbalanced XML tags.


## Character / Stealth rule-link update — shared system revision 8

The core-rulebook Character special rule references Stealth (6") and Stealth (3"), depending on whether the unit already has Stealth. The shared system now has the exact Stealth (6") definition; the existing Stealth (3") and Stealth (12") definitions have their range values correctly substituted in both sentences. All units with the Character rule receive catalogue InfoLinks for the generic Stealth reference and its Stealth (6") and Stealth (3") forms. This is intended to make the conditional references available in the unit Rules section as well as the Character rule description.


Character/Stealth link fix is now paired with shared system revision 9. The rulebook Character entry has a concrete Stealth (6") definition, and Character units link to Stealth, Stealth (6"), and Stealth (3").


## Shared system revision 10 alignment

The shared system now includes the Steel Specters concrete rule variants (Heal target/value variants, Piercing (9+, 1), Reaping (9+, 3), and Stealth (18")). This catalogue's gameSystemRevision has been advanced to 10; no faction unit data was otherwise changed in this alignment commit.
