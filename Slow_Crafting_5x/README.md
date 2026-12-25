<div align="center">

# Slow Crafting (5x)

[![Version](https://img.shields.io/badge/v1.1.2-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/EXMOD-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=databricks&logoColor=white)]()
[![Compatibility](https://img.shields.io/badge/All%20DLCs-Compatibility-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=opensourceinitiative&logoColor=white)]()

The opposite of Fast Processing: crafting takes 5x longer than vanilla, while cooking and furnace smelting keep the normal speed. 2,048 recipes, built from the December 2026 game data.

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

---

## What It Does

- Crafting and processing recipes take **5x the vanilla time**: a wood wall goes from about 2 seconds to about 10.
- Covers hand crafting and every other bench, mortar, processor and exchange.
- **Cooking is not slowed.** Recipes made at a campfire, firepit, stove, cooking station, kitchen bench, smoker, roaster, drying rack or butchery bench (180 that 1.0 slowed) keep the game's time, so meals and meat are ready as fast as in the base game. A few things those stations also make (charcoal, ice) keep the normal time too.
- **Furnace smelting is not slowed.** The 18 Stone, Concrete and Electric Furnace recipes (ingots, glass, bricks, carbon fibre, composites, thawing frozen ore and wood) keep the game's time.
- Made for players who want crafting to take real time, so builds and gear are something you wait for.

## Compatibility

- **Pick one speed mod.** Do not use it with Fast Processing (5x, 10x, 15x, 25x, Instant) or Faster Crafting: they all set the same recipe time, so only the last one merged would count.
- **No overlap with any other AgentKush mod.** Recipes whose time another mod already sets are left to that mod: Creature Drop Enhancer (84), UDA Terminal Laptop (1).
- Hardcore Rebalance Pack also slows crafting on its harder difficulties (-10% to -65% crafting speed), and the two stack.
- Multiplayer: all players and the server need the same mod.

## Technical Details

- Sets `RequiredMillijoules` in `D_ProcessorRecipes` to 5x the game's value (the game's default of 2,500 where a recipe lists none).
- Recipes in the `Stone_Furnace`, `Concrete_Furnace` or `Electric_Furnace` recipe sets are not included.
- Recipes in a cooking recipe set are not included: `Campfire`, `Firepit`, `PotBellyStove`, `Kitchen_Stove`, `Electric_Stove`, `Cooking_Station`, `Kitchen_Bench`, `Advanced_Kitchen_Bench`, `T3_Smoker`, `Roaster`, `Drying_Rack`, `Butchery_Bench`, `Advanced_Butchery_Bench`, `Fishing_Bench_Recipes`. A recipe in one of these sets keeps the normal time at every station that makes it.

## Installation

1. Download the `.EXMODZ` file
2. Place in your Mod Manager's mod folder
3. Enable in JimK72's Mod Manager
4. Launch Icarus

## Changelog

### v1.1.2 (2026-12-25)
- The Camo and Synthetic Backpack recipes the game added on 24 December 2026 are now 5x slower too. No other recipe changed. 2,048 recipes.

### v1.1.1 (2026-12-24)
- The 2 Skulk Fertility Serum recipes the game added on 21 December 2026 (normal and exotic) are now 5x slower too, like the other serums. No other recipe changed. 2,046 recipes.

### v1.1 (2026-12-20)
- Cooking keeps the normal speed: 180 recipes made at fires, stoves, the cooking station, kitchen benches, smokers, roasters, drying racks and butchery benches are no longer slowed. 2,044 recipes are still 5x slower (was 2,224).

### v1.0 (2026-12-19)
- New mod. Every recipe 5x slower than vanilla, furnace smelting at the normal speed. 2,224 recipes.

---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
