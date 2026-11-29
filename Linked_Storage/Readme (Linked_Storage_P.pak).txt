Linked_Storage
----------------------------------------------------------------------
Mod Version: 1.0
Author: AgentKush
Compatible with Icarus: tested on build 26861028 (the 2026-11-26 update)
Mod Type: EXMOD (data) + Blueprint, with an optional UE4SS companion (LinkedStorageCompanion)

## Beta, tested on one PC
Version 1.0 is a beta. It was tested on one PC: JimK72's Mod Manager 2.5.2 with 51 other mods,
and UE4SS 4.0.0 and 3.0.1 as released. Please report problems (see "Report a problem" below).

## Description:
Use the storage boxes within 40 m without opening them.
- Deposit: tap X at a storage box. Your backpack items go onto the stacks of the same item in the
  boxes within 40 m of you, nearest box first (the game's own Add To Stacks, once per box). Items
  that no nearby box holds stay in your backpack.
- Bench X wheel: tap X at a crafting bench. The wedges show only icons: hover one to read its name
  in the middle of the wheel before you pick it.
  - Pull ingredients: moves the ingredients of the last recipe made at this bench from the boxes
    within 40 m into the bench. It does not craft.
  - Craft again: pulls them and crafts that recipe again at once.
  - Return leftovers to storage: moves every item type that a nearby box already holds out of the
    bench into the boxes, including finished items and the fuel of fuel benches.
  - Close.
- Craft from boxes (optional companion, UE4SS on your own PC): the bench window (F) and the Tab
  crafting menu count the boxes within 40 m, and Craft takes what is missing, boxes first. At a
  bench you must be within 8 m of it.
Deposit and the X wheel need only this mod, on dedicated servers too.

Ver 1.0
First release (beta): deposit to nearby boxes, the bench X wheel (Pull ingredients, Craft again,
Return leftovers) and the optional LinkedStorageCompanion for UE4SS 3.0.1 or 4.0.x, which makes the
bench window and the Tab menu count nearby boxes and craft from them.

## Installation:
  1. JimK72's Icarus Mod Manager: click Update data folder after every game update. Without it
     the merge is built from the old game tables.
  2. Download or import Linked_Storage.EXMODZ. Tick it and keep your usual mods ticked.
  3. Creative Mode OFF. With it on every recipe costs nothing, so nothing is taken from boxes.
  4. Install All Listed Mods.
  Dedicated server: copy IMM_Merged_Mod_P.pak and IMM_Merged_Mod.txt from your
  Icarus\Content\Paks\mods folder into the server's Icarus\Content\Paks\mods folder.
  The server needs no UE4SS.

## Multiplayer: the same version everywhere
- The server and every player need this same Linked Storage version. A player without it is
  expected to be disconnected a few seconds after joining; a player with a different version may
  be disconnected, or see features misbehave.
- Add or remove it on the server and on every player's PC together.
- Before you join a game without Linked Storage, untick it and press Install All Listed Mods.

## The companion (optional, your PC only)
The pak alone cannot change the game's crafting windows. The LinkedStorageCompanion folder is a
small UE4SS Lua mod for your own PC, and it comes in this download. After you import or download
the mod it is in:
  <Mod Manager folder>\Extracted_Mods\Linked_Storage\LinkedStorageCompanion
It is also on GitHub:
  https://github.com/AgentKush/Icarus-mods/tree/main/Linked_Storage/LinkedStorageCompanion
  1. Find your UE4SS in <Steam library>\steamapps\common\Icarus\Icarus\Binaries\Win64:
     Win64\ue4ss\UE4SS.dll is UE4SS 4.x (its Mods folder is Win64\ue4ss\Mods);
     Win64\UE4SS.dll is UE4SS 3.x (its Mods folder is Win64\Mods);
     no dwmapi.dll in Win64 means no UE4SS: install UE4SS 4.0.0 as the companion's README.txt says.
  2. Close Icarus and copy the LinkedStorageCompanion folder into that Mods folder.
  3. Start Icarus. UE4SS.log then has these [LinkedStorage] lines: "companion 1.0 started",
     "pak: found, API 1 (needs 1)" and "hooks: 12 of 12". On UE4SS 3.0.1 the pak line often comes
     about 30 s after the start.
  4. To update, replace the folder whenever you update Linked Storage in the Mod Manager.
It needs UE4SS 3.0.1 or 4.0.x (tested on 3.0.1 and 4.0.0; 4.0.0 recommended) and the companion
from this same release. A server never needs UE4SS or the companion. The companion's README.txt
and this mod's README.md have the details.

To undo: untick this mod and Install All Listed Mods again, and delete the companion folder.
It adds no items or buildings and saves nothing; items it moved stay where they are.
Never enable it together with another mod that sets WorldAltPressInteracts on any of the 6 rows
below: the mod merged last wins.

## Rows it changes (Mod Manager field merge)
- D_Interactions: new row LS_Interact (Blueprint /Game/BP/Mods/AgentKush/LinkedStorage/BP_LS_Interact).
- D_Interactable: WorldAltPressInteracts = [LS_Interact] on 6 rows: Deployable,
  Deployable_No_Power_Toggle, Deployable_Generator, Cooking_Station, Oxite_Dissolver and
  Slotable_Deployable. None of them has a tap-X action in the game, so nothing is replaced.
  Each list is replaced whole.
- D_TagQueries: new row LS_Linkable_Storage (storage boxes except food troughs and pet bowls).

## Blueprints
BP_LS_Interact, BP_LS_Manager and BP_LS_PlayerLink_A1 in /Game/BP/Mods/AgentKush/LinkedStorage/.
Their parents are the game's native classes; no game Blueprint is changed or copied.

## Report a problem
Open a Bug report on https://github.com/AgentKush/Icarus-mods/issues, pick "Other" as the mod,
write Linked Storage 1.0, and paste the [LinkedStorage] lines of your UE4SS.log into
"Screenshots / logs".

----------------------------------------------------------------------
Made by AgentKush
https://github.com/AgentKush/Icarus-mods
