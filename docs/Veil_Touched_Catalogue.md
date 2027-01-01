# Veil-Touched catalogue

## Canonical New Recruit files

- Catalogue: `Veil_Touched_rules.cat` — revision 13.
- Shared game system: `Ravaged_Star.gst` — revision 10.
- Source data: `data/Veil_Touched.json`.

The catalogue contains 43 native Veil-Touched units plus Yurion Lazgore as a mercenary Commander (44 selectable entries total). The native source data identifies 9 Unique units. Yurion is also Unique.

## Current implementation status

- Commander, Core, Elite, and Support categories are linked to the shared system.
- Shared-rule variants and unit-to-rule links are included.
- Character units have links for Character, generic Stealth, Stealth (6"), and Stealth (3").
- Unique units have roster-wide maximum-one constraints.
- Yurion Lazgore is available as a Commander without a separate Mercenaries force.
- Any source-described weapon/loadout decisions that are not modelled as New Recruit selection entries remain descriptive text.


## Interactive loadout — VTAT Carnage (catalogue revision 12)

The VTAT Carnage now has a required `Main Weapon` selection group with exactly one choice:

- `VTAT Missile Launcher`: RNG 8, ATT 1, ACC 4, AP 0, DMG 1; Blast, Stun, Close Volley.
- `Twin Mounted Disintegrators`: RNG 8, ATT 4, ACC 5, AP 1, DMG 1; Point Blank (2), Reaping (8+, 2), Close Volley.

The `Stubber Cannons` remain permanently equipped on the parent unit: RNG 8, ATT 4, ACC 5, AP 0, DMG 2; Piercing (8+, 2), Close Volley. Only the two alternative main-weapon profiles are selectable. Weapon-specific rule links move with those options; the shared Close Volley and Stubber Piercing links remain on the parent. The static “Choose one” sentence is removed from the Special Rules profile because the Builder group represents the choice.

This update passed static XML nesting, unique-ID, profile-placement, and shared-rule regression checks. Owner testing confirmed the weapon options appear correctly in the Builder and on Pretty Cards.

## Interactive loadout — Oathborne (catalogue revision 13)

Oathborne has two independent required Builder selections:

**Melee Weapon — choose exactly one:**
- `Ironcoil Whips`: RNG M, ATT 4, ACC 4, AP 0, DMG 1; Reaping (8+, 3), Poisoned (8+), Stun.
- `Dread Cleaver`: RNG M, ATT 3, ACC 4, AP 0, DMG 3; Anti-Armor (8+), Piercing (8+, 3).

**Ranged Weapon — choose exactly one:**
- `Siegebreaker`: RNG 8, ATT 3, ACC 4, AP 0, DMG 3; Anti-Armor (8+), Piercing (8+, 3).
- `Cyclonic Gatling Gun`: RNG 8, ATT 5, ACC 4, AP 2, DMG 1; Reaping (8+, 2), Point Blank (5).

Each weapon profile and its weapon-specific rule links is attached to its corresponding selectable upgrade entry. Both groups have parent-scoped minimum and maximum constraints of one, so every Oathborne roster entry must have one melee and one ranged weapon. The static two-line choice text was removed from the Special Rules profile because the Builder groups now enforce those selections.

The Boosts profile remains descriptive: it still explains that Cyclonic Gatling Gun gains Nova (2), while Siegebreaker gains Sniper and Precision when the relevant Boost is used. These Boost effects are not treated as always-active weapon rules or as additional roster-time choices.

The implementation passed static XML structure, unique-ID, rule-target, profile-placement, and selection-constraint checks. It awaits owner testing in New Recruit.
