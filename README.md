# Ravaged Star — New Recruit Project

This repository contains the shared Ravaged Star game system and faction catalogues for use in New Recruit, along with the original browser-based army-builder source data and assets.

## Canonical New Recruit files

There is one active shared game system in `main`:

- `Ravaged_Star.gst` — game system revision 10.

The faction catalogues all reference shared system revision 10:

| Faction | Catalogue file | Catalogue revision |
|---|---|---:|
| Gorkog | `Gorkog_rules.cat` | 9 |
| Veil-Touched | `Veil_Touched_rules.cat` | 11 |
| Immari | `Immari_rules.cat` | 7 |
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

Interactive loadout implementation has begun with the IWD Oppressor in Immari catalogue revision 7. Its Anti-Infantry Array / Anti-Vehicle Array choice is represented as a required one-of-two Builder selection group and has passed owner testing in New Recruit, including roster behavior and Pretty Cards. Other source-described choices are still descriptive text and have not yet been implemented as selectable options.

## Maintenance conventions

1. Keep only one active `.gst` file in the root of `main`: `Ravaged_Star.gst`.
2. Keep historical system snapshots in Git history or backup branches, not as additional root-level system files.
3. When changing the shared game system, increment its revision and update every faction catalogue's `gameSystemRevision`.
4. Keep each selectable unit's catalogue entry and its top-level entry link together; a unit definition without its catalogue entry link will not appear in New Recruit.
5. Create a backup branch before significant catalogue changes. The active working branch remains `main`.
