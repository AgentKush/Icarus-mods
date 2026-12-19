Creature_Difficulty_Scaling_P.pak
----------------------------------------------------------------------
Mod Version: 2.6

Author: AgentKush

Compatible with Icarus: All Weeks

Mod Type: EXMOD

## Description:
Creature difficulty for a level 500 cap. Rescales all 161 spawn zones up to level 500,
ships 158 of the game's creature level curves extended to level 500 so health, damage
and wound chances keep growing past level 120, and buffs 157 creatures by tier (tames
and mounts get big HP/damage/resistance buffs so pets keep up). Also tunes the game's
4 epic creature types, exotic creature loot, affliction chances (mostly survival
effects: dirty water, wounds, hunger, cold, heat), biomes, prospect difficulty stats
and autonomous spawns. Never easier than the unmodded game: where the game value is
tougher, it is kept and the mod's boost goes on top. Full DLC coverage (New Frontiers,
Styx, Dread). Compatible with JimK72 Level Cap 500 mod.

With Hardcore Rebalance Pack loaded after it, HRP's stat lists replace the CDS tier
buffs for 121 hostile creatures (the extended curves still apply), and HRP's prospect
stats, Exotic_Creature_Loot, autonomous spawn counts and Sulfur Pools zone levels win.


Ver 2.6
Creatures really grow to level 500. The game's creature level curves stop at level
120, so a level-500 creature had level-120 health and damage. The mod now ships 158
of those curves extended to 500 at their own final slope (Bear health 3000 at 120 ->
9333 at 500, Mammoth 8000 -> 20667, Wolf 600 -> 3767). Levels the game already
defined are unchanged, except 11 curves that ended early (Ape/Yeti melee at 40,
Chicken/Sheep health at 25, 7 wound/bleed/shock chances at 90), which now also keep
rising up to 120. Chance curves stop at 100%. Tame, mount and farm-animal curves are
not extended, and the 2 falling Pack Wolf curves stay as the game has them. The 2
creature XP curves are extended too, so high-level kills give more XP.
Nothing is easier than the unmodded game any more. Hammerhead Slugs (large, medium)
keep the game's +50% speed plus the tier's 8% (58; the mod sent 8). The Irradiated
Prospector has 48% physical resistance (game 33 + 15). The Tundra Monkey tame and
Swamp Bird mount keep each game resistance plus the tier's raise (e.g. monkey frost
75 -> 90). Broken Leg is back to the game's -25% stamina regen, +25% food use and
-25% carry weight (the mod sent -20/+20/-20), plus the mod's +10% water use. The
Larger Creature epic type has the game's +25% melee and +20% health (the mod sent 15).
ExoticDebuff and ExoticDebuff_Red last the game's 3600s again (the mod sent 2500/2800).
Splint and Splint_Worksop are back to the game's fall resistance (the mod gave more).
Styx_Oasis uses the Ashlands temperature curve instead of the volcanic one (peak 60C
and freezing nights; volcanic was milder than the game's desert).
Removed rows the game never reads, so no gameplay change: the 4 per-player-level
scaling rules (nothing in the game uses them), the Fish_Bite, Concussion_Contusion,
FrostAura_Escalation and Food_Poisoning affliction chances, Spore_Poison,
NPC_Increase_Medium, and 8 creature rows no spawnable creature uses (Raccoon,
Cave_Bat, Eagle, Chick, Mount_BlueBack, Mount_Horse_Standard, Mount_Snow_Striker,
Mount_SwampQuad). Also removed rows and fields that only repeated game values
(NPC_Increase_Hard_SpawnRates, the Arctic and SouthernGlacier biomes, 32 biome
fields). Spiders and outposts spawn from the game's full distance again (the mod
had shortened it). Creature entries: 181. Tables: 11, 403 entries.
The readme now says what the mod really does: the epic creature types are the
game's own 4, tuned (not new ones), most afflictions are survival effects, and a
note on running it with Hardcore Rebalance Pack.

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
  AI-D_AIGrowth                 (181 entries)
  AI-D_AISpawnZones             (161 entries)
  Scaling-D_ScalingRules        (1 entry)
  Modifiers-D_AfflictionChance  (18 entries)
  Stats-D_ProspectStats         (4 entries)
  Prospects-D_Biomes            (17 entries)
  AI-D_EpicCreatures            (4 entries)
  AI-D_AutonomousSpawns         (6 entries)
  Modifiers-D_StatAfflictions   (6 entries)
  Modifiers-D_ModifierStates    (3 entries)
  Items-D_ItemRewards           (2 entries)
  Total: 11 tables, 403 entries
  Plus 158 extended creature level curves (Data/AI/Curves, Data/AI)

## Installation:
  1. Install JimK72's Icarus Mod Manager
     https://github.com/jimk72/IcarusModManager
  2. Download Creature_Difficulty_Scaling.EXMODZ
  3. Import via Mod Manager

----------------------------------------------------------------------
Made by AgentKush
https://github.com/AgentKush/Icarus-mods