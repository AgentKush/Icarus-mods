Creature_Difficulty_Scaling_P.pak
----------------------------------------------------------------------
Mod Version: 2.4.2

Author: AgentKush

Compatible with Icarus: All Weeks

Mod Type: EXMOD

## Description:
Dynamic creature level scaling for level 500 cap. Scales all spawn zones up to level 500, buffs creature stats by tier, and adds player-level-based scaling rules. v2.2: Significant tame and mount HP/damage/resistance buffs so pets can stand up to high-level hostile creatures. Full DLC coverage (New Frontiers, Styx, Dread). Compatible with JimK72 Level Cap 500 mod.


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
  AI-D_AIGrowth          (180 entries)
  AI-D_AISpawnZones      (161 entries)
  Scaling-D_ScalingRules (5 entries)

## Installation:
  1. Install JimK72's Icarus Mod Manager
     https://github.com/jimk72/IcarusModManager
  2. Download Creature_Difficulty_Scaling.EXMODZ
  3. Import via Mod Manager

----------------------------------------------------------------------
Made by AgentKush
https://github.com/AgentKush/Icarus-mods