<div align="center">

# Agents Optimization Mod

[![Version](https://img.shields.io/badge/v2.2.3-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/EXMOD-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=unrealengine&logoColor=white)]()
[![Compatibility](https://img.shields.io/badge/All%20DLCs-Compatibility-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=opensourceinitiative&logoColor=white)]()

Data table changes for a lighter world: reduced creature spawns, smaller and slower hordes, weather tuning, plus longer ground decay and fuel burn. It retunes 109 existing weather events and 5 weather pools — it does not add new ones. EXMODZ only.

> **v2.2.3: the engine settings pak was removed.** `Performance_Optimizer_P.pak` replaced three whole game settings files instead of adding to them, which can break online play, collision and other settings. If you copied it into `Icarus\Content\Paks\mods\`, delete it. A new, safe settings pak is planned for 3.0.

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

---

## Description

Data table adjustments (EXMOD) that lighten the world: fewer autonomous creatures, smaller and slower hordes, and weather biased toward lighter tiers. It also doubles ground decay timers and fuel burn time.

Up to v2.2.2 the mod also shipped an engine settings pak. It replaced the game's whole `DefaultEngine.ini`, `DefaultScalability.ini` and `DefaultDeviceProfiles.ini` instead of adding to them, so it was removed in v2.2.3. Delete `Performance_Optimizer_P.pak` from `Icarus\Content\Paks\mods\` if you installed it.

## EXMOD Changes (358 Items across 7 Tables)

### AI - Creature Spawns (D_AISpawnZones) - 161 entries
- SpawnWeight reduced ~40% across all biome zones
- Everything else in each zone stays as in the game (spawners, Great Hunt flags, density)

### AI - Autonomous Spawns (D_AutonomousSpawns) - 26 entries
- MaxSpawnCount reduced 40%, MaxDistanceToPlayers reduced 25%

### Horde Waves (D_HordeWave) - 21 entries
- TotalToSpawn -40%, TimeBetweenSpawns +50%, NumberToSpawnAtATime -30%
- Wave bosses (alpha wolves, Jaguar boss, Snow Leopard alpha, Cougar alpha) stay as in the game

### Weather Events (D_WeatherEvents) - 109 entries
- Tier 0-2: Duration +30% | Tier 5-6: Duration -50%

### Decay Timers (D_Decayable) - 32 entries
- All decay timers doubled

### Fuel Efficiency (D_Combustible) - 4 entries
- All fuel doubled

### Weather Pool Biasing (D_WeatherPools) - 5 entries
- T0-T2 weather boosted, T4-T6 reduced 50-85%, particle-heavy types -30%

## Changelog

### v2.2.3 (2026-12-20)
- Removed the engine settings pak (`Performance_Optimizer_P.pak`). It replaced three whole game settings files (`DefaultEngine`, `DefaultScalability`, `DefaultDeviceProfiles`) instead of adding to them, which can break online play, collision and other game settings. If you copied it into `Icarus\Content\Paks\mods\`, delete it. The data-table half is unchanged.

### v2.2.2 (2026-12-10)
- Horde waves keep their bosses again: 6 waves had lost the game's alpha/boss creature.
- Spawn zones now keep every game spawner and the Great Hunt flags. 12 zones had lost or gained a spawner (NPC_Outpost in ELY_Swamp_1/2, radiation minions in 11 ELY zones, an extra NPC_Outpost in ELY_Tundra_2) and 56 entries had lost GreatHuntCampaignSpawner. Only spawn weights change now.

### v2.2.1 (2026-11-08)
- New icon and banner, drawn from the mod's live data. No gameplay change.

### v2.2
- Engine settings pak (removed in v2.2.3) plus the data-table changes listed above.

## Installation

1. Import `Performance_Optimizer.EXMODZ` using JimK72's Icarus Mod Manager
2. If you installed an older version, delete `Performance_Optimizer_P.pak` from your game's `Icarus\Content\Paks\mods\` folder

---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
