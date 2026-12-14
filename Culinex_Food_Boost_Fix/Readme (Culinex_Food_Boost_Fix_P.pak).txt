Culinex_Food_Boost_Fix_P.pak
----------------------------------------------------------------------
Mod Version: 2.10.1

Author: AgentKush

Compatible with Icarus: All Weeks

Mod Type: EXMOD

## Description:
Fixes Culinex (Chef's Backpack) 25% food effectiveness boost to apply to all cooked foods. Also adds raw chicken to the butchery bench.



Ver 2.10.1
Docs only: the README no longer says the boost stacks with the Larkwell White
armor set's food bonus. Since game build 27368224 that set is the cave set
"LM Deepground" and gives no food bonus. No gameplay change.

Ver 2.10
Fixed broken text in the food tooltips. The tooltips used special characters
(stars, long dashes, curly apostrophes) that turned into garbage after the mod
merge. All text is now plain: the rating reads like "Food Rating: 4/5 (A)" with
the same grade as before.
Added 13 foods the mod did not cover: Banana Chips, Banana Porridge, Frozen
Banana, Banana Tart, Banana Toast, Dried Fish Chunks, Fish Chowder, Freshwater
Tartare, Pickled Saltwater Fillet, Fish and Chips, Smoked Fillet Sandwich,
Coconut Fish Curry and Trophy Fish Feast. They now get the Chef's Backpack boost
and show their boosted stats and rating. The mod now covers 219 entries.
Fixed Chocolate Cake Piece: it raised food use by 15%. It now lowers it by 15%,
like the game.
Every entry now copies all of the current game data. 172 entries had lost the
game's "remove on click" setting, and Beer used an old icon. Only the boost and
the tooltip are the mod's own changes.
Tooltips no longer show raw stat names. For example "BaseSharedExperience_+%"
now reads "Shared XP" and "BaseAnimalThreatModifier_+%" reads "Perceived
Threat" (109 lines in 77 entries).
Fixed odd numbers in the tonic and drink tooltips. "+-62.5% Felling Rewards"
now reads "-62% Felling Rewards" and "+-625 Internal Temp" reads "-625 Internal
Temp". Values are rounded like the rest of the mod.
Meta Soda said it keeps hunger at bay. It now says thirst, like the game.
The Chef's Backpack now really boosts 10 tonics, drinks and Cooked Banana. Their
tooltips already showed the boost, but the game did not apply it.

Ver 2.9.1
New icon and banner, drawn from the mod's live data. No gameplay change.

Ver 2.9
Crash fix: the Raw_Chicken_Butchery recipe still pointed its Raw_Meat input at
D_ItemsStatic, which caused an EXCEPTION_ACCESS_VIOLATION when opening the Butcher
Bench. Changed to D_ItemTemplate. Every recipe reference now uses D_ItemTemplate.

Ver 2.8
Crash fix: Fixed 1 recipe output from D_ItemsStatic to D_ItemTemplate. Prevents EXCEPTION_ACCESS_VIOLATION when opening crafting stations.

Ver 2.7
Coverage pass against the current game data.

Ver 2.6
Added 15 new DLC food/drink/tonic modifier states with Chef's Backpack bonus descriptions. Added: AntiRadiation_Tonic, Antibiotic_Tonic, Antiparasitic_Tonic, Antipoison_Tonic, Ape_Tonic, Blood_Thinning_Tonic, Cooked_Banana, Drink_Cooling, Drink_Energised, Drink_Heated, Drink_Water, Healt..

Ver 2.5
Added Animal Gruel Rotten and Animal Silage entries. Mod now covers 191 entries total.

Ver 2.4
Added Food Rating system (S/A/B/C/D) based on stats-per-stomach-slot efficiency.

Ver 2.3
Simplified tooltips: show only boosted values. Added missing Thermos Coffee With Cream. Added Raw Food, Spoiled Meat, Seed entries. Added 15 Animal Feeds, 5 Animal Gruels, Animal Silage, and Filtered Trough Water.

Ver 2.2
Cleaned up tooltip formatting.

Ver 2.1
Added Chef's Backpack boosted stats to all food tooltips.

Ver 2.0
Major fix: switched from Level2 (field merge) to Level1 (full row replacement). Removed 6 banana foods that no longer exist in the game. Updated all 169 food entries to match current game data.

Ver 1.2
Added 12 new food items (175 total). Fixed 91 items losing vanilla talent bonuses.

Ver 1.1
Rebuilt from current game data (163 foods). Fixed fish food items to preserve Fish Food talent.

Ver 1.0
Initial release with 158 food items.

## Files Modified:
  Modifiers-D_ModifierStates  (219 entries)
  Crafting-D_ProcessorRecipes (1 entries)

## Installation:
  1. Install JimK72's Icarus Mod Manager
     https://github.com/jimk72/IcarusModManager
  2. Download Culinex_Food_Boost_Fix.EXMODZ
  3. Import via Mod Manager

----------------------------------------------------------------------
Made by AgentKush
https://github.com/AgentKush/Icarus-mods