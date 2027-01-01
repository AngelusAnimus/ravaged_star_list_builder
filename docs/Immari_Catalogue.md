# Immari catalogue

## Canonical New Recruit files

- Catalogue: `Immari_rules.cat` — revision 8.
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
- Weapon and loadout choices are being implemented incrementally as Builder selections. The IWD Oppressor's one-of-two weapon-array choice is now implemented and has passed owner testing in New Recruit. Remaining examples include the PL-16 Scout Mech packages, IWD Diplomat's choose-two-of-four weapons, and the Pacifier's conditional melee rules.

## Interactive loadout pilot — IWD Oppressor (catalogue revision 7)

The IWD Oppressor now has a required `Weapon Array` selection group with exactly one choice:

- `Anti-Infantry Array`: RNG 8, ATT 4, ACC 5, AP 1, DMG 1; Point Blank (4), Reaping (8+, 2), Close Volley.
- `Anti-Vehicle Array`: RNG 8, ATT 2, ACC 5, AP 2, DMG 5; Anti-Armor (8+), Piercing (8+, 5), Close Volley.

Each weapon profile is attached to its own selectable upgrade entry. The group has a parent-scoped minimum and maximum of one selection. The static “Choose one” sentence has been removed from the Special Rules profile because the Builder group now represents that choice. Boost text remains descriptive; the conditional Boost 1 effects are not yet modeled as interactive modifiers.

This pilot passed owner testing in New Recruit: the choice is visible, mutually exclusive, changes the roster's selected weapon profile, and displays correctly in Pretty Cards.


## Interactive loadout — IWD Diplomat (catalogue revision 8)

The IWD Diplomat now has a required `Weapon Selection` group with exactly two of four choices:

- `Diplomatic Immunity`: RNG M, ATT 3, ACC 4, AP 2, DMG 3; Piercing (8+, 4), Crushing (8+, 4).
- `Hellfire Cannon`: RNG 8, ATT 5, ACC 4, AP 2, DMG 1; Reaping (8+, 2), Point Blank (5).
- `Armor Piercing Cannon`: RNG 8, ATT 3, ACC 4, AP 0, DMG 3; Anti-Armor (8+), Piercing (8+, 3), Point Blank (1).
- `Focused Precision Laser`: RNG 8, ATT 1, ACC 4, AP 2, DMG 5; Anti-Armor (8+), Piercing (8+, 5), Sniper.

Each weapon profile and its specific rule links are attached to its own selectable upgrade entry. The group has parent-scoped minimum and maximum constraints of two selections. The static “Choose two weapons” sentence has been removed from the Special Rules profile because the Builder group represents that choice. The Boost profile remains descriptive; Boost 3's Close Volley / Point Blank effects are not yet modeled as interactive modifiers.

This implementation has passed static catalogue validation and awaits owner testing in New Recruit.
