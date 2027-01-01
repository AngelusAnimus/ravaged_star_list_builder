# Ravaged Star — New Recruit Project

This repository contains the shared Ravaged Star game system and faction catalogues for use in New Recruit, along with the original browser-based army-builder source data and assets.

## Canonical New Recruit files

There is one active shared game system in `main`:

- `Ravaged_Star.gst` — game system revision 10.

The faction catalogues all reference shared system revision 10:

| Faction | Catalogue file | Catalogue revision |
|---|---|---:|
| Gorkog | `Gorkog_rules.cat` | 9 |
| Veil-Touched | `Veil_Touched_rules.cat` | 19 |
| Immari | `Immari_rules.cat` | 10 |
| Steel Specters | `Steel_Specters_rules.cat` | 3 |

Yurion Lazgore is included in each faction catalogue as a Unique Commander mercenary. He does not have a separate army force or force-organization category.

## Repository layout

- `Ravaged_Star.gst`: shared profiles, characteristics, force-organization categories, and rules.
- `*_rules.cat`: faction units, weapon profiles, rules links, and selection constraints.
- `data/*.json`: detailed faction source data used to build and reconcile the catalogues.
- `docs/`: current faction catalogue notes, source reconciliation, and known limitations.
- `index.html` and `images/`: original browser-builder application and its assets.
- `link_ravaged_star_rules.py`, `update_data.py`: project helper scripts.

## Current development status

All four faction catalogues and the cross-faction Yurion Lazgore integration have been imported and tested by the project owner.

Interactive loadout implementation has begun in Immari. The IWD Oppressor's Anti-Infantry Array / Anti-Vehicle Array choice (catalogue revision 7) has passed owner testing in New Recruit, including roster behavior and Pretty Cards. The IWD Diplomat's corrected one-weapon-per-hand selection (revision 10) has passed owner review, replacing the earlier, overly permissive choose-two-of-four model. The PL-16 Scout Mechs' one-of-two weapon-package selection (revision 9) has passed owner testing. The IWD Pacifier's choice-before-each-CC-attack rule is represented descriptively in catalogue revision 11 rather than as a fixed roster selection. The project owner confirmed it works in New Recruit. The first Veil-Touched interactive loadout, VTAT Carnage's required one-of-two main weapon selection (revision 12), has passed owner testing in New Recruit, including Builder selection and Pretty Cards. Oathborne's independent melee and ranged weapon selections (revision 13) have passed owner testing in New Recruit. The Asalian Devourer's one-of-two weapon configuration (revision 14) has passed owner testing in New Recruit. Valkyrs' mutually exclusive Unit Leader selection (revision 15) is implemented for both sizes; revision 18 adds a conditional Unit-profile modifier so Leadership becomes 5+ when Harbinger is selected, while Champion retains LD 6. Revision 16 labels the duplicate-size entries as Valkyrs (6), Valkyrs (7), Enforcers (6), and Enforcers (7). Revision 17 fixes Enforcers' lower-cost entry at 6 models in the source data and implements the required mutually exclusive Harbinger (Banner) / Kingslayer (Champion) Unit Leader selection on both Enforcers sizes. Revision 19 adds conditional Unit-profile modifiers to both Enforcers sizes: Harbinger sets Leadership to 5+, while Kingslayer leaves the base Leadership 6 unchanged.

## Maintenance conventions

1. Keep only one active `.gst` file in the root of `main`: `Ravaged_Star.gst`.
2. Keep historical system snapshots in Git history or backup branches, not as additional root-level system files.
3. When changing the shared game system, increment its revision and update every faction catalogue's `gameSystemRevision`.
4. Keep each selectable unit's catalogue entry and its top-level entry link together; a unit definition without its catalogue entry link will not appear in New Recruit.
5. Create a backup branch before significant catalogue changes. The active working branch remains `main`.


The Gorkog and Steel Specters weapon-selection audit found no confirmed roster-time weapon loadout choices requiring interactive Builder groups. Spectral Soldiers choose ammunition when activated, and MAR Turrets have a fixed five-model composition. The Steel Specters MAR Turrets description now explicitly lists 1 Telrathi Engineer, 2 Small Turrets, 1 Shield Generator, and 1 Large Turret. A broader conditional-rules and Boost audit is the next development phase.
