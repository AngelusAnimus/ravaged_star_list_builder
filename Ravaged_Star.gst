<?xml version='1.0' encoding='UTF-8'?>
<gameSystem xmlns="http://www.battlescribe.net/schema/gameSystemSchema" name="Ravaged Star" id="rs000000-0000-4000-8000-000000000001" battleScribeVersion="2.03" revision="10">
  <readme>Ravaged Star homebrew game system. Revision 5 retains the canonical Universal Special Rules and includes the concrete Gorkog rule variants required for exact-name New Recruit links. and adds exact-name shared-rule entries for concrete parameterized variants found in faction profiles. Faction catalogues should link each displayed keyword variant to its exact-name shared rule using infoLinks of type="rule". The card-data spelling "Poisoned (X+)" is supported as an alias of the core-rulebook Poison rule. Unit-specific abilities and boosts remain in faction catalogues.</readme>
  <publications>
    <publication name="Ravaged Star community data (Veil-Touched v0.9.2)" id="rs000000-0000-4000-8000-0000000003fe" publisherUrl="https://ravagedstar.com" />
    <publication name="Ravaged Star Core Rulebook" id="rs000000-0000-4000-8000-0000000005f0" publisherUrl="https://ravagedstar.com" />
  </publications>
  <costTypes>
    <costType name="pts" id="rs000000-0000-4000-8000-0000000003e8" defaultCostLimit="-1" hidden="false" />
  </costTypes>
  <profileTypes>
    <profileType name="Unit" id="rs000000-0000-4000-8000-0000000003e9">
      <characteristicTypes>
        <characteristicType name="MOV" id="rs000000-0000-4000-8000-0000000003f0" />
        <characteristicType name="W" id="rs000000-0000-4000-8000-0000000003f1" />
        <characteristicType name="DEF" id="rs000000-0000-4000-8000-0000000003f2" />
        <characteristicType name="LD" id="rs000000-0000-4000-8000-0000000003f3" />
        <characteristicType name="Models" id="rs000000-0000-4000-8000-0000000003f4" />
        <characteristicType name="Base Size" id="rs000000-0000-4000-8000-0000000003f5" />
        <characteristicType name="Unique" id="rs000000-0000-4000-8000-0000000003f6" />
      </characteristicTypes>
    </profileType>
    <profileType name="Weapon" id="rs000000-0000-4000-8000-0000000003ea">
      <characteristicTypes>
        <characteristicType name="RNG" id="rs000000-0000-4000-8000-0000000003f7" />
        <characteristicType name="ATT" id="rs000000-0000-4000-8000-0000000003f8" />
        <characteristicType name="ACC" id="rs000000-0000-4000-8000-0000000003f9" />
        <characteristicType name="AP" id="rs000000-0000-4000-8000-0000000003fa" />
        <characteristicType name="DMG" id="rs000000-0000-4000-8000-0000000003fb" />
        <characteristicType name="Special Rules" id="rs000000-0000-4000-8000-0000000003fc" />
      </characteristicTypes>
    </profileType>
    <profileType name="Abilities" id="rs000000-0000-4000-8000-0000000003eb">
      <characteristicTypes>
        <characteristicType name="Description" id="rs000000-0000-4000-8000-0000000003fd" />
      </characteristicTypes>
    </profileType>
  </profileTypes>
  <categoryEntries>
    <categoryEntry name="Commander" id="rs000000-0000-4000-8000-0000000003ec" hidden="false" />
    <categoryEntry name="Core" id="rs000000-0000-4000-8000-0000000003ed" hidden="false" />
    <categoryEntry name="Elite" id="rs000000-0000-4000-8000-0000000003ee" hidden="false" />
    <categoryEntry name="Support" id="rs000000-0000-4000-8000-0000000003ef" hidden="false" />
  </categoryEntries>
  <forceEntries>
    <forceEntry name="Army Roster" id="rs000000-0000-4000-8000-0000000003ff" hidden="false">
      <categoryLinks>
        <categoryLink name="Commander" id="rs000000-0000-4000-8000-000000000400" hidden="false" primary="false" targetId="rs000000-0000-4000-8000-0000000003ec" />
        <categoryLink name="Core" id="rs000000-0000-4000-8000-000000000401" hidden="false" primary="false" targetId="rs000000-0000-4000-8000-0000000003ed" />
        <categoryLink name="Elite" id="rs000000-0000-4000-8000-000000000402" hidden="false" primary="false" targetId="rs000000-0000-4000-8000-0000000003ee" />
        <categoryLink name="Support" id="rs000000-0000-4000-8000-000000000403" hidden="false" primary="false" targetId="rs000000-0000-4000-8000-0000000003ef" />
      </categoryLinks>
    </forceEntry>
  </forceEntries>
  <sharedRules>
    <rule name="Advanced Deployment" id="rs000000-0000-4000-8000-000000000600" hidden="false">
      <description>When deploying units at the beginning of the game, this unit can be held in reserve. It is not deployed or set up on the table.

While in reserve, an activation token is still placed in the activation pool as if this unit were on the table. When an activation token of the correct type is drawn (or a boost token) this unit can perform the Redeploy (Single) action as if it had the Redeploy special rule.

Once it has deployed on the table this rule has no further effect.</description>
    </rule>
    <rule name="Anti-Armor (X+)" id="rs000000-0000-4000-8000-000000000601" hidden="false">
      <description>All Accuracy tests of X+ that succeed cannot have their AP values worsened by the Armored special rule.</description>
    </rule>
    <rule name="Armored (X)" id="rs000000-0000-4000-8000-000000000602" hidden="false">
      <description>Worsen the AP of any weapons that target this unit by X, to a minimum of 0.</description>
    </rule>
    <rule name="Assault" id="rs000000-0000-4000-8000-000000000603" hidden="false">
      <description>When a unit with a weapon with this rule makes a Charge action, they can perform a Shoot (Free) action after moving but can only fire weapons with the Assault special rule.

The target of this Shooting action must be a unit within engagement range of this unit. This ignores the regular rules that a unit cannot fire weapons at a unit within engagement range and ignores all modifiers (positive or negative).

Designer's Note: This can cause the target unit to become shaken before any Close Combat attacks are made. This is intended and should trigger rules such as Shock Assault.</description>
    </rule>
    <rule name="Battle Synergy (X&quot;)" id="rs000000-0000-4000-8000-000000000604" hidden="false">
      <description>(Aura) Friendly units within X” improve the Accuracy of their melee weapons by 1.</description>
    </rule>
    <rule name="Blast" id="rs000000-0000-4000-8000-000000000605" hidden="false">
      <description>Increase the number of Attacks of this weapon by half the number of models in the target unit (rounded down).</description>
    </rule>
    <rule name="Bloodthirsty" id="rs000000-0000-4000-8000-000000000606" hidden="false">
      <description>Once per activation, after this unit finishes a Close Combat Attack action, if there are no enemy units engaged with this unit, it can perform a Charge (Free) action, but does not add 50% to its Movement stat.</description>
    </rule>
    <rule name="Boost Only" id="rs000000-0000-4000-8000-000000000607" hidden="false">
      <description>This weapon can only be used when the unit is boosted.</description>
    </rule>
    <rule name="Bulky (X)" id="rs000000-0000-4000-8000-000000000608" hidden="false">
      <description>Counts as X models for the purposes of transports.</description>
    </rule>
    <rule name="Character" id="rs000000-0000-4000-8000-000000000609" hidden="false">
      <description>A unit with this special rule gains Stealth (6") while within 3” of a friendly unit with at least 3 models.

If this unit already had the Stealth special rule, it gains the Stealth (3") special rule instead.</description>
    </rule>
    <rule name="Close Formation" id="rs000000-0000-4000-8000-00000000060a" hidden="false">
      <description>Models in this unit must maintain a Coherency of 1” of the unit leader rather than the usual 3”.</description>
    </rule>
    <rule name="Close Volley" id="rs000000-0000-4000-8000-00000000060b" hidden="false">
      <description>If this unit is engaged with one or more enemy units, then they can ignore the normal restriction of not being allowed to use the Shoot action with this weapon. However, when firing this weapon while engaged with one or more enemy units, it worsens its Accuracy by 2, and gains the Short special rule.

If it fires at a unit within engagement range, it does not suffer any extra penalties for firing at a unit within engagement range of any other units (including the chance to hit other units on a 1 or 2).</description>
    </rule>
    <rule name="Counterstrike" id="rs000000-0000-4000-8000-00000000060c" hidden="false">
      <description>When this unit is attacked with a Close Combat Attack, every attack roll that is a 1 causes one automatic hit on the attacking unit with a Damage and AP of one of the Melee weapons of the target unit (the owner of the target unit can choose if there is more than one). If the target unit has no Melee weapons then use Damage 1 and AP 0. These attacks are resolved after the Close Combat Attack action is completed, even if the defending unit is eliminated.</description>
    </rule>
    <rule name="Crushing (X+, Y)" id="rs000000-0000-4000-8000-00000000060d" hidden="false">
      <description>All Accuracy tests of X+ that succeed increase their Damage stat to Y.

This will often end up with some of the attacks having a different damage stat than some of the other attacks. When this happens, the attacker can choose the order in which the attacks are resolved but must group all the same types of damage together.

Example: After rolling the attacks, the attackers get 3 hits at Damage 2 and 2 hits at Damage 4. The attacker can choose to have the defender roll the Defense test on either the 2 Damage 4 hits first or the 3 Damage 2 hits first.</description>
    </rule>
    <rule name="Crushing Impact" id="rs000000-0000-4000-8000-00000000060e" hidden="false">
      <description>This unit counts as having the Impact (X) rule, but the number of hits is equal to half the number of models in the target unit (rounded down, but minimum 1), and all hits are Damage 1 and AP 2.</description>
    </rule>
    <rule name="Degrades" id="rs000000-0000-4000-8000-00000000060f" hidden="false">
      <description>If this unit is depleted, worsen its Move and the Accuracy of all its weapons by 2.</description>
    </rule>
    <rule name="Explodes (X&quot;)" id="rs000000-0000-4000-8000-000000000610" hidden="false">
      <description>When a model from this unit is destroyed, before removing the model roll a number of d10s equal to the Wounds of that model.

For every 9+, all other units within X” that are visible to the exploding model (and any embarked units if this unit has the Transport special rule) suffer an automatic hit at Damage 1 and AP 1 that has the Ignores Cover special rule.

If the exploding model has the Large special rule, increase the AP to 2.

If the exploding model has the Huge special rule, increase the Damage to 2 and the AP to 2.</description>
    </rule>
    <rule name="Fear (X&quot;)" id="rs000000-0000-4000-8000-000000000611" hidden="false">
      <description>(Aura) Enemy units within X” worsen their Leadership by 2.</description>
    </rule>
    <rule name="Fly" id="rs000000-0000-4000-8000-000000000612" hidden="false">
      <description>When moving, this unit can ignore intervening models and terrain as if they were not there.

If the unit moves up or down any number of levels, the unit leader must end its move wholly within its Movement stat of where it started (measuring diagonally).</description>
    </rule>
    <rule name="Heal (Unit Type or Name, X)" id="rs000000-0000-4000-8000-000000000613" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Unit Type or Name within 3” by choosing one of the following:

• Restore up to X lost wounds to one model from that unit.

• Return up to X wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Heavy Impact (X)" id="rs000000-0000-4000-8000-000000000614" hidden="false">
      <description>This model counts as having the Impact (X) special rule, but each hit counts as having Damage 2 and AP 2.</description>
    </rule>
    <rule name="Huge" id="rs000000-0000-4000-8000-000000000615" hidden="false">
      <description>Each model in this unit counts as 5 models for all rules purposes and has access to the Bulldoze (Double) action. Huge units cannot be moved through or Bulldozed.</description>
    </rule>
    <rule name="Ignores Cover" id="rs000000-0000-4000-8000-000000000616" hidden="false">
      <description>Target units do not get the benefits of Light or Heavy Cover from weapons with this special rule.</description>
    </rule>
    <rule name="Impact (X)" id="rs000000-0000-4000-8000-000000000617" hidden="false">
      <description>After completing a Charge or a Bulldoze action this model deals X automatic hits with a Damage of 1 and AP of 0 to one of the following:

• One enemy unit engaged with this unit.

• One enemy unit that was displaced or bulldozed by this unit.

In either case the player controlling the unit with this special rule is the one who decides which unit is hit (if there are two or more units to choose from).

Designer's Note: This can cause the target unit to become shaken before any Close Combat attacks are made. This is intended and should trigger rules such as Shock Assault.</description>
    </rule>
    <rule name="Inspiring (X&quot;)" id="rs000000-0000-4000-8000-000000000618" hidden="false">
      <description>(Aura) Friendly units within X” ignore any negative modifiers to their Leadership.</description>
    </rule>
    <rule name="Large" id="rs000000-0000-4000-8000-000000000619" hidden="false">
      <description>Each model in this unit counts as 3 models for all rules purposes and has access to the Bulldoze (Double) action. Large units cannot be moved through or Bulldozed.</description>
    </rule>
    <rule name="Leaderless" id="rs000000-0000-4000-8000-00000000061a" hidden="false">
      <description>This unit does not have a unit leader.

Instead, every time this unit performs any action, or interacts in any way in the game that requires knowing which model is the unit leader (including when deciding which objectives a unit controls), the controlling player nominates any model from this unit to count as the unit leader for the duration of that action or interaction.

When nominating a unit leader, the unit must be in coherency. If choosing a specific model to be the unit leader would cause the unit to be out of coherency then that model cannot be chosen.

Designer’s Note: It is intended that when moving, you can “hop” models in front of the unit leader to gain extra movement. Units with Leaderless have already had their Movement stat lowered to account for this.</description>
    </rule>
    <rule name="Loadout (X, Y)" id="rs000000-0000-4000-8000-00000000061b" hidden="false">
      <description>This unit does not have access to all the weapons on their card. They automatically have X and may choose Y additional weapons. Any other weapons are not usable. The player must make this decision before deployment.</description>
    </rule>
    <rule name="Multi-Fire (X)" id="rs000000-0000-4000-8000-00000000061c" hidden="false">
      <description>When using the Shoot action this unit may choose X weapons per model to fire instead of just one. If the weapons have different profiles, resolve each weapon separately.</description>
    </rule>
    <rule name="Nova (X)" id="rs000000-0000-4000-8000-00000000061d" hidden="false">
      <description>When firing this weapon, it can be fired at up to X enemy units within range. Resolve each attack separately.

Designer's Note: These attacks are not “split” between targets, but instead are each a new attack against each target, using the full number of attacks, and all modifiers for each attack.</description>
    </rule>
    <rule name="Options" id="rs000000-0000-4000-8000-00000000061e" hidden="false">
      <description>This unit has different passive bonuses or special rules depending on which model is picked to be the unit leader. The player must make this decision before deployment.</description>
    </rule>
    <rule name="Parry (X)" id="rs000000-0000-4000-8000-00000000061f" hidden="false">
      <description>Worsen the Accuracy of melee weapons by X that target this unit.</description>
    </rule>
    <rule name="Piercing (X+, Y)" id="rs000000-0000-4000-8000-000000000620" hidden="false">
      <description>All Accuracy tests of X+ that succeed increase this weapon's AP to Y for that hit.</description>
    </rule>
    <rule name="Point Blank (X)" id="rs000000-0000-4000-8000-000000000621" hidden="false">
      <description>When firing this weapon within its Short Range, increase its Attacks stat by X.</description>
    </rule>
    <rule name="Poison (X+)" id="rs000000-0000-4000-8000-000000000622" hidden="false">
      <description>All Accuracy tests of X+ that succeed cause the target to automatically fail Defense tests against those hits unless the target has the Armored special rule.</description>
    </rule>
    <rule name="Precision" id="rs000000-0000-4000-8000-000000000623" hidden="false">
      <description>This weapon ignores the Stealth special rule of any unit that it targets with a ranged attack.</description>
    </rule>
    <rule name="Rallying (X&quot;)" id="rs000000-0000-4000-8000-000000000624" hidden="false">
      <description>(Aura) This unit may perform an Interact (Single) action to allow all other affected friendly units that are shaken to immediately take a Leadership test, removing their shaken status if they succeed.</description>
    </rule>
    <rule name="Reaping (X+, Y)" id="rs000000-0000-4000-8000-000000000625" hidden="false">
      <description>All Accuracy tests of X+ that succeed cause Y hits instead of 1. These additional hits are added to the hit pool at the same value as the dice that triggered them (so a 9+ adds an extra “9” to the pool).</description>
    </rule>
    <rule name="Redeploy" id="rs000000-0000-4000-8000-000000000626" hidden="false">
      <description>This unit may perform a Redeploy (Single) action: Remove this unit from the table and set up the unit leader anywhere on the table more than 8” away from any enemy units. All remaining models in this unit are then placed in coherency as usual but must also be placed more than 8” away from any enemy units.</description>
    </rule>
    <rule name="Scout (X&quot;)" id="rs000000-0000-4000-8000-000000000627" hidden="false">
      <description>After deployment, but before the first game round, this unit can perform a Move (Free) action, counting their Movement stat as X”.

No models in the unit can end movement within 12” of an enemy unit.

If both players have units with Scout, then roll-off. Starting with the winner of the roll-off, both players take turns making their Scout moves.</description>
    </rule>
    <rule name="Shock Assault" id="rs000000-0000-4000-8000-000000000628" hidden="false">
      <description>Improve the Accuracy and AP of all melee weapons equipped by models with this rule by 1 when attacking a unit that is shaken.</description>
    </rule>
    <rule name="Short" id="rs000000-0000-4000-8000-000000000629" hidden="false">
      <description>This weapon can only be fired at Short Range.</description>
    </rule>
    <rule name="Skirmisher" id="rs000000-0000-4000-8000-00000000062a" hidden="false">
      <description>After completing a Shoot action this unit can immediately perform a Move (Free) action.</description>
    </rule>
    <rule name="Sniper" id="rs000000-0000-4000-8000-00000000062b" hidden="false">
      <description>When firing a weapon with this special rule, ignore modifiers for firing at Medium and Long ranges.</description>
    </rule>
    <rule name="Stalwart" id="rs000000-0000-4000-8000-00000000062c" hidden="false">
      <description>This unit's Leadership can never be worsened in any way.</description>
    </rule>
    <rule name="Stealth (X&quot;)" id="rs000000-0000-4000-8000-00000000062d" hidden="false">
      <description>This unit cannot be targeted by ranged weapons or attacks more than X” away.

Enemy units that target this unit within X” worsen the Accuracy of all ranged weapons by 2.</description>
    </rule>
    <rule name="Stun" id="rs000000-0000-4000-8000-00000000062e" hidden="false">
      <description>After resolving this weapon's attacks, if it scored at least one hit, then the target unit must take a Leadership test. If it fails the Leadership test, it becomes shaken. This has no effect on a unit that is already shaken. This is in addition to the Leadership test required for becoming depleted.</description>
    </rule>
    <rule name="Swift" id="rs000000-0000-4000-8000-00000000062f" hidden="false">
      <description>When performing the Charge, Run, or Bulldoze action, this unit doubles their Movement stat instead of adding 50%.</description>
    </rule>
    <rule name="Target Coordination (X&quot;)" id="rs000000-0000-4000-8000-000000000630" hidden="false">
      <description>(Aura) Friendly units within X” improve the Accuracy of their ranged weapons by 1.</description>
    </rule>
    <rule name="Target Lock (X&quot;)" id="rs000000-0000-4000-8000-000000000631" hidden="false">
      <description>(Aura) All friendly units' ranged weapons gain the Ignores Cover special rule when targeting units that are affected by this aura, as long as the unit leader from this unit can see the target units.</description>
    </rule>
    <rule name="Transport (X)" id="rs000000-0000-4000-8000-000000000632" hidden="false">
      <description>This unit can transport up to X models that do not have the Large or Huge special rules. A unit cannot be split between being transported and not being transported. A unit being transported is said to be embarked.

Embarked units do not count as being on the table, and no activation token is placed in the pool for them.

Friendly units can begin the game embarked in friendly transports.

A friendly unit can embark (as an Interact (Single) action) on a Transport if a unit leader is within 2” of this unit, and there is sufficient Transport capacity.

A Transport can disembark any number of transported units (as an Interact (Single) action) by placing the unit leader within 2” and the rest in coherency.

Any models that cannot be placed when disembarking are destroyed.

Once a unit has disembarked, if it has not yet acted this game round, place an activation token in the activation pool matching the disembarked unit's type.

If a model with this rule is destroyed, before removing the Transport, disembark (as an Interact (Free) Action) all units inside. All units that disembark from a destroyed model must immediately take a Leadership test, worsening their Leadership by 2 (this stacks with Fear). On a failure, this unit becomes shaken.</description>
    </rule>
    <rule name="Volley Fire" id="rs000000-0000-4000-8000-000000000633" hidden="false">
      <description>This weapon may fire at enemy units that are not in Line of Sight. If it does so, the target unit counts as being in Heavy Cover and this unit cannot benefit from the Focus action.</description>
    </rule>
    <rule name="Stacking Special Rules" id="rs000000-0000-4000-8000-000000000634" hidden="false">
      <description>If a unit is affected by two or more special rules with the same name, it is only affected by the special rule once. If the special rules have varying strengths, the unit is affected by the more powerful version.</description>
    </rule>
    <rule name="Auras" id="rs000000-0000-4000-8000-000000000635" hidden="false">
      <description>Some special rules have (Aura) in their description. A unit is affected by an Aura while one or more models are in range of the unit’s leader with the Aura. A unit is never affected by its own Aura. A unit with an Aura that is shaken has that Aura disabled while they are shaken.</description>
    </rule>
    <rule name="Anti-Armor (7+)" id="8c77c404-306a-58df-9a25-5038cd39e0ac" hidden="false">
      <description>All Accuracy tests of 7+ that succeed cannot have their AP values worsened by the Armored special rule.</description>
    </rule>
    <rule name="Anti-Armor (8+)" id="be3d5976-9859-580f-a9fc-96f6130c7e30" hidden="false">
      <description>All Accuracy tests of 8+ that succeed cannot have their AP values worsened by the Armored special rule.</description>
    </rule>
    <rule name="Anti-Armor (9+)" id="2ddd1bc5-4a49-5219-b139-61f2018547b6" hidden="false">
      <description>All Accuracy tests of 9+ that succeed cannot have their AP values worsened by the Armored special rule.</description>
    </rule>
    <rule name="Armored (1)" id="6a0c5499-e76b-5485-8ab6-315ce634844f" hidden="false">
      <description>Worsen the AP of any weapons that target this unit by 1, to a minimum of 0.</description>
    </rule>
    <rule name="Armored (2)" id="15ae9a3b-f4c6-51bb-ac9e-d070fea26015" hidden="false">
      <description>Worsen the AP of any weapons that target this unit by 2, to a minimum of 0.</description>
    </rule>
    <rule name="Armored (3)" id="01f3e7da-d623-51f5-a3e2-5930d1013b16" hidden="false">
      <description>Worsen the AP of any weapons that target this unit by 3, to a minimum of 0.</description>
    </rule>
    <rule name="Battle Synergy (12&quot;)" id="5f36a9eb-3882-5b4f-84f5-5ae884849a0c" hidden="false">
      <description>(Aura) Friendly units within 12” improve the Accuracy of their melee weapons by 1.</description>
    </rule>
    <rule name="Bulky (2)" id="a52fb7d9-8a34-52b5-9091-47ac3288392d" hidden="false">
      <description>Counts as 2 models for the purposes of transports.</description>
    </rule>
    <rule name="Bulky (3)" id="302ca9fd-6f15-52ee-b08c-74c3e823da16" hidden="false">
      <description>Counts as 3 models for the purposes of transports.</description>
    </rule>
    <rule name="Crushing (7+, 3)" id="ba5706b6-638e-56b7-85e3-9095969f2f76" hidden="false">
      <description>All Accuracy tests of 7+ that succeed increase their Damage stat to 3.

This will often end up with some of the attacks having a different damage stat than some of the other attacks. When this happens, the attacker can choose the order in which the attacks are resolved but must group all the same types of damage together.

Example: After rolling the attacks, the attackers get 3 hits at Damage 2 and 2 hits at Damage 4. The attacker can choose to have the defender roll the Defense test on either the 2 Damage 4 hits first or the 3 Damage 2 hits first.</description>
    </rule>
    <rule name="Crushing (8+, 4)" id="0c02a9c1-1982-5ef3-a596-893a82e4c9e9" hidden="false">
      <description>All Accuracy tests of 8+ that succeed increase their Damage stat to 4.

This will often end up with some of the attacks having a different damage stat than some of the other attacks. When this happens, the attacker can choose the order in which the attacks are resolved but must group all the same types of damage together.

Example: After rolling the attacks, the attackers get 3 hits at Damage 2 and 2 hits at Damage 4. The attacker can choose to have the defender roll the Defense test on either the 2 Damage 4 hits first or the 3 Damage 2 hits first.</description>
    </rule>
    <rule name="Crushing (8+, 5)" id="2b3c333d-7af0-5043-987b-625536ec46dc" hidden="false">
      <description>All Accuracy tests of 8+ that succeed increase their Damage stat to 5.

This will often end up with some of the attacks having a different damage stat than some of the other attacks. When this happens, the attacker can choose the order in which the attacks are resolved but must group all the same types of damage together.

Example: After rolling the attacks, the attackers get 3 hits at Damage 2 and 2 hits at Damage 4. The attacker can choose to have the defender roll the Defense test on either the 2 Damage 4 hits first or the 3 Damage 2 hits first.</description>
    </rule>
    <rule name="Explodes (3&quot;)" id="9d8b8eb8-29f4-5c35-a0be-1d8e58193259" hidden="false">
      <description>When a model from this unit is destroyed, before removing the model roll a number of d10s equal to the Wounds of that model.

For every 9+, all other units within 3” that are visible to the exploding model (and any embarked units if this unit has the Transport special rule) suffer an automatic hit at Damage 1 and AP 1 that has the Ignores Cover special rule.

If the exploding model has the Large special rule, increase the AP to 2.

If the exploding model has the Huge special rule, increase the Damage to 2 and the AP to 2.</description>
    </rule>
    <rule name="Explodes (6&quot;)" id="2f9c26b0-c2b8-52e0-aaee-cb02faaaa36e" hidden="false">
      <description>When a model from this unit is destroyed, before removing the model roll a number of d10s equal to the Wounds of that model.

For every 9+, all other units within 6” that are visible to the exploding model (and any embarked units if this unit has the Transport special rule) suffer an automatic hit at Damage 1 and AP 1 that has the Ignores Cover special rule.

If the exploding model has the Large special rule, increase the AP to 2.

If the exploding model has the Huge special rule, increase the Damage to 2 and the AP to 2.</description>
    </rule>
    <rule name="Fear (12&quot;)" id="c66796dc-ac0a-5ead-92a1-ff26ea7230d4" hidden="false">
      <description>(Aura) Enemy units within 12” worsen their Leadership by 2.</description>
    </rule>
    <rule name="Fear (6&quot;)" id="394b726f-8f8f-5eaf-bdd9-7338fc792e38" hidden="false">
      <description>(Aura) Enemy units within 6” worsen their Leadership by 2.</description>
    </rule>
    <rule name="Heavy Impact (1)" id="22df972d-8c07-5574-9f0a-5970660b86a5" hidden="false">
      <description>This model counts as having the Impact (1) special rule, but each hit counts as having Damage 2 and AP 2.</description>
    </rule>
    <rule name="Heavy Impact (2)" id="40ac09f1-af7a-5dbb-97aa-9339125eb3ca" hidden="false">
      <description>This model counts as having the Impact (2) special rule, but each hit counts as having Damage 2 and AP 2.</description>
    </rule>
    <rule name="Heavy Impact (3)" id="45e2a1f0-b525-5e73-a8fa-4bf328abf7ba" hidden="false">
      <description>This model counts as having the Impact (3) special rule, but each hit counts as having Damage 2 and AP 2.</description>
    </rule>
    <rule name="Heavy Impact (5)" id="35a902d7-1576-5004-be41-23c454a62b2a" hidden="false">
      <description>This model counts as having the Impact (5) special rule, but each hit counts as having Damage 2 and AP 2.</description>
    </rule>
    <rule name="Impact (1)" id="ae5c0efc-05a4-5ff5-a2ff-e934f79c271b" hidden="false">
      <description>After completing a Charge or a Bulldoze action this model deals 1 automatic hits with a Damage of 1 and AP of 0 to one of the following:

• One enemy unit engaged with this unit.

• One enemy unit that was displaced or bulldozed by this unit.

In either case the player controlling the unit with this special rule is the one who decides which unit is hit (if there are two or more units to choose from).

Designer's Note: This can cause the target unit to become shaken before any Close Combat attacks are made. This is intended and should trigger rules such as Shock Assault.</description>
    </rule>
    <rule name="Impact (2)" id="8508ce2d-23fc-576e-97ca-a0eec144c788" hidden="false">
      <description>After completing a Charge or a Bulldoze action this model deals 2 automatic hits with a Damage of 1 and AP of 0 to one of the following:

• One enemy unit engaged with this unit.

• One enemy unit that was displaced or bulldozed by this unit.

In either case the player controlling the unit with this special rule is the one who decides which unit is hit (if there are two or more units to choose from).

Designer's Note: This can cause the target unit to become shaken before any Close Combat attacks are made. This is intended and should trigger rules such as Shock Assault.</description>
    </rule>
    <rule name="Impact (3)" id="a897bb80-19b5-5dda-a537-04acf4b0adf2" hidden="false">
      <description>After completing a Charge or a Bulldoze action this model deals 3 automatic hits with a Damage of 1 and AP of 0 to one of the following:

• One enemy unit engaged with this unit.

• One enemy unit that was displaced or bulldozed by this unit.

In either case the player controlling the unit with this special rule is the one who decides which unit is hit (if there are two or more units to choose from).

Designer's Note: This can cause the target unit to become shaken before any Close Combat attacks are made. This is intended and should trigger rules such as Shock Assault.</description>
    </rule>
    <rule name="Impact (4)" id="79c7ac67-4068-5bfb-992b-57afde28395e" hidden="false">
      <description>After completing a Charge or a Bulldoze action this model deals 4 automatic hits with a Damage of 1 and AP of 0 to one of the following:

• One enemy unit engaged with this unit.

• One enemy unit that was displaced or bulldozed by this unit.

In either case the player controlling the unit with this special rule is the one who decides which unit is hit (if there are two or more units to choose from).

Designer's Note: This can cause the target unit to become shaken before any Close Combat attacks are made. This is intended and should trigger rules such as Shock Assault.</description>
    </rule>
    <rule name="Impact (5)" id="185cbb54-2435-5230-b2f2-96d2246eba05" hidden="false">
      <description>After completing a Charge or a Bulldoze action this model deals 5 automatic hits with a Damage of 1 and AP of 0 to one of the following:

• One enemy unit engaged with this unit.

• One enemy unit that was displaced or bulldozed by this unit.

In either case the player controlling the unit with this special rule is the one who decides which unit is hit (if there are two or more units to choose from).

Designer's Note: This can cause the target unit to become shaken before any Close Combat attacks are made. This is intended and should trigger rules such as Shock Assault.</description>
    </rule>
    <rule name="Impact (6)" id="2bc7af15-a9cb-55a4-95df-f79e4743d215" hidden="false">
      <description>After completing a Charge or a Bulldoze action this model deals 6 automatic hits with a Damage of 1 and AP of 0 to one of the following:

• One enemy unit engaged with this unit.

• One enemy unit that was displaced or bulldozed by this unit.

In either case the player controlling the unit with this special rule is the one who decides which unit is hit (if there are two or more units to choose from).

Designer's Note: This can cause the target unit to become shaken before any Close Combat attacks are made. This is intended and should trigger rules such as Shock Assault.</description>
    </rule>
    <rule name="Inspiring (12&quot;)" id="687ae43c-d592-573a-8bb3-d04405bbe8e3" hidden="false">
      <description>(Aura) Friendly units within 12” ignore any negative modifiers to their Leadership.</description>
    </rule>
    <rule name="Inspiring (6&quot;)" id="f21e0c0e-8133-5120-bf7b-457362e88e2c" hidden="false">
      <description>(Aura) Friendly units within 6” ignore any negative modifiers to their Leadership.</description>
    </rule>
    <rule name="Multi-fire (2)" id="309d542a-c1c0-505b-8674-9e79cd8fab1a" hidden="false">
      <description>When using the Shoot action this unit may choose 2 weapons per model to fire instead of just one. If the weapons have different profiles, resolve each weapon separately.</description>
    </rule>
    <rule name="Nova (2)" id="fadf2482-5a84-5123-a35d-53eb83bc7597" hidden="false">
      <description>When firing this weapon, it can be fired at up to 2 enemy units within range. Resolve each attack separately.

Designer's Note: These attacks are not “split” between targets, but instead are each a new attack against each target, using the full number of attacks, and all modifiers for each attack.</description>
    </rule>
    <rule name="Nova (4)" id="37f7e452-95f5-5cc1-85bf-d46437b9eac5" hidden="false">
      <description>When firing this weapon, it can be fired at up to 4 enemy units within range. Resolve each attack separately.

Designer's Note: These attacks are not “split” between targets, but instead are each a new attack against each target, using the full number of attacks, and all modifiers for each attack.</description>
    </rule>
    <rule name="Parry (1)" id="dcffadf8-8ca8-506a-b3f5-ab35e257d3fc" hidden="false">
      <description>Worsen the Accuracy of melee weapons by 1 that target this unit.</description>
    </rule>
    <rule name="Piercing (6+, 3)" id="02a5e852-d907-5b13-a15c-ead576a5ad39" hidden="false">
      <description>All Accuracy tests of 6+ that succeed increase this weapon's AP to 3 for that hit.</description>
    </rule>
    <rule name="Piercing (7+, 2)" id="1988013a-98cb-5274-99a9-e01c78bedbe1" hidden="false">
      <description>All Accuracy tests of 7+ that succeed increase this weapon's AP to 2 for that hit.</description>
    </rule>
    <rule name="Piercing (7+, 3)" id="27178269-830a-5af8-9e53-4ca8246823e2" hidden="false">
      <description>All Accuracy tests of 7+ that succeed increase this weapon's AP to 3 for that hit.</description>
    </rule>
    <rule name="Piercing (7+, 4)" id="aff4a149-0dc6-55f4-9cab-92e3549fcc47" hidden="false">
      <description>All Accuracy tests of 7+ that succeed increase this weapon's AP to 4 for that hit.</description>
    </rule>
    <rule name="Piercing (8+, 2)" id="d518e0f5-318d-5c46-92b0-264ce9d0da83" hidden="false">
      <description>All Accuracy tests of 8+ that succeed increase this weapon's AP to 2 for that hit.</description>
    </rule>
    <rule name="Piercing (8+, 3)" id="bba2b453-b611-5417-a26c-f7b975bde9f8" hidden="false">
      <description>All Accuracy tests of 8+ that succeed increase this weapon's AP to 3 for that hit.</description>
    </rule>
    <rule name="Piercing (8+, 4)" id="384f3c90-9dde-5958-9449-d116267fc667" hidden="false">
      <description>All Accuracy tests of 8+ that succeed increase this weapon's AP to 4 for that hit.</description>
    </rule>
    <rule name="Piercing (9+, 2)" id="f1877754-0259-56d6-b156-7c288f1e3dcb" hidden="false">
      <description>All Accuracy tests of 9+ that succeed increase this weapon's AP to 2 for that hit.</description>
    </rule>
    <rule name="Piercing (9+, 3)" id="3a0cc7ef-fb13-55ef-bcef-d0de29030510" hidden="false">
      <description>All Accuracy tests of 9+ that succeed increase this weapon's AP to 3 for that hit.</description>
    </rule>
    <rule name="Point Blank (1)" id="bf31031d-7517-5377-b511-0269834dcea7" hidden="false">
      <description>When firing this weapon within its Short Range, increase its Attacks stat by 1.</description>
    </rule>
    <rule name="Point Blank (2)" id="0c2d1965-ede2-5bf1-98e8-f82163171637" hidden="false">
      <description>When firing this weapon within its Short Range, increase its Attacks stat by 2.</description>
    </rule>
    <rule name="Point Blank (5)" id="0e24ec46-6ee6-5912-aadf-a0e8215bbb09" hidden="false">
      <description>When firing this weapon within its Short Range, increase its Attacks stat by 5.</description>
    </rule>
    <rule name="Poison (8+)" id="6d322d42-70b6-55c2-86a1-9cd10e205b68" hidden="false">
      <description>All Accuracy tests of 8+ that succeed cause the target to automatically fail Defense tests against those hits unless the target has the Armored special rule.</description>
    </rule>
    <rule name="Poison (9+)" id="05e4f8f5-a0f8-5209-89a7-38ee5d3cf3c8" hidden="false">
      <description>All Accuracy tests of 9+ that succeed cause the target to automatically fail Defense tests against those hits unless the target has the Armored special rule.</description>
    </rule>
    <rule name="Poisoned (7+)" id="86485be5-5106-54e2-972c-e2b806dbd86a" hidden="false">
      <description>All Accuracy tests of 7+ that succeed cause the target to automatically fail Defense tests against those hits unless the target has the Armored special rule.</description>
    </rule>
    <rule name="Poisoned (8+)" id="8fd948ce-0531-5ab9-8337-d74fab9eb5f0" hidden="false">
      <description>All Accuracy tests of 8+ that succeed cause the target to automatically fail Defense tests against those hits unless the target has the Armored special rule.</description>
    </rule>
    <rule name="Reaping (6+, 2)" id="1bdcb85a-5bd5-5c75-b9ad-9547674d8ac4" hidden="false">
      <description>All Accuracy tests of 6+ that succeed cause 2 hits instead of 1. These additional hits are added to the hit pool at the same value as the dice that triggered them (so a 9+ adds an extra “9” to the pool).</description>
    </rule>
    <rule name="Reaping (6+, 3)" id="116b29c3-53ad-59a6-8b76-487444459027" hidden="false">
      <description>All Accuracy tests of 6+ that succeed cause 3 hits instead of 1. These additional hits are added to the hit pool at the same value as the dice that triggered them (so a 9+ adds an extra “9” to the pool).</description>
    </rule>
    <rule name="Reaping (7+, 2)" id="dde1b76c-8029-5170-bb8a-2a805b743d9d" hidden="false">
      <description>All Accuracy tests of 7+ that succeed cause 2 hits instead of 1. These additional hits are added to the hit pool at the same value as the dice that triggered them (so a 9+ adds an extra “9” to the pool).</description>
    </rule>
    <rule name="Reaping (8+, 2)" id="076344b9-4758-5ca2-8507-25f73a279ee7" hidden="false">
      <description>All Accuracy tests of 8+ that succeed cause 2 hits instead of 1. These additional hits are added to the hit pool at the same value as the dice that triggered them (so a 9+ adds an extra “9” to the pool).</description>
    </rule>
    <rule name="Reaping (8+, 3)" id="c3618e03-e278-57c7-aecd-f2fb71223a22" hidden="false">
      <description>All Accuracy tests of 8+ that succeed cause 3 hits instead of 1. These additional hits are added to the hit pool at the same value as the dice that triggered them (so a 9+ adds an extra “9” to the pool).</description>
    </rule>
    <rule name="Reaping (9+, 2)" id="31a90882-8a70-5749-9a03-f604e327e1f7" hidden="false">
      <description>All Accuracy tests of 9+ that succeed cause 2 hits instead of 1. These additional hits are added to the hit pool at the same value as the dice that triggered them (so a 9+ adds an extra “9” to the pool).</description>
    </rule>
    <rule name="Target Coordination (12&quot;)" id="72c9188b-04b2-5068-be7c-f893a9c99eb3" hidden="false">
      <description>(Aura) Friendly units within 12” improve the Accuracy of their ranged weapons by 1.</description>
    </rule>
    <rule name="Transport (14)" id="fe097432-689d-5e68-a01e-67ee08e61062" hidden="false">
      <description>This unit can transport up to 14 models that do not have the Large or Huge special rules. A unit cannot be split between being transported and not being transported. A unit being transported is said to be embarked.

Embarked units do not count as being on the table, and no activation token is placed in the pool for them.

Friendly units can begin the game embarked in friendly transports.

A friendly unit can embark (as an Interact (Single) action) on a Transport if a unit leader is within 2” of this unit, and there is sufficient Transport capacity.

A Transport can disembark any number of transported units (as an Interact (Single) action) by placing the unit leader within 2” and the rest in coherency.

Any models that cannot be placed when disembarking are destroyed.

Once a unit has disembarked, if it has not yet acted this game round, place an activation token in the activation pool matching the disembarked unit's type.

If a model with this rule is destroyed, before removing the Transport, disembark (as an Interact (Free) Action) all units inside. All units that disembark from a destroyed model must immediately take a Leadership test, worsening their Leadership by 2 (this stacks with Fear). On a failure, this unit becomes shaken.</description>
    </rule>
    <rule name="Transport (18)" id="c6b3bf7a-de62-5307-9b97-7366ed4b53a6" hidden="false">
      <description>This unit can transport up to 18 models that do not have the Large or Huge special rules. A unit cannot be split between being transported and not being transported. A unit being transported is said to be embarked.

Embarked units do not count as being on the table, and no activation token is placed in the pool for them.

Friendly units can begin the game embarked in friendly transports.

A friendly unit can embark (as an Interact (Single) action) on a Transport if a unit leader is within 2” of this unit, and there is sufficient Transport capacity.

A Transport can disembark any number of transported units (as an Interact (Single) action) by placing the unit leader within 2” and the rest in coherency.

Any models that cannot be placed when disembarking are destroyed.

Once a unit has disembarked, if it has not yet acted this game round, place an activation token in the activation pool matching the disembarked unit's type.

If a model with this rule is destroyed, before removing the Transport, disembark (as an Interact (Free) Action) all units inside. All units that disembark from a destroyed model must immediately take a Leadership test, worsening their Leadership by 2 (this stacks with Fear). On a failure, this unit becomes shaken.</description>
    </rule>
      <rule name="Heal (Core, 6)" id="rs000000-0000-4000-8000-000000001100" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Core within 3” by choosing one of the following:

• Restore up to 6 lost wounds to one model from that unit.

• Return up to 6 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Scout (6&quot;)" id="rs000000-0000-4000-8000-000000001101" hidden="false">
      <description>After deployment, but before the first game round, this unit can perform a Move (Free) action, counting their Movement stat as 6”.

No models in the unit can end movement within 12” of an enemy unit.

If both players have units with Scout, then roll-off. Starting with the winner of the roll-off, both players take turns making their Scout moves.</description>
    </rule>
    <rule name="Heal (Razorspawn, 5)" id="rs000000-0000-4000-8000-000000001102" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Razorspawn within 3” by choosing one of the following:

• Restore up to 5 lost wounds to one model from that unit.

• Return up to 5 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Heal (Grudge-Mite, 4)" id="rs000000-0000-4000-8000-000000001103" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Grudge-Mite within 3” by choosing one of the following:

• Restore up to 4 lost wounds to one model from that unit.

• Return up to 4 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Heal (Armored Grudge-Mite, 4)" id="rs000000-0000-4000-8000-000000001104" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Armored Grudge-Mite within 3” by choosing one of the following:

• Restore up to 4 lost wounds to one model from that unit.

• Return up to 4 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Transport (12)" id="rs000000-0000-4000-8000-000000001105" hidden="false">
      <description>This unit can transport up to 12 models that do not have the Large or Huge special rules. A unit cannot be split between being transported and not being transported. A unit being transported is said to be embarked.

Embarked units do not count as being on the table, and no activation token is placed in the pool for them.

Friendly units can begin the game embarked in friendly transports.

A friendly unit can embark (as an Interact (Single) action) on a Transport if a unit leader is within 2” of this unit, and there is sufficient Transport capacity.

A Transport can disembark any number of transported units (as an Interact (Single) action) by placing the unit leader within 2” and the rest in coherency.

Any models that cannot be placed when disembarking are destroyed.

Once a unit has disembarked, if it has not yet acted this game round, place an activation token in the activation pool matching the disembarked unit's type.

If a model with this rule is destroyed, before removing the Transport, disembark (as an Interact (Free) Action) all units inside. All units that disembark from a destroyed model must immediately take a Leadership test, worsening their Leadership by 2 (this stacks with Fear). On a failure, this unit becomes shaken.</description>
    </rule>
    <rule name="Heal (Fleshseeker, 4)" id="rs000000-0000-4000-8000-000000001106" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Fleshseeker within 3” by choosing one of the following:

• Restore up to 4 lost wounds to one model from that unit.

• Return up to 4 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Stealth (12&quot;)" id="rs000000-0000-4000-8000-000000001107" hidden="false">
      <description>This unit cannot be targeted by ranged weapons or attacks more than 12” away.

Enemy units that target this unit within 12” worsen the Accuracy of all ranged weapons by 2.</description>
    </rule>
    <rule name="Explodes (1&quot;)" id="rs000000-0000-4000-8000-000000001108" hidden="false">
      <description>When a model from this unit is destroyed, before removing the model roll a number of d10s equal to the Wounds of that model.

For every 9+, all other units within 1” that are visible to the exploding model (and any embarked units if this unit has the Transport special rule) suffer an automatic hit at Damage 1 and AP 1 that has the Ignores Cover special rule.

If the exploding model has the Large special rule, increase the AP to 2.

If the exploding model has the Huge special rule, increase the Damage to 2 and the AP to 2.</description>
    </rule>
    <rule name="Target Lock (12&quot;)" id="rs000000-0000-4000-8000-000000001109" hidden="false">
      <description>(Aura) All friendly units' ranged weapons gain the Ignores Cover special rule when targeting units that are affected by this aura, as long as the unit leader from this unit can see the target units.</description>
    </rule>
    <rule name="Parry (2)" id="rs000000-0000-4000-8000-00000000110a" hidden="false">
      <description>Worsen the Accuracy of melee weapons by 2 that target this unit.</description>
    </rule>
    <rule name="Stealth (3&quot;)" id="rs000000-0000-4000-8000-00000000110b" hidden="false">
      <description>This unit cannot be targeted by ranged weapons or attacks more than 3” away.

Enemy units that target this unit within 3” worsen the Accuracy of all ranged weapons by 2.</description>
    </rule>
    <rule name="Bulky (4)" id="rs000000-0000-4000-8000-00000000110c" hidden="false">
      <description>Counts as 4 models for the purposes of transports.</description>
    </rule>
    <rule name="Poison (7+)" id="rs000000-0000-4000-8000-00000000110d" hidden="false">
      <description>All Accuracy tests of 7+ that succeed cause the target to automatically fail Defense tests against those hits unless the target has the Armored special rule.</description>
    </rule>
      <rule name="Crushing (8+, 2)" id="b21a6ed7-2f17-4a1d-9c6e-8d0df1d80001" hidden="false">
      <description>All Accuracy tests of 8+ that succeed increase their Damage stat to 2.

This will often end up with some of the attacks having a different damage stat than some of the other attacks. When this happens, the attacker can choose the order in which the attacks are resolved but must group all the same types of damage together.

Example: After rolling the attacks, the attackers get 3 hits at Damage 2 and 2 hits at Damage 4. The attacker can choose to have the defender roll the Defense test on either the 2 Damage 4 hits first or the 3 Damage 2 hits first.</description>
    </rule>
    <rule name="Crushing (8+, 3)" id="b21a6ed7-2f17-4a1d-9c6e-8d0df1d80002" hidden="false">
      <description>All Accuracy tests of 8+ that succeed increase their Damage stat to 3.

This will often end up with some of the attacks having a different damage stat than some of the other attacks. When this happens, the attacker can choose the order in which the attacks are resolved but must group all the same types of damage together.

Example: After rolling the attacks, the attackers get 3 hits at Damage 2 and 2 hits at Damage 4. The attacker can choose to have the defender roll the Defense test on either the 2 Damage 4 hits first or the 3 Damage 2 hits first.</description>
    </rule>
    <rule name="Reaping (7+, 3)" id="b21a6ed7-2f17-4a1d-9c6e-8d0df1d80003" hidden="false">
      <description>All Accuracy tests of 7+ that succeed cause 3 hits instead of 1. These additional hits are added to the hit pool at the same value as the dice that triggered them (so a 9+ adds an extra “9” to the pool).</description>
    </rule>
      <rule name="Unique" id="9a2e5f8c-7d31-4be9-a629-1c0b4dfe2631" hidden="false">
      <description>A unit with this keyword can only be included once in your army roster. You cannot include more than one copy of the same Unique unit in an army.</description>
    </rule>
      <rule name="Crushing (7+, 5)" id="rs000000-0000-4000-8000-000000001a00" hidden="false">
      <description>All Accuracy tests of 7+ that succeed increase their Damage stat to 5.

This will often end up with some of the attacks having a different damage stat than some of the other attacks. When this happens, the attacker can choose the order in which the attacks are resolved but must group all the same types of damage together.

Example: After rolling the attacks, the attackers get 3 hits at Damage 2 and 2 hits at Damage 4. The attacker can choose to have the defender roll the Defense test on either the 2 Damage 4 hits first or the 3 Damage 2 hits first.</description>
    </rule>
    <rule name="Heal (Armored, 2)" id="rs000000-0000-4000-8000-000000001a01" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Armored within 3” by choosing one of the following:

• Restore up to 2 lost wounds to one model from that unit.

• Return up to 2 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Heal (Armored, 5)" id="rs000000-0000-4000-8000-000000001a02" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Armored within 3” by choosing one of the following:

• Restore up to 5 lost wounds to one model from that unit.

• Return up to 5 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Heal (IWD Drones, 2)" id="rs000000-0000-4000-8000-000000001a03" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching IWD Drones within 3” by choosing one of the following:

• Restore up to 2 lost wounds to one model from that unit.

• Return up to 2 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Inspiring (24&quot;)" id="rs000000-0000-4000-8000-000000001a04" hidden="false">
      <description>(Aura) Friendly units within 24” ignore any negative modifiers to their Leadership.</description>
    </rule>
    <rule name="Multifire (2)" id="rs000000-0000-4000-8000-000000001a05" hidden="false">
      <description>When using the Shoot action this unit may choose 2 weapons per model to fire instead of just one. If the weapons have different profiles, resolve each weapon separately.</description>
    </rule>
    <rule name="Nova (3)" id="rs000000-0000-4000-8000-000000001a06" hidden="false">
      <description>When firing this weapon, it can be fired at up to 3 enemy units within range. Resolve each attack separately.

Designer's Note: These attacks are not “split” between targets, but instead are each a new attack against each target, using the full number of attacks, and all modifiers for each attack.</description>
    </rule>
    <rule name="Piercing (7+, 5)" id="rs000000-0000-4000-8000-000000001a07" hidden="false">
      <description>All Accuracy tests of 7+ that succeed increase this weapon's AP to 5 for that hit.</description>
    </rule>
    <rule name="Piercing (8+, 1)" id="rs000000-0000-4000-8000-000000001a08" hidden="false">
      <description>All Accuracy tests of 8+ that succeed increase this weapon's AP to 1 for that hit.</description>
    </rule>
    <rule name="Piercing (8+, 5)" id="rs000000-0000-4000-8000-000000001a09" hidden="false">
      <description>All Accuracy tests of 8+ that succeed increase this weapon's AP to 5 for that hit.</description>
    </rule>
    <rule name="Point Blank (3)" id="rs000000-0000-4000-8000-000000001a0a" hidden="false">
      <description>When firing this weapon within its Short Range, increase its Attacks stat by 3.</description>
    </rule>
    <rule name="Point Blank (4)" id="rs000000-0000-4000-8000-000000001a0b" hidden="false">
      <description>When firing this weapon within its Short Range, increase its Attacks stat by 4.</description>
    </rule>
    <rule name="Rallying (24&quot;)" id="rs000000-0000-4000-8000-000000001a0c" hidden="false">
      <description>(Aura) This unit may perform an Interact (Single) action to allow all other affected friendly units that are shaken to immediately take a Leadership test, removing their shaken status if they succeed.</description>
    </rule>
    <rule name="Scout (8&quot;)" id="rs000000-0000-4000-8000-000000001a0d" hidden="false">
      <description>After deployment, but before the first game round, this unit can perform a Move (Free) action, counting their Movement stat as 8”.

No models in the unit can end movement within 12” of an enemy unit.

If both players have units with Scout, then roll-off. Starting with the winner of the roll-off, both players take turns making their Scout moves.</description>
    </rule>
    <rule name="Target Coordination (36&quot;)" id="rs000000-0000-4000-8000-000000001a0e" hidden="false">
      <description>(Aura) Friendly units within 36” improve the Accuracy of their ranged weapons by 1.</description>
    </rule>
    <rule name="Target Lock (36&quot;)" id="rs000000-0000-4000-8000-000000001a0f" hidden="false">
      <description>(Aura) All friendly units' ranged weapons gain the Ignores Cover special rule when targeting units that are affected by this aura, as long as the unit leader from this unit can see the target units.</description>
    </rule>
      <rule name="Stealth (6&quot;)" id="6ca2d4d0-a370-567e-a896-b35b8763cef3" hidden="false">
      <description>This unit cannot be targeted by ranged weapons or attacks more than 6” away.

Enemy units that target this unit within 6” worsen the Accuracy of all ranged weapons by 2.</description>
    </rule>
      <rule name="Heal (MAR Turrets, 2)" id="rs000000-0000-4000-8000-000000001a10" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching MAR Turrets within 3” by choosing one of the following:

• Restore up to 2 lost wounds to one model from that unit.

• Return up to 2 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Heal (Self, 2)" id="rs000000-0000-4000-8000-000000001a11" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Self within 3” by choosing one of the following:

• Restore up to 2 lost wounds to one model from that unit.

• Return up to 2 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Heal (Self, 5)" id="rs000000-0000-4000-8000-000000001a12" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Self within 3” by choosing one of the following:

• Restore up to 5 lost wounds to one model from that unit.

• Return up to 5 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Heal (Support, 5)" id="rs000000-0000-4000-8000-000000001a13" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Support within 3” by choosing one of the following:

• Restore up to 5 lost wounds to one model from that unit.

• Return up to 5 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Heal (Telrathi Drones, 2)" id="rs000000-0000-4000-8000-000000001a14" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Telrathi Drones within 3” by choosing one of the following:

• Restore up to 2 lost wounds to one model from that unit.

• Return up to 2 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Heal (Telrathi Steel Core or Elite, 5)" id="rs000000-0000-4000-8000-000000001a15" hidden="false">
      <description>This unit may perform an Interact (Single) action to heal a friendly unit with the matching Telrathi Steel Core or Elite within 3” by choosing one of the following:

• Restore up to 5 lost wounds to one model from that unit.

• Return up to 5 wounds worth of models to the unit (this cannot bring the unit above its starting size).

For example, if a unit has a Wounds of 2 and you were returning 4 wounds worth of models, you would return 2 models.

If the unit had a Wounds of 3 and you were returning 4 wounds worth of models, you would only return 1 model (the extra wound would be lost).</description>
    </rule>
    <rule name="Piercing (9+, 1)" id="rs000000-0000-4000-8000-000000001a16" hidden="false">
      <description>All Accuracy tests of 9+ that succeed increase this weapon&apos;s AP to 1 for that hit.</description>
    </rule>
    <rule name="Reaping (9+, 3)" id="rs000000-0000-4000-8000-000000001a17" hidden="false">
      <description>All Accuracy tests of 9+ that succeed cause 3 hits instead of 1. These additional hits are added to the hit pool at the same value as the dice that triggered them (so a 9+ adds an extra “9” to the pool).</description>
    </rule>
    <rule name="Stealth (18&quot;)" id="rs000000-0000-4000-8000-000000001a18" hidden="false">
      <description>This unit cannot be targeted by ranged weapons or attacks more than 18&quot;” away.

Enemy units that target this unit within 18&quot;” worsen the Accuracy of all ranged weapons by 2.</description>
    </rule>
  </sharedRules>
</gameSystem>
