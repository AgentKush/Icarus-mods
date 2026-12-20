Hardcore_Rebalance_Pack_Normal_Durability_P.pak
----------------------------------------------------------------------
Mod Version: 2.2.5

Author: AgentKush

Compatible with Icarus: All Weeks

Mod Type: EXMOD + Blueprint Overrides

## Description:
Hardcore Rebalance Pack 2.2.5 without the durability nerfs: tools, weapons and armour keep
the game's durability. Everything else is the same pack. Use this OR Hardcore Rebalance Pack,
never both.

For survivors who think Icarus is too easy. v2.0 introduces a 4-tier creature scaling system
replacing the old flat buffs, so early-game creatures don't feel as tanky as late-game bosses.
Includes rebalanced horde waves, deadlier weather, harsher afflictions, and reduced resources.
1396 changes across 17 data tables + 2 blueprint overrides.

For the full hardcore experience, pair with Creature_Difficulty_Scaling (CDS) v2.2+ which adds
level-500 zone scaling, per-player scaling rules, and tame/mount survival buffs.

Requires JimK72's Icarus Mod Manager: https://github.com/Jimk72/Icarus_Software

## Creature Tier System (v2.0):
  Tier 1 - Forest/Easy    (26 creatures):  +75% HP  / +40% Melee
  Tier 2 - Mid-Tier       (41 creatures):  +125% HP / +60% Melee
  Tier 3 - Hard Biome     (44 creatures):  +200% HP / +90% Melee
  Tier 4 - Boss/Alpha     (12 creatures):  +300% HP / +120% Melee

  Epic Creatures:
  - Forest Epics:   250% HP / 40% Melee
  - Mid Epics:      350% HP / 55% Melee
  - Apex Epics:     500% HP / 80% Melee

## Files Modified:
  AI-D_AIGrowth           (123 entries) - 4-tier creature HP/melee scaling
  AI-D_AISpawnZones       (161 entries) - Spawn zone configurations
  AI-D_AutonomousSpawns    (26 entries) - Independent creature spawns
  AI-D_EpicCreatures       (21 entries) - Custom alpha hunters
  Experience-D_ExperienceEvents (171 entries) - XP rewards
  Horde-D_HordeWave        (21 entries) - Horde wave compositions
  Items-D_ItemRewards        (8 entries) - Bigger boss loot
  Items-D_ItemsStatic        (1 entries) - The Slugger's item row, for the Slug boss drop
  Modifiers-D_AfflictionChance (22 entries) - Affliction chances/durations
  Prospects-D_ProspectList (202 entries) - Difficulty tiers per map
  Stats-D_ProspectStats     (27 entries) - Difficulty stat modifiers
  Traits-D_Combustible       (4 entries) - Fire behavior
  Traits-D_Consumable      (242 entries) - Food healing/buff durations
  Traits-D_Decayable        (33 entries) - Ground despawn times (food spoils as normal)
  Weather-D_WeatherActions  (203 entries) - Storm damage/lightning
  Weather-D_WeatherEvents   (110 entries) - Storm durations
  World-D_OreDeposit         (21 entries) - Mining times

  Blueprint Overrides:
  - BP_IcarusNPCGOAPController      - Modified creature AI behavior
  - BP_IcarusGOAPMotivation_Enraged - Enraged state AI changes

## 21 Alpha Hunters:
  Boss-tier versions of ordinary creatures. Each spawns as a rare variant of a
  normal creature of its species, with its own names, boosted HP and combat
  stats, and drops exotics when killed.

  Hunter_Wolf_Forest           spawns as Wolf                 +250% HP, 15 zones
  Hunter_Bear_Forest           spawns as Bear                 +350% HP, 15 zones
  Hunter_Lion_Forest           spawns as Jaguar / Cougar      +350% HP, 29 zones
  Hunter_PolarBear_Arctic      spawns as Polar Bear           +500% HP, 14 zones
  Hunter_Wolf_Arctic           spawns as Snow Leopard / Snow Wolf +250% HP, 32 zones
  Hunter_Mammoth_Arctic        spawns as Woolly Mammoth       +500% HP, 7 zones
  Hunter_Scorpion_Desert       spawns as Scorpion             +350% HP, 15 zones
  Hunter_Hyena_Desert          spawns as Hyena                +250% HP, 14 zones
  Hunter_Rockdog_Volcanic      spawns as Stonejaw             +250% HP, 29 zones
  Hunter_BatDog_Volcanic       spawns as Drac                 +250% HP, 51 zones
  Hunter_Crocodile_Swamp       spawns as Crocodile            +250% HP, 11 zones
  Hunter_Needler_Swamp         spawns as Needler              +250% HP, 23 zones
  Hunter_Mammoth_Boss          spawns as Woolly Mammoth       +500% HP, 3 zones
  Hunter_Moa_Arctic            spawns as Arctic Moa           +250% HP, 3 zones
  Hunter_DesertWolf_Desert     spawns as Hyena                +250% HP, 3 zones
  Hunter_EnragedLion_Forest    spawns as Cougar               +350% HP, 3 zones
  Hunter_Scorpion_Enraged      spawns as Scorpion             +350% HP, 3 zones
  Hunter_SnowStriker_Arctic    spawns as Snow Stalker         +250% HP, 3 zones
  Hunter_Yeti_Arctic           spawns as Frostfoot            +500% HP, 3 zones
  Hunter_Jaguar_Forest         spawns as Jaguar               +250% HP, 3 zones
  Hunter_PolarBear_Roaming     spawns as Polar Bear           +500% HP, 3 zones

## Difficulty Scaling (Extreme Tier):
  Creatures:  +200% HP, +100% melee damage, +45% speed, +100% perception
  Spawns:     +120% spawn rate, +150% spawn count
  Storms:     +350% lightning frequency, +400% player hit chance
  Durability: game values on every tier (no change)
  Survival:   -40% player HP, -65% crafting speed
  Respawn:    +60s delay, +400m distance
  XP:         +50% experience gain

## Horde Waves (v2.0):
  Early Waves  (1-2): Level 30, 3-6 spawns at a time, moderate total
  Mid Waves    (3-4): Level 45, 5-10 spawns at a time, increased total
  Late Waves   (5-7): Level 60, 6-12 spawns at a time, heavy total
  Boss Waves   (8+):  Level 75, 8-15 spawns at a time, brutal total

## Weather (v2.0 tuned):
  Storms damage players directly on all Body/Chaos phases.
  Deployable damage boosted +50%, doubled lightning frequency.
  v2.0: Damage intensity reduced 20% for better balance.

## Consumables (v2.0 tuned):
  Food healing reduced -35%.
  Buff durations 12.5% shorter than the game (0.875x; was 30% shorter before v2.0).

## Installation:
  1. Install JimK72's Icarus Mod Manager
     https://github.com/jimk72/IcarusModManager
  2. Download Hardcore_Rebalance_Pack_Normal_Durability.EXMODZ
  3. Import via Mod Manager (remove Hardcore Rebalance Pack first)

## Changelog:
  v2.2.5 - New mod: Hardcore Rebalance Pack 2.2.5 with the durability nerfs removed. The 4
           difficulty durability rows change nothing (were -20%, -35%, -50%, -90%) and the 46 gear
           durability rows are left out, so the game's values apply. Version numbers
           follow Hardcore Rebalance Pack; see its readme for the pack's own history.

----------------------------------------------------------------------
Made by AgentKush
https://github.com/AgentKush/Icarus-mods
