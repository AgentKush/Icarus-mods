Hardcore_Rebalance_Pack_P.pak
----------------------------------------------------------------------
Mod Version: 2.2.5

Author: AgentKush

Compatible with Icarus: All Weeks

Mod Type: EXMOD + Blueprint Overrides

## Description:
For survivors who think Icarus is too easy. v2.0 introduces a 4-tier creature scaling system
replacing the old flat buffs, so early-game creatures don't feel as tanky as late-game bosses.
Includes rebalanced horde waves, deadlier weather, harsher afflictions, reduced resources,
and equipment that wears out faster. 1442 changes across 18 data tables + 2 blueprint overrides.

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
  Traits-D_Durable           (46 entries) - Equipment durability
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
  Durability: +100% durability loss rate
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
  2. Download Hardcore_Rebalance_Pack.EXMODZ
  3. Import via Mod Manager

## Changelog:
  v2.2.5 - Creature AI blueprint (BP_IcarusNPCGOAPController) rebuilt from the current
           game file (build 27368224) with only this mod's 3 changes: sight 17000 (game
           10000), lose-sight 180000 (game 135000), hearing 25500 (game 15000). 2 AI functions
           now use the game's current creature-setup size (808 bytes; the 2.2.2 copy had 792
           from before the late-November update). The Enraged override was checked and is current
  v2.2.4 - Spawn zones keep the game's extra spawns: the mod sent only the creature list, so
           133 zones lost their nests, hives, golems, gas flyers and outposts, 48 lost their
           Great Hunt spawns (juvenile golem/ape, polar bear, snow slug, ice mammoth) and 42 lost
           their spawn density. Only the mod's spawn weights and alpha hunters change now.
           The 6 Forest/Arctic/Desert wave bosses are epic again and spawn like the game (2
           total, 1 at a time, 40-50 s apart; they had the pack's 65 total, 8-15 at a time).
           Extreme now sends the +200% creature HP and +100% melee its notes promised (the
           row only had speed and perception; perception note corrected to +100%).
           8 creatures keep game resistances the mod was dropping (irradiated poison immunity, Mange Wolf laser
           weakness, tank resistances, LavaHunter chase range). Alpha cougar kill XP now 3375
           (the old rows had the wrong name). Chainsaw durability 39000 (was 117000, game 60000).
           Easy/Medium/Hard keep the game's creature health boost (+10/+15/+30%) and Hard
           its +20% melee; correction to v1.18: these 2 world stats are live, not dead, so
           removing them only took away a game boost. 5 mammoth and mutation rows keep the
           game's movement speed (the mod had them slower). Ice mammoth, rock golem and
           Sandwyrm Queen kills now give 75000 XP and venomfly, gas flyer, flesh sac and
           irradiated mutation kills 1.5x the game (all were off). The test wave's polar bear
           boss spawns once, not 45 times. Forest stockpile 2 lasts 10 days like stockpile 1.
           Added: 9 creatures to the tier scaling (Stonejaw, ice-world mammoth, buffalo, moa,
           arctic moa, swamp bird, blueback, kiwi, horse), 5 prospects to the 4-tier setup
           (the 4 Wildlife quests, Forest stockpile 2), +50% XP on 11 more kills, 30 foods and
           medical items, 24 steel/titanium/lithium/meta gear rows. Buff text fixed: buffs
           are 12.5% shorter than the game, not 25% longer
  v2.2.3 - The Hammerhead Slug boss's 4% Slugger drop works without Agent's BioLab. The Slugger
           is a legendary the game never finished: it had no item row, so the drop gave a broken
           item with a missing icon. The mod now adds the same row as Agent's BioLab 2.1, built
           from the game's own Slugger parts: it fires slime from a 30 L water tank, 1 L a shot
  v2.2.2 - Creature AI blueprint (BP_IcarusNPCGOAPController) rebuilt from the 19 November 2026
           game files with only this mod's 3 changes: sight 17000 (was 10000), lose-sight 180000
           (was 135000), hearing 25500 (was 15000). The old copy was from February 2026 and undid
           3 later game changes: creatures keep sight of you within 3.5 m of where they last saw
           you, as in the base game, and 2 AI functions use the current size of the game's
           creature-setup data. Leftover build files (pak_build copies, rebuild_pak.ps1,
           patch_bp_floats.py) removed from the download. The Enraged override was checked and
           is unchanged
  v2.2.1 - New icon and banner, drawn from the mod's live data. No gameplay change.
  v2.2 - Alpha hunters rebuilt for the Nov 2026 game: 9 v1.14 hunters now spawn (their spawn
         rows used fields the game does not have), every hunter drops exotics on kill, 16
         hunters the game cannot spawn in the wild removed, 29 unreachable loot tables removed,
         Scorpion Boss keeps the game's new Chitin, broken canteen and shotgun shell entries fixed
  v2.1 - Removed 4 stale XP-event references (KillAI/KillSmallAnimal/KillMediumAnimal/Kill_RadiationBoss) that the game replaced with per-creature events.
  v2.0 - Tiered creature scaling (4 tiers), rebalanced horde waves,
         epic creatures tiered, weather -20%, food buffs +25%
  v1.18 - NPC HP via D_AIGrowth per-creature, 114 hostile creatures
  v1.17 - Fixed Extreme difficulty stat loading, BP perception overrides
  v1.16 - Weather damage, afflictions, ore mining, durability nerfs
  v1.15 - Removed Hell tier, beefed up Extreme, 194 maps configured
  v1.14 - 25 new alpha hunters (37 total), reward entries
  v1.13 - Original release: 12 alpha hunters, difficulty system

----------------------------------------------------------------------
Made by AgentKush
https://github.com/AgentKush/Icarus-mods
