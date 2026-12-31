# Ravaged Star New Recruit core-rule update (revision 2)

## What's included

- `Ravaged_Star.gst`: the updated system catalogue, revision 2.
- `link_ravaged_star_rules.py`: a helper that adds New Recruit/BattleScribe `infoLink` references from each unit to the shared universal rules defined in the `.gst`.

The `.gst` now contains all 52 Universal Special Rules from the Ravaged Star Core Rulebook (printed pages 29-32), plus the general Stacking Special Rules and Auras explanations (printed page 28), as shared rules with descriptions. It keeps unit-specific abilities and boosts in the faction catalogue.

## Apply to a faction catalogue

Put `Ravaged_Star.gst`, `link_ravaged_star_rules.py`, and a faction `.cat` in the same folder. Run:

```bash
python link_ravaged_star_rules.py Veil_Touched.cat Ravaged_Star.gst -o Veil_Touched_rules.cat
```

The script does not overwrite your original catalogue. It links rule definitions referenced in unit profiles, weapon special-rule fields, option text, and boost descriptions. It also updates the catalogue's `gameSystemRevision` to 2.

Repeat for the other faction catalogues using their filenames, for example:

```bash
python link_ravaged_star_rules.py Gorkog.cat Ravaged_Star.gst -o Gorkog_rules.cat
python link_ravaged_star_rules.py Immari.cat Ravaged_Star.gst -o Immari_rules.cat
python link_ravaged_star_rules.py Steel_Specters.cat Ravaged_Star.gst -o Steel_Specters_rules.cat
python link_ravaged_star_rules.py Mercenaries.cat Ravaged_Star.gst -o Mercenaries_rules.cat
```

## Import and print

1. Back up the current `.gst` and `.cat` files.
2. Replace the local system file with `Ravaged_Star.gst` and use the generated `*_rules.cat` catalogue in New Recruit.
3. In New Recruit, open the list's PDF/print export settings and enable the rule-description/rules option. Exact labels can vary by export template/version.
4. Confirm that a unit's rule names remain on its card and that the linked descriptions are included when rules are enabled.

## Validation notes

The XML system file is generated with the existing system ID and profile/category IDs preserved; the system revision is incremented to 2. The catalogue helper checks that the catalogue references the expected game-system ID before making changes. New Recruit import and PDF rendering still need a live Builder test after import.