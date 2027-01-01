# Immari catalogue

## Canonical New Recruit files

- Catalogue: `Immari_rules.cat` — revision 6.
- Shared game system: `Ravaged_Star.gst` — revision 10.
- Source data: `data/Immari.json`.

The catalogue contains 24 native Immari units plus Yurion Lazgore as a mercenary Commander (25 selectable entries total). The native roster has 52 weapon profiles and 4 Unique units. Yurion is also Unique.

## Source reconciliation

Profiles, points, model counts, base sizes, weapons, weapon rules, special rules, boosts, and Unique flags come from the detailed JSON source. The original Builder workbook was used to cross-check names and force-organization categories.

The detailed JSON spellings are retained where the workbook differs: `Stratagem Subclass` (rather than `Strategem Subclass`) and `Modified LOM-6 Excavator` (rather than `Modifier LOM-6 Excavator`).

## Shared rule coverage

The shared system includes the concrete Immari rule variants required for exact-name New Recruit links, including the Heal, Crushing, Inspiring, Multifire, Nova, Piercing, Point Blank, Rallying, Scout, Target Coordination, and Target Lock variants.

## Current implementation status

- Commander, Core, Elite, and Support categories are linked to the shared system.
- Shared rules and conditional Character/Stealth references are linked.
- Unique units have clickable Unique rules and roster-wide maximum-one constraints.
- Yurion Lazgore is available as a Commander without a separate Mercenaries force.
- Weapon and loadout choices are preserved in unit descriptions but are not yet enforced as Builder selections. Examples include PL-16 Scout Mech weapon packages, IWD Diplomat's choose-two-of-four weapons, IWD Oppressor's weapon-array choice, and the Pacifier's conditional melee rules.
