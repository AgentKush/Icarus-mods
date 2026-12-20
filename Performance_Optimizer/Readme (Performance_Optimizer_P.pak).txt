Performance_Optimizer_P.pak
----------------------------------------------------------------------
Mod Version: 2.2.3

Author: AgentKush

Compatible with Icarus: All Weeks

Mod Type: EXMOD

## Description:
Data table changes for a lighter world: reduced creature spawns, smaller and slower hordes,
weather tuning, plus longer ground decay and fuel burn. The engine settings pak was removed
in 2.2.3; a new, safe one is planned for 3.0.

Ver 2.2.3
Removed the engine settings pak (Performance_Optimizer_P.pak). It replaced three whole game
settings files (DefaultEngine, DefaultScalability, DefaultDeviceProfiles) instead of adding
to them, which can break online play, collision and other game settings.
If you copied Performance_Optimizer_P.pak into Icarus\Content\Paks\mods, delete it.
The data-table half is unchanged.

Ver 2.2.2
Horde waves keep their bosses again (6 waves had lost the game's alpha or boss).
Spawn zones keep every game spawner and Great Hunt flag (NPC_Outpost in
ELY_Swamp_1/2, radiation minions in 11 ELY zones, 56 Great Hunt entries).
Only spawn weights change now.

Ver 2.2.1
New icon and banner, drawn from the mod's live data. No gameplay change.

Ver 2.2
Current release. PAK config overrides (foliage, shadows, fog, LOD) plus 358 data-table
changes across 7 tables: reduced creature spawns, slower horde waves, extended decay
timers, boosted fuel burn and weather tuning. Earlier version history was not recorded.

## Files Modified:
  AI-D_AutonomousSpawns   (26 entries)
  AI-D_AISpawnZones       (161 entries)
  Horde-D_HordeWave       (21 entries)
  Weather-D_WeatherEvents (109 entries)
  Traits-D_Decayable      (32 entries)
  Traits-D_Combustible    (4 entries)
  Weather-D_WeatherPools  (5 entries)

## Installation:
  1. Install JimK72's Icarus Mod Manager
     https://github.com/jimk72/IcarusModManager
  2. Download Performance_Optimizer.EXMODZ
  3. Import via Mod Manager

----------------------------------------------------------------------
Made by AgentKush
https://github.com/AgentKush/Icarus-mods