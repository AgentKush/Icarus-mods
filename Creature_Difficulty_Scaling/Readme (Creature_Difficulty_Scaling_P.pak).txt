Creature_Difficulty_Scaling_P.pak
----------------------------------------------------------------------
Mod Version: 2.5.1

Author: AgentKush

Compatible with Icarus: All Weeks

Mod Type: EXMOD

## Description:
Dynamic creature level scaling for level 500 cap. Scales all spawn zones up to level 500, buffs creature stats by tier, and adds player-level-based scaling rules. v2.2: Significant tame and mount HP/damage/resistance buffs so pets can stand up to high-level hostile creatures. Full DLC coverage (New Frontiers, Styx, Dread). Compatible with JimK72 Level Cap 500 mod.


Ver 2.5.1
Tame_Wolf keeps the +1000 carry weight the game added in build 27428008. The
mod sends the wolf's whole stat list, which replaces the game's, and it did not
have the new stat, so tamed wolves lost it. Added at the game value (1000), like
Tame_Cat and Tame_Fox. No other value changed.

Ver 2.5.0
Adds 9 creatures the scaling missed, each at its tier: the bear mount (mount tier),
the new bunny, fox, lizard and tortoise pets (tame tier), the tamed Kiwi (farm animal
tier, like the Chicken), the icy world-spawn mammoth (boss tier), and the boar and
tundra monkey juveniles (kept at game values, like the other tame juveniles). Dog_D
carry weight is now the game's 1000; the mod still sent the old 5. The Mammoth, Mammoth
Boss, Icy Mammoth and Ice Mammoth Boss move at the game's speed again (200/225/300/300;
the mod sent old, slower values), and so does the Irradiated Mutation (125). The wild
Kiwi has the game's body weight again (100, the mod sent 500). Creature entries: 189
(up from 180). The 38 game creature rows the mod still skips are not used by any
creature the game can spawn.

Ver 2.4.2
The scaling replaced each creature's whole stat list and dropped game stats it does not
scale. It now keeps them: the +1000 carry weight the game gave dogs and cats (Dog,
Dog_C, Tame_Cat), the laser weakness of Mange Wolves and the Irradiated Abomination, the
poison resistance of irradiated creatures, the Flying Tank's fire and the Flightless
Tank's projectile resistance, and the Lava Hunter's target distance.

Ver 2.4.1
New icon and banner, drawn from the mod's live data. No gameplay change.

Ver 2.4
Fixed the creature health-regen scaling, which never worked - 158 creature rows buffed a
stat that does not exist (BaseHealthRegenPerMinute_+%), so the game ignored it; they now
use the real BaseHealthRegen_+% with the same values. Fixed 4 re-themed Styx biomes
having no ambient sound - they named sound sets that do not exist; they now use the ones
vanilla pairs with the same atmosphere (Wetlands, Lava, BossGolemCave). Scales creature
difficulty across biomes and threat levels.

Ver 2.3
Affliction system and epic creatures (DarkAngel collaboration). Adds 22 affliction
chances - poison, concussion, frostbite, heatstroke, dysentery, wound escalation, swamp
parasites, caveworm poison - so creatures inflict meaningful status effects, plus epic
creatures, exotic loot, biome temperatures and autonomous spawns.

Ver 2.2
Fixes the "my wolf dies in 3 seconds" problem. Prior versions left the Tame_* and Mount_* entries almost untouched - they had a flat 40% damage resistance but zero HP boost and zero melee damage boost. As players progressed into higher-level zo.. What changed:.

Ver 2.1
Added 44 new creature growth entries for taming/mount content (dogs, horses, mounts, juveniles, tamed pets, speeder bike). Total creature entries: 180 (up from 136).

Ver 2.1
Major overhaul - expanded from creature-only buffs to full zone scaling. Added 161 spawn zone level modifications (all maps/biomes). Scaled zone levels from vanilla max 120 to support level 500 cap. Added speed scaling rule (+1% per player level, capped 25%).

Ver 1.0
Initial release. 136 creature modifications across 4 difficulty tiers. 3 player-level scaling rule additions.

## Files Modified:
  AI-D_AIGrowth                 (189 entries)
  AI-D_AISpawnZones             (161 entries)
  Scaling-D_ScalingRules        (5 entries)
  Modifiers-D_AfflictionChance  (22 entries)
  Stats-D_ProspectStats         (6 entries)
  Prospects-D_Biomes            (19 entries)
  AI-D_EpicCreatures            (4 entries)
  AI-D_AutonomousSpawns         (6 entries)
  Modifiers-D_StatAfflictions   (8 entries)
  Modifiers-D_ModifierStates    (6 entries)
  Items-D_ItemRewards           (2 entries)
  Total: 11 tables, 428 entries

## Installation:
  1. Install JimK72's Icarus Mod Manager
     https://github.com/jimk72/IcarusModManager
  2. Download Creature_Difficulty_Scaling.EXMODZ
  3. Import via Mod Manager

----------------------------------------------------------------------
Made by AgentKush
https://github.com/AgentKush/Icarus-mods