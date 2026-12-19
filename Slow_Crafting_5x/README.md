<div align="center">

# Slow Crafting (5x)

[![Version](https://img.shields.io/badge/v1.0-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/EXMOD-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=databricks&logoColor=white)]()
[![Compatibility](https://img.shields.io/badge/All%20DLCs-Compatibility-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=opensourceinitiative&logoColor=white)]()

The opposite of Fast Processing: every recipe takes 5x longer than vanilla, while furnace smelting keeps the normal speed. 2,224 recipes, built from the December 2026 game data.

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

---

## What It Does

- Every crafting and processing recipe takes **5x the vanilla time**: a wood wall goes from about 2 seconds to about 10.
- Covers hand crafting, every bench, stove, campfire, mortar, processor and exchange.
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

## Installation

1. Download the `.EXMODZ` file
2. Place in your Mod Manager's mod folder
3. Enable in JimK72's Mod Manager
4. Launch Icarus

## Changelog

### v1.0 (2026-12-19)
- New mod. Every recipe 5x slower than vanilla, furnace smelting at the normal speed. 2,224 recipes.

---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
