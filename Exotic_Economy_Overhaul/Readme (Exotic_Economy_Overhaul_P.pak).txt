Exotic_Economy_Overhaul_P.pak
----------------------------------------------------------------------
Mod Version: 2.4

Author: AgentKush

Compatible with Icarus: All Weeks

Mod Type: EXMOD

## Description:
Full currency exchange system with 77 recipes. Buy and sell materials with Ren, convert between exotics and currencies, cross-convert ingots, and bulk smelt every furnace recipe 10 at a time in Bulk Stone/Concrete Furnaces, the Electric Furnace and a Bulk Nuclear Centrifuge. Covers all Dangerous Horizons materials.


Ver 2.4
Bulk smelting rebuilt so the bulk recipes actually run (before, furnaces always picked the
normal recipe instead).
- Every Stone, Concrete and Electric Furnace recipe has a bulk copy: 10x the inputs and outputs
  per batch at 2x the energy, so 5x as fast per item. 18 bulk furnace recipes: metal, copper,
  gold, titanium, platinum, aluminium, glass (silica, sand, limestone), carbon fiber,
  composites, steel, cold steel, clay brick, scoria brick, shaped obsidian, frozen ore and
  frozen wood.
- New Bulk Stone Furnace and Bulk Concrete Furnace: same fuel and power as the normal ones, but
  they run only the bulk recipes. Built at the same benches with the same blueprint as the
  normal furnace, cost 2x. The normal Stone and Concrete Furnaces are unchanged.
- The Electric Furnace (and the large one) is now bulk-only.
- Composites are now made 10 at a time, in the Electric Furnace or the Bulk Concrete Furnace.
- New Bulk Nuclear Centrifuge (cost 2x the normal one): 50 raw uranium + 5000 water -> 10
  uranium rods, 100 inert uranium, 10 radioactive waste. The normal centrifuge is unchanged.
- Bulk Lithium Refine (Chemistry Bench) is now the normal recipe x10: 40 lithium ore, 20 oxite
  and 2000 water -> 10 refined lithium. It sits beside the normal recipe.
- Every new recipe shows the icon of what it makes.
- Bulk machines need a full batch (for example 20 metal ore). With less, nothing is used up and
  the machine stops. Top it up to a full batch, then restart it: Bulk Stone/Concrete Furnace
  press On; Electric Furnace and Bulk Nuclear Centrifuge press Deactivate, then Activate.
- Water: a bulk recipe uses 10x the water in 2x the time, so 5x as much water per second.
  Give bulk machines a strong water supply.
Notes:
- Speed mods (Faster Crafting, FastProcessing) do not change the bulk recipes. With
  FastProcessing 10x or faster, bulk (and so the Electric Furnace) is slower per item than the
  sped-up normal recipe.
- Leave free output slots: output that does not fit is dropped on the ground beside the machine.
- Before removing this mod or going back to an older version: empty and pick up every Bulk
  Stone Furnace, Bulk Concrete Furnace and Bulk Nuclear Centrifuge, and their kits, or they may
  be lost with what is inside them.

Ver 2.3.1
New icon and banner, drawn from the mod's live data. No gameplay change.

Ver 2.3
Removed the 5 cobalt recipes (Ren to Cobalt, Cobalt to Ren, Platinum to Cobalt, Cobalt to Lithium,
Bulk Cobalt Smelt). The game no longer has cobalt - Cobalt Ore has no item data in the November 2026
build and Cobalt Ingot no longer exists - so they could never work. 61 recipes.

Ver 2.2
Fixed missing recipe icons - set ItemIconOverride to each recipe's output item, so all 66 recipes show the correct icon (was showing ICON MISSING). Display-only fix; recipes unchanged.

Ver 2.1
Crash fix: All recipe outputs corrected from D_ItemsStatic to D_ItemTemplate (caused EXCEPTION_ACCESS_VIOLATION). Added 14 missing recipes: Refined Copper and Refined Metal buy recipes, plus sell-back recipes for all materials that could previously only be bought. 66 total recipes.

Ver 2.0
Complete rebuild. Fixed missing RequiredMillijoules on all recipes (root cause of mod being broken). Added 25 new recipes: 9 bulk ore smelting at correct furnaces/benches, Cobalt/Lithium/Ruby/Obsid..

Ver 1.1
Rebuilt with correct game item names. 27 recipes.

Ver 1.0
Initial release (had invalid item references).

## Files Modified:
  Crafting-D_ProcessorRecipes (95 entries: 77 recipes of its own, 18 normal furnace recipes
    with the Electric Furnace taken out of their stations)
  Crafting-D_RecipeSets (3 entries)
  Traits-D_Processing (3 entries)
  Traits-D_Itemable (3 entries)
  Items-D_ItemsStatic (3 entries)
  Items-D_ItemTemplate (3 entries)

## Installation:
  1. Install JimK72's Icarus Mod Manager
     https://github.com/jimk72/IcarusModManager
  2. Download Exotic_Economy_Overhaul.EXMODZ
  3. Import via Mod Manager

----------------------------------------------------------------------
Made by AgentKush
https://github.com/AgentKush/Icarus-mods