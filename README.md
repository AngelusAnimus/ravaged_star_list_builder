# Ravaged Star — New Recruit Project

This repository contains the shared Ravaged Star game system and four faction catalogues for New Recruit, alongside the original browser-builder source data and assets.

## Canonical New Recruit files

The active shared game system on `main` is `Ravaged_Star.gst`, revision 10. All faction catalogues reference that same system revision.

| Faction | Catalogue file | Catalogue revision |
|---|---|---:|
| Gorkog | `Gorkog_rules.cat` | 9 |
| Veil-Touched | `Veil_Touched_rules.cat` | 19 |
| Immari | `Immari_rules.cat` | 11 |
| Steel Specters | `Steel_Specters_rules.cat` | 4 |

Yurion Lazgore is integrated into all four faction catalogues as a Unique Commander mercenary. He is not a separate force or force-organization category.

## Repository layout

- `Ravaged_Star.gst`: shared profiles, characteristics, force-organization categories, and rules.
- `*_rules.cat`: faction units, weapon profiles, rule links, roster selections, and constraints.
- `data/*.json`: detailed faction source data used for catalogue generation and reconciliation.
- `docs/`: faction notes, development conventions, source reconciliation, and presentation guidance.
- `validate_catalogues.py`: standard-library validation of XML structure, IDs, references, profile fields, Unique constraints, and system revisions.
- `index.html` and `images/`: original browser-builder application and assets.
- `link_ravaged_star_rules.py`, `update_data.py`: project helper scripts.

## Current development status

Each of the four faction catalogues has been imported into New Recruit during development, and the shared force organization, Unique restrictions, core profiles, and cross-faction Yurion Lazgore integration have been tested. Newly revised catalogues still require import and owner testing before that specific revision is marked complete.

Roster-time selections are implemented where the unit must be configured when building the list:
- Immari: IWD Oppressor weapon array, IWD Diplomat's one-weapon-per-hand configuration, and PL-16 Scout Mechs weapon package.
- Veil-Touched: VTAT Carnage main weapon, Oathborne melee and ranged weapons, Asalian Devourer weapon configuration, and Valkyrs / Enforcers unit leader choices.
- IWD Pacifier's choice before each Close Combat attack remains a gameplay-time instruction, not a roster selection.

The Gorkog and Steel Specters weapon-selection audit found no additional confirmed roster-time weapon choices requiring interactive Builder groups. Spectral Soldiers choose ammunition when activated. MAR Turrets have a fixed five-model composition (1 Telrathi Engineer, 2 Small Turrets, 1 Shield Generator, and 1 Large Turret), now stated in the Steel Specters catalogue.

The reusable XML validator and GitHub Actions workflow are in place. The initial automated run completed successfully against all four catalogues, checking revisions, IDs, cross-file references, unit and weapon profile fields, Boosts/Special Rules presentation, Unique limits, top-level unit links, and selection-group constraint ranges.

## Roster-time choices versus runtime effects

The army builder represents the configuration a player must settle when constructing a roster. It does not simulate the tabletop game.

- Use New Recruit selection groups for mandatory or optional choices that are fixed when the roster is built, such as alternative weapons or unit leaders.
- Keep effects selected during play in the appropriate descriptive profile. This includes Boosts drawn from the activation draw bag, weapon modes or ammunition selected when a unit activates, and choices made before an individual attack.
- Do not model a runtime Boost as a permanent weapon rule, roster selection, or always-active modifier.
- Link a shared rule where it accurately describes an always-active effect or a genuinely selected roster option. For conditional/runtime effects, the description must make the timing and condition clear.

## Source-of-truth convention

The detailed faction JSON files are the primary structured source for unit names, stats, points, weapons, special rules, Boost text, and Unique flags. The original Builder workbook is a secondary cross-check for roster coverage and legacy naming/points; known disagreements are recorded in the faction documentation. Do not silently replace the established JSON source values with workbook values.

## Maintenance and validation

1. Keep only one active `.gst` file in the root of `main`: `Ravaged_Star.gst`.
2. Create a backup branch before significant catalogue or system changes. The active working branch remains `main`.
3. Increment a faction catalogue's `revision` whenever that `.cat` file changes. Update its faction documentation and the revision table in this README in the same change.
4. When changing the shared game system, increment its revision and update every faction catalogue's `gameSystemRevision`.
5. Keep each selectable unit's shared selection entry and top-level entry link together; otherwise the unit may not appear in New Recruit.
6. Run `python validate_catalogues.py` from the repository root before importing changed catalogues into New Recruit. GitHub Actions also runs the validator when catalogue/system files or the validator itself are changed on `main` or in a pull request.
7. Static validation does not replace New Recruit import, roster behavior, and Pretty Cards testing. Record those results separately; do not label a change owner-tested until it has actually been tested.
8. Follow `docs/NEW_RECRUIT_PRESENTATION_GUIDE.md` when adding or revising profiles and descriptions.
