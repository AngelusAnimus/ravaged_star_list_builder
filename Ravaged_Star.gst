<?xml version='1.0' encoding='UTF-8'?>
<gameSystem xmlns="http://www.battlescribe.net/schema/gameSystemSchema" name="Ravaged Star" id="rs000000-0000-4000-8000-000000000001" battleScribeVersion="2.03" revision="2">
  <readme>Ravaged Star homebrew game system. Revision 2 adds the complete Universal Special Rules glossary as shared rules. Faction catalogues should link each unit to the universal rules it uses with infoLinks of type="rule". In New Recruit, use the PDF/print export rule options to include linked rule descriptions. Unit-specific abilities and boosts remain in faction catalogues.</readme>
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
      <description>A unit with this special rule gains Stealth (6”) while within 3” of a friendly unit with at least 3 models.

If this unit already had the Stealth special rule, it gains the Stealth (3”) special rule instead.</description>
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
  </sharedRules>
</gameSystem>