<div align="center">

# Creature Difficulty Scaling

[![Version](https://img.shields.io/badge/v2.6-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/EXMOD-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=databricks&logoColor=white)]()
[![Compatibility](https://img.shields.io/badge/All%20DLCs-Compatibility-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=opensourceinitiative&logoColor=white)]()

Creature difficulty for a level 500 cap. Rescales every spawn zone up to level 500, extends the game's creature level curves so health and damage keep growing past level 120, and buffs creatures by tier, with tougher tames and mounts so your pets keep up

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

---

## Description

Overhauls creature difficulty for high-level play. All 161 spawn zones across every map spawn creatures up to level 500, the game's creature level curves are extended so those levels really are stronger, and 157 creatures (181 creature entries in all) get tiered stat buffs on top. It also tunes the game's epic creature types, exotic creature loot, affliction chances, biomes, prospect difficulty stats and autonomous spawns.

Designed as the combat companion to level cap mods: without it, creatures cap at level 120 even when players can reach 500.

**Never easier than the unmodded game.** Where the game's own value is tougher than the mod's tier value, the mod keeps the game value and adds its boost on top.

## What This Mod Does

### 1. Spawn Zone Level Scaling (161 zones)
All spawn zones across Olympus, Styx, Prometheus, and Elysium have been rescaled:

| Zone Difficulty | Vanilla Range | Modded Range |
|----------------|--------------|--------------|
| Starter/Outpost | 1-30 | 2-100 |
| Easy | 10-50 | 27-200 |
| Medium | 30-60 | 100-250 |
| Hard | 50-80 | 200-350 |
| Very Hard | 70-100 | 300-437 |
| Super Hard | 80-120 | 350-500 |
| Endgame (Icesheet/Ashlands) | 100-120 | 437-500 |

### 2. Creature Level Curves to Level 500 (158 curves)
The game reads each creature's health, melee damage, XP and wound/bleed chance from a level curve, and those curves stop at level 120 (some earlier). Past their last key the game holds the last value, so a level-500 creature had the stats of a level-120 one. The mod ships 158 extended copies of those curves: each keeps rising at its own final slope up to level 500.

| Creature | Health @120 | Health @500 | Melee @120 | Melee @500 |
|----------|------------|------------|-----------|-----------|
| Wolf | 600 | 3,767 | | |
| Bear | 3,000 | 9,333 | 200 | 517 |
| Mammoth | 8,000 | 20,667 | | |
| Large Hammerhead Slug | | | 160 | 350 |

- Every value at the levels the game already defined is unchanged, except 11 curves that end before level 120 and now keep rising up to 120 as well: Ape and Yeti melee (end at 40), Chicken and Sheep health (end at 25, also used by Lamb, Ram and Piglet) and 7 wound/bleed/shock chance curves (end at 90).
- Chance curves stop at 100%.
- Tame, mount and farm-animal curves are not extended (that would only make your own animals stronger), and the 2 Pack Wolf curves fall with level, so they stay as the game has them.
- The 2 generic creature XP curves are extended too, so high-level kills give more XP.

### 3. Creature Stat Buffs (157 creatures)
Percentage-based buffs by creature threat tier:

| Tier | HP | Damage | Phys. Resistance | Regen | Speed |
|------|-----|--------|------------|-------|-------|
| Passive (Deer, Rabbits, farm animals...) | +25% | — | — | +15% | — |
| Small Predator (Wolves, Spiders, Slugs) | +50% | +30% | — | +25% | +5% |
| Medium Predator (Bears, Jaguars, Scorpions) | +100% | +50% | +15% | +50% | +8% |
| Boss (Mammoths, Sandworms) | +75% | +40% | +20% | +30% | — |
| Tames (Wolf, Cat, Fox, Bunny...) | +200% | +120% | 60% phys, 55% others | +100% | — |
| Mounts (Horse, Bear, Moa...) | +150% | — | 55% phys, 50% others | +75% | — |

Where the game is already tougher, the game value stays and the tier boost goes on top:
- Hammerhead Slugs (large and medium) keep the game's +50% speed, plus the tier's +8% (58%).
- The Irradiated Prospector keeps the game's 33% physical resistance, plus 15% (48%).
- The Tundra Monkey tame and the Swamp Bird mount keep each game resistance plus the tier's raise for that element (for example, the monkey's 75% frost becomes 90%).

## Creature Count by Tier

| Tier | Count | Examples |
|------|-------|---------|
| Passive | 36 | Deer, Rabbits, Kea, Sheep, Chamois, farm animals, tamed Kiwi |
| Small Predator | 24 | Wolves, Spiders, Slugs, Hyenas |
| Medium Predator | 45 | Bears, Jaguars, Scorpions, Landsharks, Crocodiles, Hammerhead Slugs |
| Boss | 29 | Mammoths, Polar Bear Boss, Sandworms, Rock Golem |
| Tames | 10 | Wolf, Cat, Fox, Bunny, Lizard, Tortoise, Orka |
| Mounts | 13 | Horse, Bear, Buffalo, Moa, Raptor, Woolly Mammoth |
| Game values (no buff) | 24 | Juveniles, dogs, cubs, quest creatures, speeder bike |

### 4. Afflictions (18 chances + 6 afflictions + 3 modifiers)
Most of these are survival effects rather than creature attacks: dirty water, wounds getting worse, hunger, cold and heat. The mod raises their chance and length above the game's:

| Affliction | Game | Mod |
|-----------|------|-----|
| Dysentery from drinking water (plain / rain / lava / swamp) | 15% / 5% / 25% / 25%, 300s | 25% / 10% / 40% / 40%, 600s |
| Dysentery | 15%, 600s | 25%, 900s |
| Swamp Parasites | 10%, 300s | 25%, 600s |
| Wound / Deep Wound escalation | 5%, 1800s | 15%, 2400s |
| Underground escalation | 25%, 600s | 40%, 900s |
| Hunger escalation | 33%, 300s | 50%, 600s |
| Frostnip (escalation / low / high) | 33% / 10% / 25% | 50% / 20% / 35% |
| Heatstroke (escalation / low) | 33% / 10% | 50% / 20% |
| Hemorrhage | 30s | 60s |
| Caveworm Poison (creature) | 100%, 20s | 100%, 40s |

**Stat afflictions (longer than the game):** Poison 65s (60), Poison Sting 35s (30), stackable Poison Sting 20s (15), Komodo Bite 2000s (1800), Sprain 15s (10), Bee Swarm 20s (10).

**Modifier states:**

| Modifier | Effect |
|---------|--------|
| Broken Leg | The game's -50% movement, -25% stamina regen, +25% food use, -25% carry weight, plus +10% water use |
| Sandworm Poison | -35% movement speed (game -25%) |
| Enraged (creatures) | +75 HP, +15% move speed, +50% melee damage, 15% hemorrhage chance |

### 5. Epic Creatures & Exotic Loot
The mod tunes the game's 4 existing epic creature types (it does not add new ones):

| Type | Game | Mod |
|------|------|-----|
| Exotic Infused | +30% size, +30% HP, 25% exotic debuff chance | +40% size, +35% HP, 30% |
| Red Exotic Infused | +35% size, +30% HP, 25% debuff chance | +55% size, +55% HP, 40% |
| Larger Creature | +10% size, +25% melee, +20% HP | +35% size, rest as the game |
| Hunting Slugs | +10% size, +25% melee, +5% speed | +20% size, +35% melee, +8% speed |

**Exotic creature loot** (the game drops 1-3 exotics): Leather 5-30, Fur 5-20, Bone 4-16, plus Exotics 6-30 (purple) or Red Exotics 4-25 and Raw Red Exotics 4-10, and a 1% chance of a Pyritic Crust.

### 6. Biomes (17 rows)
More frequent weather in 13 biomes (Conifer, Desert, RiverLands, Desert Canyons and Styx regions). 6 Styx regions are re-themed with a swamp, volcanic, ashlands or geothermal temperature curve, atmosphere and sound, the Olympus Desert gets the volcanic atmosphere, and the Snowy Plateau and Ice Flats get the game's cold and very-cold atmosphere modifiers.

### 7. Prospect Difficulty Stats (4 entries)
Creature stats and NPC spawn rates for the prospect difficulty settings: Easy Creatures, NPC Increase Easy, NPC Increase Hard, Recon Creatures.

### 8. Autonomous Spawns (6)
More of each around players: Caveworm Spawners, Swamp Gas Flyers, Lava Flyers, Spiders, Wild Beehive Trees, NPC Outposts.

### 9. Multiplayer Scaling
The game's per-player rule (`50%_PerPlayer`) gives creatures +75% per extra nearby player instead of +50%.

## Using it with Hardcore Rebalance Pack

Hardcore Rebalance Pack (HRP) edits some of the same rows. The Mod Manager keeps the values of whichever mod loads last, and a stat list is replaced as a whole. When HRP loads last:
- 121 hostile creatures get HRP's stat list instead of the CDS tier buffs. The extended level curves (section 2) still apply to them, because HRP does not change those files.
- HRP's Easy Creatures, NPC Increase Easy/Hard and Recon Creatures prospect stats, its Exotic Creature Loot drop and its autonomous spawn counts replace the CDS ones.
- The PRO Volcanic Sulfur Pools zone goes back to HRP's levels 80-110.

Everything else stacks.

## Technical Details

- Modifies **161 spawn zones** in D_AISpawnZones (all biomes, all maps)
- Modifies **181 creature entries** in D_AIGrowth (vanilla + New Frontiers, Styx, Dread)
- Ships **158 extended level curves** (`Data/AI/Curves`, `Data/AI`) inside the `.EXMODZ`; the Mod Manager installs them with the data tables
- 11 data tables, 403 entries
- All stat buffs are percentage-based and stack with the game's creature stats
- Compatible with any level cap mod (made for 500)

## Biome Coverage

| Map | Zones Modified |
|-----|---------------|
| Olympus (OLY) | Conifer Easy/Medium/Hard/Super Hard, Desert Easy/Medium/Hard/Super Hard |
| Styx (STYX) | Conifer, Arctic, Desert (all tiers + Croc variants) |
| Prometheus (PRO) | Grasslands, Arctic, Tundra, Swamp, Lava, Icesheet, Ashlands, Volcanic |
| Elysium (ELY) | Arctic, Tundra, Volcanic, Geothermal, Desert, Swamp |
| Outposts | Forest, Arctic, Desert, Tundra, Volcano, Beach |

## Installation

1. Place the `.EXMODZ` file in your Icarus Mod Manager mods folder
2. Enable the mod in the Mod Manager
3. Launch the game
4. **Recommended:** Also install JimK72's Level Cap 500 mod for full experience

## Changelog


### v2.6 (2026-12-19)
- Creatures really grow to level 500. The game's creature level curves stop at level 120, so a level-500 creature had level-120 health and damage. The mod now ships 158 of those curves extended to 500 at their own final slope (for example, Bear health 3,000 at 120 rises to 9,333 at 500, Mammoth 8,000 to 20,667). Levels the game already defined are unchanged, except 11 curves that ended early (Ape/Yeti melee, Chicken/Sheep health, 7 wound and bleed chances), which now also keep rising up to 120. Chance curves stop at 100%. Tame and mount curves are not extended. High-level kills give more XP.
- Nothing is easier than the unmodded game any more. Hammerhead Slugs keep the game's +50% speed plus the tier's 8% (58%; the mod sent 8%). The Irradiated Prospector has 48% physical resistance (game 33% + 15%). The Tundra Monkey tame and Swamp Bird mount keep each game resistance plus the tier's raise. Broken Leg is back to the game's -25% stamina regen, +25% food use and -25% carry weight. The Larger Creature epic type has the game's +25% melee and +20% health. The exotic debuffs last the game's 3600s again (the mod had cut them to 2500s/2800s). The splints no longer give more fall resistance than the game's. The Styx Oasis now uses the Ashlands climate instead of the volcanic one (peak 60°C and the desert's freezing nights; volcanic was milder than the game's desert). Spiders and outposts spawn from the game's full distance again (the mod had shortened it).
- Removed rows the game never reads: the 4 per-player-level scaling rules (nothing in the game uses them), the Fish Bite, Concussion, Frost Aura and Food Poisoning affliction chances, Spore Poison, the NPC Increase Medium prospect stat, and 8 creature rows no spawnable creature uses (Raccoon, Cave Bat, Eagle, Chick and 4 old mount rows). Also removed rows and fields that only repeated the game's values. No gameplay change from these.
- The readme now describes what the mod really does: the epic creature types are the game's own 4, tuned; most afflictions are survival effects; and there is a note on running it with Hardcore Rebalance Pack.

### v2.5.1 (2026-12-17)
- Tame_Wolf keeps the +1000 carry weight the game added in build 27428008. The mod sends the wolf's whole stat list, which replaces the game's, and it did not have the new stat, so tamed wolves lost it. Added at the game value (1000), like Tame_Cat and Tame_Fox. No other value changed.

### v2.5.0 (2026-12-10)
- Adds 9 creatures the scaling missed, each at its tier: the bear mount (mount tier), the new bunny, fox, lizard and tortoise pets (tame tier), the tamed Kiwi (farm animal tier, like the Chicken), the icy world-spawn mammoth (boss tier), and the boar and tundra monkey juveniles (kept at game values, like the other tame juveniles).
- Dog_D carry weight is now the game's 1000; the mod still sent the old 5.
- The Mammoth, Mammoth Boss, Icy Mammoth and Ice Mammoth Boss move at the game's speed again (200/225/300/300; the mod sent old, slower values), and so does the Irradiated Mutation (125). The wild Kiwi has the game's body weight again (100; the mod sent 500).
- Creature entries: 189 (up from 180). The 38 game creature rows the mod still skips are not used by any creature the game can spawn.
- The readme now lists all 11 tables the mod changes.

### v2.4.2 (2026-12-10)
- The scaling replaced each creature's whole stat list and dropped game stats it does not scale. It now keeps them: the +1000 carry weight the game gave dogs and cats (Dog, Dog_C, Tame_Cat), the laser weakness of Mange Wolves and the Irradiated Abomination, the poison resistance of irradiated creatures, the Flying Tank's fire and the Flightless Tank's projectile resistance, and the Lava Hunter's target distance.

### v2.4.1 (2026-11-08)
- New icon and banner, drawn from the mod's live data. No gameplay change.

### v2.4
- Fixed the creature health-regen scaling, which never worked - 158 creature rows buffed a stat that does not exist (BaseHealthRegenPerMinute_+%), so the game ignored it; they now use the real BaseHealthRegen_+% with the same values. Fixed 4 re-themed Styx biomes having no ambient sound - they named sound sets that do not exist; they now use the ones vanilla pairs with the same atmosphere (Wetlands, Lava, BossGolemCave). Scales creature difficulty across biomes and threat levels.

### v2.3 — Affliction System & Epic Creatures (DarkAngel Collab)

Adds a full affliction/status effect system to creature combat, plus epic creatures, exotic loot, biome temperatures, and autonomous spawns. Credit to DarkAngel for contributing the affliction system, biome temps, and epic creature additions.

**New tables added:**
- **Affliction Chances (22):** Poison, concussion, frostbite, heatstroke, dysentery, wound escalation, swamp parasites, caveworm poison, and more — creatures now inflict meaningful status effects
- **Stat Afflictions (8):** Poison (65s), Poison Sting (35s), Komodo Bite (2000s), Bee Swarm (20s), Sprain (15s), Exotic Debuffs
- **Modifier States (6):** Broken Leg (-50% speed), Spore/Sandworm Poison (movement debuffs), Enraged NPC buff (+75 HP, +15% speed), Splints
- **Epic Creatures (4):** Exotic Infused, Red Exotic Infused, Larger Creature, Hunting Slugs
- **Exotic Loot (2):** Leather, Fur, Bone, Meta Resource drops + 1% Pyritic Crust (Purple Exotic) rare drop
- **Biome Temperatures (19):** Custom day/night temperature curves for all biomes
- **Prospect Stats (6):** Per-difficulty creature scaling and NPC spawn rate modifiers
- **Autonomous Spawns (6):** Caveworm Spawners, Swamp Gas Flyers, Lava Flyers, Spiders, Wild Beehives, NPC Outposts

### v2.2 — Tame & Mount Survival Pass

**Fixes the "my wolf dies in 3 seconds" problem.**

Prior versions left the Tame_* and Mount_* entries almost untouched — they had a flat 40% damage resistance but zero HP boost and zero melee damage boost. As players progressed into higher-level zones and tougher biomes, tames and mounts couldn't keep up with the scaled-up hostile creatures the mod was already buffing, and were getting shredded.

**What changed:**

| Creature class | HP | Melee | Phys Resist | Other Resists | Regen |
|---|---|---|---|---|---|
| **Tames** (6) — Wolf, Cat, Wildboar, Tundra Monkey, Orka, Storca | **+200%** | **+120%** | 40% → **60%** | 40% → **55%** (fire/frost/explosive/poison) | +100% |
| **Mounts** (16) — Horse, Buffalo, Chew, Moa, Raptor, Slinker, Snow Striker, Swamp Bird/Quad, Tusker, Woolly Mammoth, Wooly Zebra, Zebra, BlueBack, Bull | **+150%** | unchanged (mounts don't fight) | 40% → **55%** | 40% → **50%** | +75% |

Tames can now hold their own against scaled-up hostile creatures in open combat. Mounts are much harder to kill out from under you when riding through a pack.

**Not touched:** Mount_SpeederBike (it's a mechanical vehicle, not a creature), NPC companions, livestock (Pig, Sheep, Cow, Chicken, Lamb, Piglet, Rooster) — those stay vanilla since they're farm animals, not combat pets.

**DLC coverage confirmed:** CDS currently covers 100% of creatures in New Frontiers (Prometheus lava creatures), Styx (Geothermal biome, drones, Reavers), Dread (Irradiated mutations), and all juvenile/boss variants. No DLC creatures are missing.

### v2.1
- Added 44 new creature growth entries for taming/mount content (dogs, horses, mounts, juveniles, tamed pets, speeder bike)
- Total creature entries: 180 (up from 136)

### v2.1
- **Major overhaul** — expanded from creature-only buffs to full zone scaling
- Added 161 spawn zone level modifications (all maps/biomes)
- Scaled zone levels from vanilla max 120 to support level 500 cap
- Added speed scaling rule (+1% per player level, capped 25%)
- Enhanced multiplayer scaling (50% → 75% per additional player)
- Updated scaling rules InMaxValue from 100 to 500
- Updated scaling rule output ranges for 500 cap

### v1.0
- Initial release
- 136 creature modifications across 4 difficulty tiers
- 3 player-level scaling rule additions
---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
