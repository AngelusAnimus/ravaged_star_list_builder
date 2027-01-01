# Veil-Touched catalogue

## Canonical New Recruit files

- Catalogue: `Veil_Touched_rules.cat` — revision 19.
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

The implementation passed static XML structure, unique-ID, rule-target, profile-placement, and selection-constraint checks. Owner testing confirmed both choices work and display correctly.

## Interactive loadout — Asalian Devourer (catalogue revision 14)

The Asalian Devourer keeps `Maw and Claws` as a permanently equipped common weapon, and has a required `Weapon Configuration` selection group with exactly one of two alternatives:

- `Lash Tendrils`: includes both `Lash Tendrils (Melee)` and `Lash Tendrils (Ranged)`.
- `Plasma Cannon`: includes `Plasma Cannon`.

The common `Maw and Claws` profile (RNG M, ATT 3, ACC 3, AP 2, DMG 3; Reaping (7+, 2)) remains on the parent unit because it is included in both configurations. The Lash Tendrils option has the shared Anti-Armor (7+) and Piercing (7+, 3) links, plus Short and Assault on its ranged profile. The Plasma Cannon option has Stun, Anti-Armor (7+), Piercing (7+, 3), Ignores Cover, and Blast. The static “Choose one” configuration sentence was removed from the Special Rules profile.

The Boosts profile remains descriptive and unchanged. This update passed static catalogue integrity checks, and owner testing confirmed the configuration choices and common Maw and Claws profile display correctly.

## Unit leader options — Valkyrs (catalogue revision 15)

Both Valkyrs unit-size entries now have distinct Builder-facing names: `Valkyrs (6)` and `Valkyrs (7)`. Each has a required `Unit Leader` selection group. The shared `Options` rule explains that the unit leader must be chosen before deployment and determines which passive bonus the unit receives. The Builder therefore requires exactly one choice:

- `Harbinger (Banner)`: the unit gains Fear (6") and uses Leadership 5+.
- `Champion`: the unit gains Swift.

The conditional Fear (6") and Swift rule links have been moved from the parent unit to their respective selectable leader options. The shared `Options` rule remains on the parent. The static “Option - ...” lines were removed from the Special Rules profile.

The Valkyrs Unit profile now has a conditional profile modifier on its LD characteristic: when the `Harbinger (Banner)` selection is present, LD is set to 5+. When `Champion` is selected, the modifier is inactive and the base LD 6 remains. The Harbinger option description also states that its Leadership characteristic becomes 5+, while the actual Unit profile stat is now modified by the selection.

The implementation passed static XML structure, unique-ID, rule-target, and selection-constraint checks. It awaits owner testing in New Recruit.

## Unit-size display labels (catalogue revision 16)

The duplicate-size Valkyrs and Enforcers entries now have distinct names in their top-level catalogue links, selection entries, and Unit profiles:

| Unit entry | Builder-facing name | Source Models value | Points |
|---|---|---:|---:|
| Valkyrs, 6 models | `Valkyrs (6)` | 6 | 75 |
| Valkyrs, 7 models | `Valkyrs (7)` | 7 | 90 |
| Enforcers, lower-cost entry | `Enforcers (6)` | 6 | 75 |
| Enforcers, 7-model entry | `Enforcers (7)` | 7 | 90 |

At the project owner's direction, the lower-cost Enforcers entry is now fixed at 6 models in both the detailed JSON source data and catalogue Unit profile. It remains 75 points; the 7-model entry remains 90 points.

## Unit leader options — Enforcers (catalogue revision 17)

Both `Enforcers (6)` and `Enforcers (7)` now have a required `Unit Leader` selection group with exactly one choice:

- `Harbinger (Banner)`: the unit gains Fear (6") and uses Leadership 5+. The selected option contains the AP 0 `Gun Butts` profile.
- `Kingslayer (Champion)`: `Gun Butts` gain AP 1 and Reaping (8+, 2). The selected option contains the AP 1 `Gun Butts` weapon profile with Reaping (8+, 2).

The parent unit retains the shared `Options` rule, but no longer shows Fear (6") or Reaping (8+, 2) as permanently active. Gun Butts are nested under the selected leader option so the weapon profile reflects the Champion's AP and special rule change. The shared Disintegrators profile is unchanged.

At revision 17, the Enforcers Unit profile still displayed LD 6 for both leaders; revision 19 replaces that limitation with a conditional profile modifier, described below.

The lower-cost Enforcers source entry has been corrected from a 6–7 model range to exactly 6 models, following the project owner's explicit unit-size decision. The separate 7-model entry remains unchanged at 90 points.

Revision 17 passed static XML structure, unique-ID, rule-target, profile-placement, and selection-constraint validation. It awaits owner testing in New Recruit.

## Conditional Valkyrs Leadership modifier (catalogue revision 18)

Both `Valkyrs (6)` and `Valkyrs (7)` now use a profile-level modifier on the Unit profile's LD characteristic. The modifier checks whether that entry's `Harbinger (Banner)` child selection is present; if so, LD is set to `5+`. With `Champion` selected, the modifier is inactive and the base LD `6` remains.

This moves the Leadership difference from description-only text into the actual Unit profile characteristic. The Harbinger option still carries Fear (6") as its conditional rule link. No shared GST changes are required.


## Conditional Enforcers Leadership modifier (catalogue revision 19)

Both `Enforcers (6)` and `Enforcers (7)` now use a profile-level modifier on the Unit profile's LD characteristic, matching the implementation used for Valkyrs in revision 18. Each modifier checks for that entry's own `Harbinger (Banner)` child selection and sets LD to `5+`. When `Kingslayer (Champion)` is selected, the modifier is inactive and the base LD `6` remains.

The Harbinger option continues to provide Fear (6") and its AP 0 `Gun Butts` profile. The Kingslayer option continues to provide the AP 1 `Gun Butts` profile with Reaping (8+, 2). Both unit sizes retain their required, mutually exclusive Unit Leader selection groups. No shared GST change is required.

Revision 19 passed static checks for XML structure, unique IDs, modifier placement, exact Harbinger child-selection references, and preservation of leader-specific weapon profiles and rule links. It awaits owner testing in New Recruit.


## Presentation notes

`Dominiran Sentries` and `Dominiran Fanatics` have empty `special_rules` objects in the detailed JSON. They intentionally omit a unit-level Special Rules profile rather than showing an empty placeholder; their weapon-specific rules remain on their weapon profiles.

## Roster-time choices versus runtime effects

The Builder selection groups in this catalogue represent choices fixed when a roster is constructed, such as alternative weapons and unit leaders. Boosts are determined during play through the activation draw bag, so their effects remain in the descriptive Boosts profiles. Choices made before an individual attack, including the IWD Pacifier's mode, remain gameplay-time instructions and are not locked in when building a roster.
