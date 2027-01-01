# Immari catalogue

## Canonical New Recruit files

- Catalogue: `Immari_rules.cat` — revision 11.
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
- Weapon and loadout choices are being implemented incrementally as Builder selections. The IWD Oppressor's one-of-two weapon-array choice and the PL-16 Scout Mechs' one-of-two weapon-package choice have passed owner testing in New Recruit. The IWD Diplomat's corrected one-per-hand weapon selection (revision 10) has passed owner review in New Recruit. The IWD Pacifier's per-attack melee choice is represented as a gameplay-time rule in revision 11, not a roster-time selection. The project owner confirmed the New Recruit implementation works.

## Interactive loadout pilot — IWD Oppressor (catalogue revision 7)

The IWD Oppressor now has a required `Weapon Array` selection group with exactly one choice:

- `Anti-Infantry Array`: RNG 8, ATT 4, ACC 5, AP 1, DMG 1; Point Blank (4), Reaping (8+, 2), Close Volley.
- `Anti-Vehicle Array`: RNG 8, ATT 2, ACC 5, AP 2, DMG 5; Anti-Armor (8+), Piercing (8+, 5), Close Volley.

Each weapon profile is attached to its own selectable upgrade entry. The group has a parent-scoped minimum and maximum of one selection. The static “Choose one” sentence has been removed from the Special Rules profile because the Builder group now represents that choice. Boost text remains descriptive because Boosts are determined during play, not during roster construction. The catalogue does not treat the Boost 1 effect as permanently active.

This pilot passed owner testing in New Recruit: the choice is visible, mutually exclusive, changes the roster's selected weapon profile, and displays correctly in Pretty Cards.


## Interactive loadout — IWD Diplomat (catalogue revision 10)

Community clarification established that the Diplomat must take one weapon for each hand, rather than any two weapons from a shared pool. The catalogue now has two required selection groups, each with exactly one choice:

**Right hand — choose one:**
- `Armor Piercing Cannon`: RNG 8, ATT 3, ACC 4, AP 0, DMG 3; Anti-Armor (8+), Piercing (8+, 3), Point Blank (1).
- `Hellfire Cannon` (the minigun): RNG 8, ATT 5, ACC 4, AP 2, DMG 1; Reaping (8+, 2), Point Blank (5).

**Left hand — choose one:**
- `Diplomatic Immunity` (the fist): RNG M, ATT 3, ACC 4, AP 2, DMG 3; Piercing (8+, 4), Crushing (8+, 4).
- `Focused Precision Laser`: RNG 8, ATT 1, ACC 4, AP 2, DMG 5; Anti-Armor (8+), Piercing (8+, 5), Sniper.

Each weapon profile and its specific rule links remain attached to its own selectable upgrade entry. The `Right Hand Weapon` group contains the Armor Piercing Cannon and Hellfire Cannon; the `Left Hand Weapon` group contains Diplomatic Immunity and the Focused Precision Laser. Each group has parent-scoped minimum and maximum constraints of one selection, so neither hand can be left empty or assigned both options. The static “Choose two weapons” sentence has been removed from the Special Rules profile because the two Builder groups now represent the legal configuration. The Boost profile remains descriptive because Boosts are selected during play. Boost 3's Close Volley / Point Blank effects are conditional runtime effects, not roster-time choices.

Revision 8's broader choose-two-of-four implementation had passed the initial New Recruit behavior check, but community clarification showed that it did not reflect the faction's actual hand restrictions. Revision 10 corrects that model, and the owner confirmed the corrected hand-selection setup looks good.


## Interactive loadout — IWD PL-16 Scout Mechs (catalogue revision 9)

The PL-16 Scout Mechs now have a required `Weapon Package` selection group with exactly one of two packages:

- `Gatling Guns + Rocket Pods`: Gatling Guns (RNG 8, ATT 3, ACC 5, AP 0, DMG 1; Point Blank (3), Reaping (8+, 2)) plus Rocket Pods (RNG 8, ATT 1, ACC 5, AP 0, DMG 1; Blast, Stun, Close Volley).
- `Missile Launchers + Rocket Pods`: Missile Launchers (RNG 8, ATT 2, ACC 5, AP 0, DMG 3; Anti-Armor (8+), Piercing (8+, 3)) plus Rocket Pods (same profile and rules as above).

Each package is a selectable upgrade entry containing both weapon profiles and all corresponding weapon-rule links. The group has parent-scoped minimum and maximum constraints of one selection. The static Weapon Options sentence has been removed from the Special Rules profile. The common unit profile, rules, and Boosts remain on the parent unit; Boost effects themselves are still descriptive rather than interactive modifiers.

This implementation passed static XML, ID uniqueness, and shared-rule reference validation, and the project owner confirmed that the Scout's New Recruit test is successful.


## Conditional melee choice — IWD Pacifier (catalogue revision 11)

The Pacifier's source rule allows a tactical choice **before each Close Combat (CC) attack**:

- Either all Melee weapons gain Reaping (7+, 2) for that attack.
- Or all Melee weapons gain Crushing (7+, 5) and Piercing (7+, 5) for that attack.

This is not represented as a New Recruit selection group. A roster-time choice would lock the Pacifier into one mode for the entire list, which would not match the rule's per-attack timing. Instead, the Special Rules profile retains the choice in explicit language. The three conditional InfoLinks (Reaping, Crushing, and Piercing) have been removed from the Pacifier's parent unit entry so the conditional effects are not presented as permanently active. The base weapon profiles, other unit rules, and Boost text are unchanged.

The catalogue update passed static XML nesting, unique-ID, and regression checks. Owner review confirmed that New Recruit displays the per-attack choice correctly as descriptive gameplay-time text.


## Presentation notes

`Infantry` and `Shield Maidens` have empty `special_rules` objects in the detailed JSON. They intentionally omit a unit-level Special Rules profile rather than showing an empty placeholder; their weapon-specific rules remain on their weapon profiles.

## Runtime effects and Boosts

Boosts are determined during play through the activation draw bag. Their effects remain in the descriptive Boosts profile and are not modelled as roster selections or always-active weapon modifiers. Choices made before an individual attack, such as the Pacifier's melee mode, likewise remain gameplay-time instructions.
