<div align="center">

# Exotic Economy Overhaul

[![Version](https://img.shields.io/badge/v2.4-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/EXMOD-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=databricks&logoColor=white)]()
[![Compatibility](https://img.shields.io/badge/All%20DLCs-Compatibility-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=opensourceinitiative&logoColor=white)]()

Full currency exchange system with 77 recipes. Buy and sell materials with Ren, convert between exotics and currencies, cross-convert ingots, and bulk smelt every furnace recipe 10 at a time in Bulk Stone/Concrete Furnaces, the Electric Furnace and a Bulk Nuclear Centrifuge. Covers all Dangerous Horizons materials

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

---

## Overview

77 currency exchange and bulk processing recipes. Convert between Ren, Exotics, Biomass, Uranium and all ingots. Every material you can buy can also be sold back. Every furnace recipe has a bulk copy (10x per batch, 5x as fast per item), run by the new Bulk Stone Furnace, Bulk Concrete Furnace and the bulk-only Electric Furnace, plus a Bulk Nuclear Centrifuge and bulk lithium and ruby at their benches.

## Features

### Buy Materials with Ren — 20 recipes (Machining Bench + Fabricator)

Spend workshop currency on crafting materials:

- Refined Metal, Refined Copper, Steel Ingot, Titanium Ingot, Platinum Ingot, Refined Gold
- Electronics, Carbon Fiber, Composites, Epoxy
- Gunpowder, Volatile Substance, Cold Steel Ingot
- Lithium Refined, Ruby Shaped, Shaped Obsidian
- Aluminium, Copper Wire, Glass, Concrete Mix

### Sell Materials for Ren — 20 recipes (Machining Bench + Fabricator)

Convert surplus materials back to workshop currency — every buyable material can be sold back:

- Refined Metal, Refined Copper, Steel, Titanium, Platinum, Gold → Ren
- Lithium, Ruby, Obsidian, Aluminium → Ren
- Carbon Fiber, Composites, Electronics, Cold Steel → Ren
- Copper Wire, Glass, Concrete Mix, Epoxy, Gunpowder, Volatile → Ren

### Exotic Processing — 3 recipes (Fabricator)

- Bulk raw exotic → refined exotic (20 raw → 10 refined)
- Condense exotics (10 → 5 condensed)
- Expand condensed back to regular (1 → 2)

### Exotic/Currency to Ren — 4 recipes (Fabricator)

- Exotic Red → Ren (5 exotic = 200 Ren)
- Condensed Exotics → Ren (1 = 100 Ren)
- Uranium Rod → Ren (5 = 150 Ren)
- Biomass → Ren (10 = 100 Ren)

### Ingot Cross-Conversion — 6 recipes (Machining Bench + Fabricator)

Trade between metal types at diminishing returns:

- Copper → Steel → Titanium → Platinum
- Gold ↔ Platinum
- Lithium → Cold Steel

### Bulk Processing — 21 recipes

Each bulk recipe is the normal recipe x10 per batch at 2x the energy, so it runs 5x as fast per item.

| Recipe | Input per batch | Output per batch | Station(s) |
|--------|-----------------|------------------|------------|
| Bulk Metal Smelt | 20 Metal Ore | 10 Refined Metal | Bulk Stone/Bulk Concrete/Electric Furnace |
| Bulk Copper Smelt | 20 Copper Ore | 10 Refined Copper | Bulk Stone/Bulk Concrete/Electric Furnace |
| Bulk Steel Ingot | 10 Steel Bloom | 10 Steel Ingot | Bulk Stone/Bulk Concrete/Electric Furnace |
| Bulk Shaped Obsidian | 20 Obsidian | 10 Shaped Obsidian | Bulk Stone/Bulk Concrete/Electric Furnace |
| Bulk Frozen Ore | 10 Frozen Ore | 50 each of its 10 ores | Bulk Stone/Bulk Concrete/Electric Furnace |
| Bulk Frozen Wood | 10 Frozen Wood | 10 Wood | Bulk Stone/Bulk Concrete/Electric Furnace |
| Bulk Gold Smelt | 20 Gold Ore | 10 Refined Gold | Bulk Concrete/Electric Furnace |
| Bulk Titanium Smelt | 50 Titanium Ore | 10 Titanium Ingot | Bulk Concrete/Electric Furnace |
| Bulk Platinum Smelt | 50 Platinum Ore | 10 Platinum Ingot | Bulk Concrete/Electric Furnace |
| Bulk Bauxite Refine | 10 Bauxite | 10 Aluminium | Bulk Concrete/Electric Furnace |
| Bulk Glass | 10 Silica | 10 Glass | Bulk Concrete/Electric Furnace |
| Bulk Glass2 | 100 Sand | 10 Glass | Bulk Concrete/Electric Furnace |
| Bulk Limestone Glass | 40 Crushed Limestone | 10 Glass | Bulk Concrete/Electric Furnace |
| Bulk Carbon Fiber | 10 Carbon Paste | 10 Carbon Fiber | Bulk Concrete/Electric Furnace |
| Bulk Composites | 10 Composite Paste | 10 Composites | Bulk Concrete/Electric Furnace |
| Bulk Cold Steel Ingot | 10 Steel Ingot + 10 Super Cooled Ice | 10 Cold Steel Ingot | Bulk Concrete/Electric Furnace |
| Bulk Clay Brick | 10 Clay + 1000 Water | 50 Clay Brick | Bulk Concrete/Electric Furnace |
| Bulk Scoria Brick | 10 Scoria | 50 Scoria Brick | Bulk Concrete/Electric Furnace |
| Bulk Uranium | 50 Raw Uranium + 5000 Water | 10 Uranium Rod, 100 Inert Uranium, 10 Radioactive Waste | Bulk Nuclear Centrifuge |
| Bulk Lithium Refine | 40 Lithium Ore + 20 Oxite + 2000 Water | 10 Lithium Refined | Chemistry Bench |
| Bulk Ruby Cut | 20 Ruby Ore | 10 Ruby Shaped | Glassworking Bench |

### Bulk Machines — 3 recipes

- **Bulk Stone Furnace** and **Bulk Concrete Furnace**: same fuel and power as the normal furnaces, but they run only the bulk recipes. Built at the same benches with the same blueprint as the normal furnace, cost 2x. The normal Stone and Concrete Furnaces are unchanged.
- **Bulk Nuclear Centrifuge**: built at the Manufacturer next to the Nuclear Centrifuge, cost 2x. The normal centrifuge is unchanged.
- The **Electric Furnace** (and the large one) is bulk-only: it runs the bulk copies and none of the normal recipes.

## Icons

Every recipe sets `ItemIconOverride` to its output item, so the crafting list shows the made item's icon. Earlier versions left this to auto-resolve, which made the added conversion recipes show **ICON MISSING** in-game — v2.2 sets the icon explicitly on all 66 recipes, and every recipe added since does the same.

## Compatibility

- ✅ Compatible with all other mods
- ⚠️ Speed mods (Faster Crafting, FastProcessing) do not change the bulk recipes: with FastProcessing 10x or faster, bulk and the bulk-only Electric Furnace are slower per item than the sped-up normal recipe
- ⚠️ Bulk machines draw 5x the water per second of the normal recipe; give them a strong water supply
- ⚠️ Leave free output slots: output that does not fit is dropped beside the machine
- ⚠️ Bulk machines and the Electric Furnace need a full batch: with less they stop (nothing is used up); top up to a full batch, then press On (Bulk Stone/Concrete Furnace) or Deactivate then Activate (Electric Furnace, Bulk Nuclear Centrifuge)
- ⚠️ Before removing the mod, empty and pick up every Bulk furnace and Bulk Nuclear Centrifuge

## Installation

Import `Exotic_Economy_Overhaul.EXMODZ` via Icarus Mod Manager.

## Version History

- **v2.4** - Bulk smelting rebuilt so the bulk recipes actually run: every Stone/Concrete/Electric Furnace recipe gets a bulk copy (10x per batch at 2x the energy, 5x as fast per item); new Bulk Stone Furnace, Bulk Concrete Furnace and Bulk Nuclear Centrifuge (cost 2x); the Electric Furnace is bulk-only; Composites are now made only in bulk (10 per batch, Electric Furnace or Bulk Concrete Furnace); Bulk Lithium Refine is the normal recipe x10. Bulk machines need a full batch. Full notes in the Readme .txt.
- **v2.3.1** - New icon and banner, drawn from the mod's live data. No gameplay change.
- **v2.3** - Removed the 5 cobalt recipes (Ren to Cobalt, Cobalt to Ren, Platinum to Cobalt, Cobalt to Lithium, Bulk Cobalt Smelt). The game no longer has cobalt - Cobalt Ore has no item data in the November 2026 build and Cobalt Ingot no longer exists - so they could never work. 61 recipes.
- **v2.2** - Fixed **ICON MISSING** on every recipe by setting `ItemIconOverride` to each recipe's output item. All 66 recipes now display the correct icon in the crafting list. (Recipes function identically to v2.1; this is a display fix.)
- **v2.1** - Crash fix: All recipe outputs corrected from D_ItemsStatic to D_ItemTemplate (caused EXCEPTION_ACCESS_VIOLATION). Added 14 missing recipes: Refined Copper and Refined Metal buy recipes, plus sell-back recipes for all 12 materials that could previously only be bought. Every material now has both buy and sell. 66 total recipes.
- **v2.0** - Complete rebuild. Fixed missing RequiredMillijoules on all recipes (root cause of mod being broken). Added 25 new recipes: 9 bulk ore smelting at correct furnaces/benches, Cobalt/Lithium/Ruby/Obsidian/Aluminium buy/sell, Uranium/Biomass to Ren, 3 new cross-conversions, Copper Wire/Glass/Concrete Mix purchases. 52 total recipes.
- **v1.1** - Rebuilt with correct game item names. 27 recipes.
- **v1.0** - Initial release (had invalid item references)
---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
