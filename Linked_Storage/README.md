<div align="center">

# Linked Storage

[![Version](https://img.shields.io/badge/v1.0-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Status](https://img.shields.io/badge/Beta-Status-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/EXMOD%20%2B%20Blueprint-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=unrealengine&logoColor=white)]()
[![Companion](https://img.shields.io/badge/UE4SS%20Lua%20%28optional%29-Companion-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=lua&logoColor=white)]()

Use the **storage boxes within 40 m** without opening them: **tap X at a box** to stack your backpack into them, **tap X at a bench** to pull a recipe's ingredients out of them, and with the **optional UE4SS companion** craft from them in the game's own bench window and Tab menu.

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

> **Beta, tested on one PC.** Version 1.0 was tested on one PC: JimK72's Mod Manager 2.5.2 with 51 other mods, and UE4SS 4.0.0 and 3.0.1 as released (see [Tested With](#tested-with)). It may behave differently on other set-ups. If something goes wrong, please [report it](#how-to-report-a-problem) with the `[LinkedStorage]` lines of your UE4SS.log.

---

## What It Does

| Feature | What you do | What happens | Needs |
|---|---|---|---|
| **Deposit** | Tap **X** at a storage box | Your backpack items go onto the matching stacks in the boxes within 40 m of you | This mod |
| **Bench X wheel** | Tap **X** at a crafting bench | A wheel that pulls the last recipe's ingredients from the boxes, crafts it again, or returns leftovers to the boxes | This mod |
| **Craft from boxes** | Open a bench (**F**) or your crafting menu (**Tab**) | The ingredients count the boxes within 40 m, and Craft takes what is missing, boxes first | This mod plus the optional [companion](#the-companion-optional) on your own PC |

Deposit and the X wheel need no UE4SS, so they work for every player, on dedicated servers too. On a controller, the tap-X button is **LB**.

## Deposit

- Tap X at any storage box. The prompt reads "Deposit to nearby storage (N boxes)".
- Your **backpack** items go onto the stacks of the same item in the boxes within 40 m of you, nearest box first. This is the game's own Add To Stacks, run once per box, so each box it touches is also re-stacked.
- It only adds to stacks a box already holds. An item that no nearby box holds stays in your backpack, and an empty box gets nothing. Your hotbar is never touched.
- A chat line says how many boxes took items.
- Hold X still picks the box up, as in the game.

## The Bench X Wheel

Tap X at a crafting bench, such as the Crafting Bench, the Fabricator or the Manufacturer. The prompt reads "Craft from nearby storage (N boxes)", and the wheel uses the boxes within 40 m of the bench.

| Wedge | What it does |
|---|---|
| **Pull ingredients: _item_ ×N** | Moves the ingredients of the last recipe made at this bench, for the same amount, into the bench. It does not craft. |
| **Craft again: _item_ ×N** | Pulls the same ingredients and **starts crafting at once**. |
| **Return leftovers to storage** | Moves **every item type that a nearby box already holds** out of the bench into those boxes, **including finished items and the fuel a fuel bench (such as a stove) keeps**. Items that no box holds stay in the bench. Offered only while the bench is idle and its queue is empty. |
| **Close** | Closes the wheel. |

- **The wedges show only icons.** Hover a wedge (or move the left stick to it) and read its name in the middle of the wheel before you pick it. Craft again crafts straight away and uses the materials from the boxes; nothing is lost, they become the crafted items.
- Pull and Craft again take from the boxes first, nearest first. Your backpack and hotbar fill only what the boxes lack.
- The wheel remembers the **last recipe made at that bench, by anyone**. That memory is not saved: after you load a game, craft once at the bench before Pull and Craft again come back. Until then the wheel offers "No recent recipe at this bench", Return leftovers and Close, or only a chat line when there is nothing to return.
- Each pick posts one chat line that says what moved.
- Furnaces, campfires and other automatic processors get no X prompt.

## Crafting From Boxes (with the companion)

With the [companion](#the-companion-optional) on your PC, the game's own crafting windows count the linked boxes:

- **Bench window (F at a bench):** the ingredient rows, recipe tiles, Craft and Max count the boxes within 40 m of the bench. You must be within 8 m of the bench.
- **Tab menu (your own crafting):** the same, with the boxes within 40 m of you.
- **Craft** moves what is missing just before the craft: into the bench, or into your backpack for the Tab menu. At a bench, what is already in the bench counts first, then the boxes, and your backpack and hotbar cover only what the boxes lack. In the Tab menu the game always uses your backpack first, then the boxes, then your hotbar.
- There is **no chat line when it works**, and one "Linked Storage: ..." chat line when something goes wrong. Nothing is lost when a craft is refused.

Without the companion, the windows count only your pockets and the bench, as in the game; use the X wheel at benches.

## Installation

1. In JimK72's Icarus Mod Manager, click **Update data folder** after every game update. Without it the merge is built from the old game tables.
2. Download Linked Storage in the Mod Manager, or import `Linked_Storage.EXMODZ`. Tick it and keep your other mods ticked.
3. Keep **Creative Mode** off. With it on every recipe costs nothing, so nothing is taken from the boxes.
4. Press **Install All Listed Mods**.
5. Optional: install the [companion](#the-companion-optional) on your own PC.

## Multiplayer and Dedicated Servers

- **The server and every player need the same Linked Storage version.** A player without Linked Storage is expected to be disconnected a few seconds after joining a Linked Storage game; a player with a different version may be disconnected, or see features misbehave.
- **Add or remove it on the server and on every player's PC together.**
- **Before you join a game without Linked Storage, untick it and press Install All Listed Mods.** Tick it again, and press Install All, before you go back to a Linked Storage game.
- **Dedicated server:** copy `IMM_Merged_Mod_P.pak` and `IMM_Merged_Mod.txt` from your game's `Icarus\Content\Paks\mods` folder into the server's `Icarus\Content\Paks\mods` folder, and restart the server. The server needs no UE4SS, and never the companion (on a server install the companion does nothing).
- The companion is each player's own choice: with it, that player's windows count the boxes; without it, that player uses X at the bench.
- Right after you join, the X wheel may answer "Linked Storage: not connected yet. Try again in a few seconds."
- Boxes have no owner: any player in range can deposit into, pull from and craft from any linked box.

## The Companion (optional)

**LinkedStorageCompanion** is a small UE4SS Lua mod for **your own PC only**. It changes what the bench window and the Tab menu show, and asks Linked Storage for the items just before you click Craft. It makes no network calls and writes no files.

**It comes in the download.** After you download or import Linked Storage, the folder is in:

```
<Mod Manager folder>\Extracted_Mods\Linked_Storage\LinkedStorageCompanion
```

It is also on GitHub: [Linked_Storage/LinkedStorageCompanion](https://github.com/AgentKush/Icarus-mods/tree/main/Linked_Storage/LinkedStorageCompanion) (three files: `enabled.txt`, `README.txt` and `Scripts\main.lua`). Its `README.txt` has every detail; the steps are below.

**What you need**
- Linked Storage installed through the Mod Manager (Install All pressed).
- **UE4SS 3.0.1 or 4.0.x** on your own PC. **4.0.0 is recommended.** 4.0.0 and 3.0.1 are the tested versions; a later 4.0.x release runs but is untested. On any other UE4SS version the companion writes its start line and then one line in UE4SS.log that names your version and the supported ones, and does nothing else.
- The companion and Linked Storage from the same release.

### 1. Which UE4SS do I have?

Open `<Steam library>\steamapps\common\Icarus\Icarus\Binaries\Win64`:
- a `ue4ss` folder with `UE4SS.dll` in it: **UE4SS 4.x**, and your Mods folder is `Win64\ue4ss\Mods`;
- `UE4SS.dll` directly in `Win64`: **UE4SS 3.x**, and your Mods folder is `Win64\Mods`;
- no `dwmapi.dll` in `Win64`: UE4SS is not installed. Install 4.0.0 (step 2).

The second line of UE4SS.log (next to UE4SS.dll) names the version, for example "UE4SS - v4.0.0".

### 2. Install UE4SS 4.0.0 (only if you have no UE4SS)

1. Close Icarus.
2. On [github.com/UE4SS-RE/RE-UE4SS/releases](https://github.com/UE4SS-RE/RE-UE4SS/releases), open the release v4.0.0 and download `UE4SS_v4.0.0.zip` (8,758,673 bytes). Do not take a zDEV or experimental build.
3. Extract it into `Win64`. You then have `Win64\dwmapi.dll` and `Win64\ue4ss\UE4SS.dll`.

### 3. Copy the companion

1. Close Icarus.
2. Copy the `LinkedStorageCompanion` folder into your Mods folder:
   - UE4SS 4.x: `Win64\ue4ss\Mods\LinkedStorageCompanion\`
   - UE4SS 3.x: `Win64\Mods\LinkedStorageCompanion\`
3. Check that `LinkedStorageCompanion\enabled.txt` and `LinkedStorageCompanion\Scripts\main.lua` are there. If either is missing, take the folder from GitHub. You do not need to edit mods.txt.

### 4. Check that it works

Start Icarus and open UE4SS.log (`Win64\ue4ss\UE4SS.log` on 4.x, `Win64\UE4SS.log` on 3.x). It should contain these lines (UE4SS adds a time stamp and "[Lua] " in front):

```
[LinkedStorage] companion 1.0 started (UE4SS ...)
[LinkedStorage] pak: found, API 1 (needs 1)
[LinkedStorage] hooks: 12 of 12 registered after ... polls (bench, crafting menu)
```

In a world with Linked Storage, open a crafting window near a box: the log then adds `[LinkedStorage] session: linked`. On UE4SS 3.0.1 the first look often finds the Linked Storage pak not loaded yet; the companion looks again every 30 s, and one retry is normal.

If a line is missing:
- **No `[LinkedStorage]` line at all:** the folder is in the wrong place (near the top of UE4SS.log, "mods directory:" on 3.0.1 or "mods directories:" on 4.0.0 shows where mods go), or on UE4SS 3.0.1 UE4SS stopped at BPModLoaderMod (see [UE4SS notes](#ue4ss-notes)).
- **The companion gave up looking for the pak:** Linked Storage is not installed, or Install All was not pressed.
- **A pak line about an API number or a function:** the companion and Linked Storage come from different releases. Install both from the same release.
- **A `conflict:` line:** another "craft from storage" mod is enabled (see [Compatibility](#compatibility)).
- **`session: no player link yet`:** normal in a game without Linked Storage, or before any linked box is placed. It changes to `session: linked` by itself.

### 5. Update, turn off or remove

- **Update:** close Icarus, delete the old `LinkedStorageCompanion` folder and copy the new one, whenever you update Linked Storage in the Mod Manager. Every Linked Storage release ships its own companion.
- **Turn it off for a while:** delete its `enabled.txt`; put it back to turn it on again.
- **Remove it:** close Icarus and delete the `LinkedStorageCompanion` folder. Linked Storage keeps working without it.

The companion's `README.txt` also covers moving from UE4SS 3.0.1 to 4.0.0 and removing UE4SS.

### UE4SS notes

- Keep `HookProcessInternal = 1` and `HookProcessLocalScriptFunction = 1` in UE4SS-settings.ini (the defaults): the companion needs them. If either is 0, the companion writes a "WARN hooks off in ..." line in UE4SS.log at start-up.
- **UE4SS 3.0.1:** its BPModLoaderMod can crash UE4SS at start-up when the game folder holds deep folder trees (UE4SS issue #1092, fixed in 4.0.0). Then no mod after it starts, the companion included. If you use no Blueprint "LogicMods", open `Win64\Mods\mods.txt` and change `BPModLoaderMod : 1` to `BPModLoaderMod : 0`.
- **UE4SS 3.0.1:** the companion stops for the rest of the session at its first error, because UE4SS 3.x cannot recover from one safely (4.0.0 can). The windows are then as in the game until you restart it.
- Linux and Steam Deck (Proton) are untested.

## Controller

- **LB** is the tap-X button: it opens the wheel at a bench and deposits at a box. Move the left stick to highlight a wedge (its name shows in the middle), release **RT** to pick it, and press **Start** to close the wheel. This controller input passed at the bench wheel in an early test, in single player and on a dedicated server; deposit with LB was not tried, and the release wheel itself was tested with the mouse.
- **Crafting from boxes was tested with the mouse.** Pressing Enter, or a controller button, on Craft is untested: if Craft does nothing that way, click Craft with the mouse. Nothing is lost either way.

## Compatibility

- **The tap-X list.** A mod that sets the tap-X list (`WorldAltPressInteracts`) on any of the 6 rows Linked Storage uses, or a pak that ships whole `D_Interactable`, `D_Interactions` or `D_TagQueries` tables, removes Linked Storage's X prompt or loses its own: the mod merged last wins. "Pickup and Move" may be such a mod; that is not checked. No other mod in this collection touches these rows.
- **Other "craft from storage" UE4SS mods:** do not combine them with the companion (Nearby Crafting, Nearby Storage Crafting and Quick Stack, Craft From Chests, StorageLink and AutoCraft, Thermal Innovation). The companion looks for their usual folder names (only Nearby Crafting's is confirmed): when it finds one of them enabled, it switches its crafting hooks off and says why in UE4SS.log. The X wheel keeps working.
- **Creative Mode** makes every recipe free, so nothing is taken from the boxes.
- Other mod managers are untested.

## Limits

**Where it works**
- The range is 40 m around you (deposit, the Tab menu) or around the bench (the wheel, the bench window), and only the 32 nearest boxes count.
- A 40 m range covers a big base, but still only the 32 nearest boxes count: with more linked boxes than that in range, the farther ones are left out.
- Linked boxes are the game's storage items (the `Item.Deployable.Storage` tag), except food troughs and pet food bowls. A modded box that uses its own interactable row gets no X prompt.
- Deposit takes from your backpack only, and only adds to stacks a box already holds.
- Crafting from boxes at a bench needs you within 8 m of it.

**The X wheel**
- Icons only: hover a wedge to read its name. Craft again crafts at once.
- Pull ingredients and Craft again use the last recipe made at that bench, by anyone, and that memory is not saved.
- Return leftovers moves every item type a nearby box already holds, including finished items and the fuel of fuel benches.
- Craft again on a bench whose queue you stopped yourself: the stopped entry runs first (the game's own Craft button does the same), but the chat line names your recipe as if it had started.
- On a server, the ×N the wheel offers can be an earlier count of the same recipe.

**The companion**
- It needs UE4SS 3.0.1 or 4.0.x on your own PC (4.0.0 recommended). It was tested on UE4SS 3.0.1 with its bundled mods off, and on UE4SS 4.0.0 with its bundled mods on.
- Quick-crafting from the hotbar uses your pockets only.
- Ingredient rows for water, power and "any raw fish" style inputs show the game's own numbers; the recipe and the Craft button still count the boxes for them.
- A Tab craft needs room in your backpack for what it takes from the boxes. With a full backpack it is refused with one chat line, and nothing is lost.
- On a very large bench (hundreds of recipes) some recipes light up a few seconds after the window opens, and a slow PC may stutter briefly.
- There is no chat line when crafting from boxes works.

**Multiplayer**
- The server and every player need the same version (see [Multiplayer](#multiplayer-and-dedicated-servers)).
- After a deposit into nearly full boxes on a server, your backpack can show an old count until that slot changes. That is a bug of the game itself; its own Store All triggers it too.
- Tested: one player on a local dedicated server. Untested: listen hosts, two players at one box, and a player without the companion on a server.

## Tested With

Version 1.0 was tested on **one PC**, on Icarus build 26861028:
- JimK72's Icarus Mod Manager 2.5.2, with Linked Storage and 51 other mods merged;
- single player with UE4SS 4.0.0 as released (its bundled mods on);
- one player joining a local Icarus Dedicated Server, with UE4SS 3.0.1 on the player's PC and none on the server.

Not tested: other PCs, other Mod Manager versions, other UE4SS versions and other Lua mod sets, Linux and Steam Deck, listen hosts and more than one player.

## How to Report a Problem

1. Open a [Bug report](https://github.com/AgentKush/Icarus-mods/issues/new?template=bug_report.yml).
2. Under "Which mod?" pick **Other**, write **Linked Storage** in the report, and enter the mod version (1.0).
3. Paste the `[LinkedStorage]` lines of your UE4SS.log into **"Screenshots / logs"** (`Win64\ue4ss\UE4SS.log` on UE4SS 4.x, `Win64\UE4SS.log` on 3.x). Without the companion, write down the chat line you saw.
4. Say whether you play single player, host, or join a server, and which other mods you use.

## Removing It

- Untick Linked Storage, press **Install All Listed Mods**, and delete the companion folder. On a server, remove it there at the same time.
- Linked Storage saves nothing; two test worlds played with it were checked, and their saves hold no trace of it. Items it moved stay where they went.

## How It Works

- **8 data rows** (Mod Manager field merge):
  - `D_Interactions`: a new row `LS_Interact`, whose behaviour is the Blueprint `BP_LS_Interact`;
  - `D_Interactable`: the tap-X list `WorldAltPressInteracts` = [`LS_Interact`] on 6 rows: `Deployable`, `Deployable_No_Power_Toggle`, `Deployable_Generator`, `Cooking_Station`, `Oxite_Dissolver` and `Slotable_Deployable`. None of them has a tap-X action in the game, so nothing is replaced;
  - `D_TagQueries`: a new row `LS_Linkable_Storage`, storage boxes except food troughs and pet food bowls.
- **3 Blueprints** in `/Game/BP/Mods/AgentKush/LinkedStorage/`: `BP_LS_Interact` (the X prompt, deposit and the wheel), `BP_LS_Manager` (on the server: gives each player a link) and `BP_LS_PlayerLink_A1` (that link, link API 1, which the companion talks to). Their parents are the game's native classes; no game Blueprint is changed or copied.
- **Nothing is saved.** The Blueprints add components only while the game runs, and keep no saved values.
- The companion reads the game's crafting windows and changes only what they show. Every item move is done by Linked Storage's Blueprints, on the server, which checks each request.

## Roadmap

Planned for later versions (not in 1.0):
- **Dump everything.** Depositing will also store items that no nearby box holds yet: those go into any linked box with free space, so your backpack empties completely. Items that a box already holds still go onto their matching stacks first.
- **Craft the missing parts first.** If a recipe is short of a part you can make, the bench crafts that part first, then the item you asked for. Say you want a Carpentry Bench but have no Copper Nails: if you have Copper Ingots, the bench makes the nails, then the Carpentry Bench. Parts made for the craft stay in the bench until the item is finished; any leftovers then go back to the nearby boxes.
- **Repair Bench support.** In 1.0 the Repair Bench doesn't use the boxes at all. Repairing an item there will take the repair materials from nearby storage, like the crafting benches do.
- **Hotbar quick-craft from nearby boxes.** Pressing the key of a faded hotbar slot (the game's quick-craft) will also pull the materials from nearby storage, so you can keep building without emptying chests first.
- **Furnaces and other machines keep themselves running.** Furnaces, kilns and similar processors will pull ore and other inputs from nearby storage on their own, and top up their fuel, so production carries on while you do something else.
- **Finished items go to storage.** Machines that work on their own will move what they make into nearby chests, so they never back up. The player's own crafting benches keep their items.
- **A storage terminal** that shows what the linked boxes hold in one place, and keeps items stocked. Set a target amount for anything, say 100 stone walls; when you take some out, the terminal orders the missing ones from the crafting benches and refills to the target (take 15 of 100 and it orders 15 more).
- **Deep ore drills send their ore home.** Ore mined by Deep Mining Ore Drills anywhere on the map can be pulled into the storage at your base, so the furnaces there keep working without trips out to the drills.

## Changelog

### v1.0 (beta)
- First release, marked beta (tested on one PC).
- Deposit: tap X at a storage box to add your backpack items to the matching stacks in the boxes within 40 m.
- Bench X wheel: Pull ingredients, Craft again and Return leftovers, with the boxes within 40 m of the bench.
- Optional LinkedStorageCompanion (UE4SS 3.0.1 or 4.0.x, your own PC only, inside the download): the bench window and the Tab menu count the boxes within 40 m and craft from them, boxes first.

---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
