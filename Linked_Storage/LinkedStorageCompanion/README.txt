Linked Storage Companion 1.0 - optional UE4SS add-on for Linked Storage, your PC only

What it does
------------
The companion makes the game's own crafting windows count the Linked Storage boxes near you:
- the bench window (F at a Linked Storage bench): boxes within 40 m of the bench;
- your personal crafting menu (Tab): boxes within 40 m of you.

Ingredient numbers include what the boxes hold, recipes light up when the game's own crafting rule passes with the
boxes counted like your pockets, and Max counts the boxes too. Craft takes what is needed from boxes within 40 m of
the bench (you must be within 8 m of the bench) or of you (Tab), just before the craft. At a bench it goes into the
bench, for Tab into your backpack. The boxes are used first. At a bench, what is already in the bench counts first,
then the boxes, and your backpack and hotbar cover only what the boxes lack. In the Tab menu the game always uses
your backpack first, then the boxes, then your hotbar. There is no chat line when it works, and one
"Linked Storage: ..." chat line when something goes wrong.

On a very large bench (hundreds of recipes) some recipes light up a few seconds after the window opens. A lit
recipe stays lit until something in storage changes. When you come back to a window after 10 s or more, its recipes
are checked again over a few seconds.

Without the companion, all of Linked Storage still works, and at benches you use the X wheel.

Limits of this version
----------------------
- Ingredient rows for "any raw fish" style inputs and for water or power show the game's own numbers. The recipe and
  the Craft button still count the boxes for them.
- Boxes beyond 40 m, things that are not storage (troughs, bowls) and fridge rules work as for deposit.
- Crafting from storage needs you within 8 m of the bench.
- Quick-crafting from the hotbar uses your pockets only.
- Recipes that need water (purified water, teas, coffee, cocoa, smoothies, ice water, and recipes with a water input)
  follow the game's own rule with the boxes counted like pockets. A water container in a box may be moved into the
  bench or your backpack together with the ingredients.
- If only water, power or the fill of a water container changes while a window stays open (no item count changes), a
  lit recipe can stay lit until storage changes or you open the window again. The Craft button always checks again,
  so nothing is crafted wrongly.
- Furnaces, campfires and other automatic processors keep their normal windows.

What you need
-------------
- Linked Storage installed through the Icarus Mod Manager.
- UE4SS 3.0.1 or 4.0.x (tested on 3.0.1 and 4.0.0) on your own PC. 4.0.x patch releases run but are untested; on any
  other UE4SS version the companion writes its start line and one more line in UE4SS.log, then does nothing. A
  server never needs UE4SS or the companion.
- The server and every player need the same Linked Storage version. A player with a different version may be
  disconnected a few seconds after joining, or see features misbehave.

Where this folder is
--------------------
The LinkedStorageCompanion folder (enabled.txt, this README.txt and Scripts\main.lua) comes with Linked Storage:
- after the Mod Manager installed Linked Storage:
  <Mod Manager folder>\Extracted_Mods\Linked_Storage\LinkedStorageCompanion
- or on GitHub: the folder Linked_Storage\LinkedStorageCompanion of github.com/AgentKush/Icarus-mods.
The Mod Manager does not put it into the game. Copy it yourself, as below.

Which UE4SS do I have?
----------------------
Open <Steam library>\steamapps\common\Icarus\Icarus\Binaries\Win64.
- A "ue4ss" folder with UE4SS.dll in it: UE4SS 4.x. Your Mods folder is Win64\ue4ss\Mods.
- UE4SS.dll directly in Win64: UE4SS 3.x. Your Mods folder is Win64\Mods.
- No dwmapi.dll in Win64: UE4SS is not installed.
- The second line of UE4SS.log (next to UE4SS.dll) names the version, for example "UE4SS - v3.0.1 Beta" or
  "UE4SS - v4.0.0".

Install UE4SS 4.0.0 (if you have no UE4SS)
------------------------------------------
1. Close Icarus.
2. On github.com/UE4SS-RE/RE-UE4SS/releases, open the release v4.0.0 and download UE4SS_v4.0.0.zip
   (8,758,673 bytes). Do not take a zDEV or experimental build.
3. Extract it into Win64. You then have Win64\dwmapi.dll and Win64\ue4ss\UE4SS.dll.

Install UE4SS 3.0.1 (instead of 4.0.0)
--------------------------------------
1. Close Icarus.
2. From the same page, release v3.0.1, download UE4SS_v3.0.1.zip (5,523,402 bytes).
3. Extract it into Win64. You then have Win64\dwmapi.dll, Win64\UE4SS.dll, Win64\UE4SS-settings.ini and Win64\Mods.
4. Known 3.0.1 problem: its BPModLoaderMod can crash UE4SS at start-up when the game folder holds deep folder trees
   (UE4SS issue #1092, fixed in 4.0.0). When that happens, no mod after it starts, including the companion. If you use
   no Blueprint "LogicMods", open Win64\Mods\mods.txt and change "BPModLoaderMod : 1" to "BPModLoaderMod : 0".
   We recommend 4.0.0.
5. On 3.0.1 the companion stops for the rest of the session at its first error, because UE4SS 3.x cannot recover
   from one safely (4.0.0 can). The windows are then vanilla until you restart the game.

Install the companion
---------------------
1. Close Icarus.
2. Copy the LinkedStorageCompanion folder (see "Where this folder is") into the Mods folder next to UE4SS.dll:
   - UE4SS 4.0.0: Win64\ue4ss\Mods\LinkedStorageCompanion\
   - UE4SS 3.0.1: Win64\Mods\LinkedStorageCompanion\
3. Check that these exist: LinkedStorageCompanion\enabled.txt and LinkedStorageCompanion\Scripts\main.lua.

You do not need to edit mods.txt: UE4SS starts every mod folder that holds enabled.txt.

Check that it works
-------------------
1. Start Icarus and open UE4SS.log (Win64\ue4ss\UE4SS.log on 4.0.0, Win64\UE4SS.log on 3.0.1). It should contain
   these lines (UE4SS puts a time stamp and "[Lua] " in front of each, on both versions):
     [LinkedStorage] companion 1.0 started (UE4SS ...)
     [LinkedStorage] pak: found, API 1 (needs 1)
     [LinkedStorage] hooks: 12 of 12 registered after ... polls (bench, crafting menu)
   The line "pak: not loaded yet, looking again every 30 s" can come first (seen on UE4SS 3.0.1), with "pak: found"
   30 s later.
2. In a world that runs Linked Storage, open a crafting window near a box. The log then adds:
     [LinkedStorage] session: linked
3. In game: put a recipe's ingredients in a box beside a bench, empty your pockets and open the bench. The ingredient
   numbers include the box, and Craft works.

Update the companion
--------------------
1. Close Icarus.
2. Delete the old LinkedStorageCompanion folder.
3. Copy the new one to the same place.
4. Update Linked Storage in the Mod Manager at the same time.

The companion checks the Linked Storage pak it finds: the link API number (1), and the 9 pak functions it calls with
their parameters. If they do not match, it does nothing and says so in UE4SS.log. Install both from the same Linked
Storage release.

Move from UE4SS 3.0.1 to 4.0.0 (optional)
-----------------------------------------
1. Close Icarus.
2. Move these out of Win64 into a backup folder: dwmapi.dll, UE4SS.dll, UE4SS-settings.ini, UE4SS.log and Mods.
3. Install 4.0.0 as above.
4. Copy LinkedStorageCompanion, and any other mod folders you still want, from the backup's Mods into
   Win64\ue4ss\Mods. Other mods may not support 4.0.0; check each one.
Keep only one layout.

Turn it off or remove it
------------------------
- Remove the companion: close Icarus and delete the LinkedStorageCompanion folder.
- Turn it off for a while: delete its enabled.txt, and put it back to turn it on again. A 0 in mods.txt does not stop
  a mod that has enabled.txt.
- All of UE4SS for one session (4.0.0 only): add --disable-ue4ss to the game's launch options in Steam.
- Remove UE4SS completely: delete Win64\dwmapi.dll, then Win64\ue4ss (4.0.0) or Win64\UE4SS.dll,
  Win64\UE4SS-settings.ini and Win64\Mods (3.0.1).
Linked Storage itself keeps working in every case.

Multiplayer
-----------
- A dedicated server needs only the merged Linked Storage pak: copy IMM_Merged_Mod_P.pak and IMM_Merged_Mod.txt into
  the server's Icarus\Content\Paks\mods. Never install UE4SS or the companion on a server for this mod.
- Every player on a Linked Storage server needs Linked Storage in their Mod Manager, the same version as the server.
- Before you join a game without Linked Storage, untick it in the Mod Manager and press Install All.
- Each player chooses for themselves. With the companion, the windows count boxes; without it, use X at the bench.
- On a server without Linked Storage, the companion does nothing.
- Boxes have no owner: anyone crafting within 40 m can use any linked box, as with deposit and the X wheel.

Conflicts
---------
Do not combine the companion with other "craft from storage" mods: Nearby Crafting, Nearby Storage Crafting and
Quick Stack, Craft From Chests, StorageLink and AutoCraft, or Thermal Innovation. The companion looks for their usual
folder names (only Nearby Crafting's is confirmed) and switches its crafting hooks off only when one of them is
enabled (its folder has enabled.txt, or mods.txt sets it to 1); a folder that is only present does not count. It
then writes why in UE4SS.log. The X wheel keeps working.

Settings
--------
- Keep HookProcessInternal = 1 and HookProcessLocalScriptFunction = 1 in UE4SS-settings.ini (the defaults). The
  companion needs them. If either is 0, the companion writes a "WARN hooks off in ..." line at start-up.
- To hide UE4SS's windows, set ConsoleEnabled, GuiConsoleEnabled and GuiConsoleVisible to 0. They are already 0 by
  default in 4.0.0.
- Linux or Steam Deck (Proton), untested with the companion: set the launch options to
  WINEDLLOVERRIDES="dwmapi=n,b" %command%

Troubleshooting
---------------
- No [LinkedStorage] line at all.
  - The folder may be in the wrong place. Near the top of UE4SS.log, "mods directory:" (3.0.1) or
    "mods directories:" (4.0.0) shows where mods must go.
  - Or UE4SS stopped early: on 3.0.1 the log ends at "Starting Lua mod 'BPModLoaderMod'" (#1092 above).
- "UE4SS x.y.z (...) is not supported". The companion runs only on UE4SS 3.0.1 or 4.0.x. Install UE4SS 4.0.0 (above).
- "WARN hooks off in <file>". Set HookProcessInternal and HookProcessLocalScriptFunction to 1 in that file and
  restart the game.
- "pak: not loaded yet, looking again every 30 s". Not a problem by itself: the companion looks again every 30 s for
  up to 10 minutes, and "pak: found" should follow.
- "pak: gave up looking after 21 tries (10 min)". No Linked Storage pak this companion can use was loaded. Install
  Linked Storage in the Mod Manager and press Install All; if a "pak: ..." line above it names another version,
  install both from the same release.
- "pak: no API number", "pak: API x on this PC, this companion needs y", or "pak: LS_... Idle." The companion and the
  Linked Storage pak come from different releases. Install both from the same release.
- "conflict: <mod> is enabled". Disable that mod (delete its enabled.txt, or set it to 0 in mods.txt) and restart.
- "session: no player link yet". Expected on servers without Linked Storage, or before any Linked Storage box is
  placed. It changes to "session: linked" by itself.
- "dedicated server install". The companion found the server exe and does nothing: remove it from the server.
- "another copy is running from <folder>". Two companion folders are installed; delete one.
- "companion stopped after an error (UE4SS 3.x ...)". UE4SS 3.0.1 only: the ERROR line above it says what failed.
  Restart the game; if it happens again, keep the log for a bug report, or move to UE4SS 4.0.0.
- Disconnected a few seconds after joining a server, or features misbehave there. A player with a different Linked
  Storage version than the server may see either: install the server's version.
- Anything else: Linked Storage 1.0 is a beta, tested on one PC. Open a Bug report on github.com/AgentKush/Icarus-mods
  (pick Other and name Linked Storage), and paste the [LinkedStorage] lines of your UE4SS.log.
