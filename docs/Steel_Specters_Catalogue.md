# Steel Specters catalogue

## Canonical New Recruit files

- Catalogue: `Steel_Specters_rules.cat` — revision 4.
- Shared game system: `Ravaged_Star.gst` — revision 10.
- Source data: `data/Steel_Specters.json`.

The catalogue contains 26 native Steel Specters units plus Yurion Lazgore as a mercenary Commander (27 selectable entries total). The native roster has 51 weapon profiles and no native Unique units. Yurion is Unique.

## Shared rule coverage

The shared system includes the concrete Steel Specters variants required for exact-name links, including Heal target/value variants, Piercing (9+, 1), Reaping (9+, 3), and Stealth (18"). Character units also carry the conditional Stealth, Stealth (6"), and Stealth (3") links.

## Current implementation status

- Commander, Core, Elite, and Support categories are linked to the shared system.
- Unit and weapon profiles and shared-rule links have been validated.
- Yurion Lazgore is available as a Commander without a separate Mercenaries force.
- Weapon-selection audit: no confirmed roster-time weapon loadout choices require interactive Builder groups. Spectral Soldiers choose ammunition when activated, so both ammunition profiles remain available as tactical options.
- MAR Turrets have a fixed five-model composition: 1 Telrathi Engineer, 2 Small Turrets, 1 Shield Generator, and 1 Large Turret. This composition is explicitly stated in the New Recruit Special Rules description; Harness Arms remain identified as Engineer-only.
- Boosts are runtime effects determined through the activation draw bag; they remain descriptive and are not represented as roster-time selections or permanent weapon modifiers. Activation-time ammunition or weapon-mode choices also remain descriptive.
- Catalogue revision 4 adds the fixed MAR Turrets composition to the Special Rules description. Static structure and profile checks have been performed; owner import testing remains part of the final faction test pass.
