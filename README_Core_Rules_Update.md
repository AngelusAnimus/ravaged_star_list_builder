# Ravaged Star New Recruit core-rule update (revision 2)

## What's included

- \`Ravaged_Star.gst\`: the system catalogue, revision 2, with 52 Universal Special Rules plus the Stacking Special Rules and Auras reference entries.
- \`link_ravaged_star_rules.py\`: a helper that adds New Recruit/BattleScribe \`infoLink\` references from each unit to shared universal rules in the \`.gst\`.

The helper links every distinct parameterized spelling used by a unit. For example, if the same unit has both \`Impact (1)\` and \`Impact (2)\`, both forms receive links to the shared Impact definition. It also recognizes inch marks written with straight or curly quotes, double-prime symbols, or doubled apostrophes (for example \`Fear (6'')\`).

Unit-specific abilities and boosts remain in the faction catalogue.

## Apply to a faction catalogue

Put \`Ravaged_Star.gst\`, \`link_ravaged_star_rules.py\`, and a faction \`.cat\` in the same folder. Run:

\`\`\`bash
python link_ravaged_star_rules.py Veil_Touched.cat Ravaged_Star.gst -o Veil_Touched_rules.cat
\`\`\`

The script does not overwrite your original catalogue unless you explicitly choose the same input and output path. It updates the generated catalogue's \`gameSystemRevision\` to 2 and increments its catalogue revision. It checks that the faction catalogue references the same game-system ID as the \`.gst\`.

Repeat for the other faction catalogues using their filenames, for example:

\`\`\`bash
python link_ravaged_star_rules.py Gorkog.cat Ravaged_Star.gst -o Gorkog_rules.cat
python link_ravaged_star_rules.py Immari.cat Ravaged_Star.gst -o Immari_rules.cat
python link_ravaged_star_rules.py Steel_Specters.cat Ravaged_Star.gst -o Steel_Specters_rules.cat
python link_ravaged_star_rules.py Mercenaries.cat Ravaged_Star.gst -o Mercenaries_rules.cat
\`\`\`

Re-running the helper on an already updated catalogue is safe: it skips links that already exist and adds any missing parameter variants.

## Import and print the rule glossary

1. Back up the current \`.gst\` and faction \`.cat\` files.
2. Make sure New Recruit is using \`Ravaged_Star.gst\` revision 2 and import the generated \`*_rules.cat\` faction catalogue.
3. To print unit cards together with the glossary, choose the **Pretty Cards** export template (not only the basic roster/list print view).
4. The Pretty Cards template displays the rule names on the unit cards and has a separate rules section after the unit cards that prints the linked rule descriptions. The glossary appears at the end of the export, not repeated in full inside every unit block.
5. In the export preview, check that the rules section appears. Its individual rule blocks can be removed from the printout using the template's removable-card controls if desired.

If the Pretty Cards rules section is absent, first check that the generated faction catalogue is the one imported into the list and that its \`gameSystemRevision\` is 2. Then share the generated PDF and the helper's console output so we can distinguish missing links from an export-template issue.

## Validation

The helper was tested against a regression fixture containing multiple values of the same parameterized rule (\`Impact (1)\` and \`Impact (2)\`), multiple Fear ranges with different inch glyphs, and Reaping. A second run added no duplicate links. A live New Recruit PDF export still needs confirmation after the updated helper is used in the Builder.
