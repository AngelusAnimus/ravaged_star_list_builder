# New Recruit Presentation Guide

This guide sets the display conventions for the Ravaged Star catalogues. The goal is a readable roster and Pretty Cards without making runtime game effects look like permanent equipment or abilities.

## Profile structure

- Each unit entry should expose one Unit profile with the shared characteristics in the standard order: MOV, W, DEF, LD, Models, Base Size, Unique.
- Weapon profiles should use the shared fields in this order: RNG, ATT, ACC, AP, DMG, Special Rules.
- Special Rules and Boosts are separate Abilities profiles. Keep ordinary unit rules in Special Rules and draw-bag Boost effects in Boosts.
- Include exactly one Boosts profile for each unit. Include a Special Rules profile only when the unit has one or more unit-level special rules; omit it rather than adding an empty placeholder when the source has none. Weapon-specific rules remain in the weapon profile.
- Keep the standard profile names consistent: `Special Rules` and `Boosts`. Use descriptive weapon names that match the source data and distinguish different profiles where needed.

## Permanent equipment and selectable options

- Put permanently equipped weapons on the parent unit.
- Put pre-game alternative weapons or configurations inside the appropriate required selection group. Keep each alternative's weapon profile and its option-specific rule links with that option.
- Keep common weapons and common rules on the parent when they apply to every legal configuration.
- Where units are offered at different fixed sizes, use distinct Builder-facing names such as `Valkyrs (6)` and `Valkyrs (7)`. Ensure the displayed name, Unit profile name, model count, and points agree.

## Runtime effects

The army builder does not simulate the activation draw bag or resolve the tabletop game.

- Boosts drawn during play stay in the Boosts profile. Do not make their effects always active, add roster selection groups for them, or apply them as permanent weapon modifiers.
- Choices made when a unit activates, such as ammunition or weapon modes, stay in descriptive rules text and retain all relevant weapon profiles.
- Choices made before an individual attack remain described at the timing specified by the rule; do not convert them into roster-time selections.
- For every conditional effect, state both the condition and when the effect applies. Do not leave an effect looking permanent if it is only available during a Boost, activation, attack, or other specified timing window.

## Text and card readability

- Use one concise effect per line in Special Rules and Boosts descriptions where the source rule supports that separation.
- Preserve important timing words such as `when activating`, `before each attack`, `once per activation`, `until end of round`, and `Boost 1 / Boost 2`.
- Keep range, target, and duration information with the effect it qualifies.
- Avoid duplicating a selectable choice in both static prose and a Builder selection group. The prose should explain rules the selection itself does not communicate.
- Avoid adding rule links to the parent unit when the rule applies only to one selectable option or only during a runtime condition.

## Testing a presentation change

For each changed unit, check both the roster Builder and Pretty Cards:

1. Unit name, size, model count, points, and category are readable and correct.
2. Permanent and selected weapon profiles appear in the appropriate configuration.
3. Option-specific rules do not appear as unconditional parent rules.
4. Special Rules and Boosts are clearly separated.
5. Conditional text communicates timing, target, range, and duration.

Static XML validation is necessary but does not replace this visual and behavioral review in New Recruit.
