<div align="center">

# Workshop Scroll Bar

[![Version](https://img.shields.io/badge/v1.1-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/Blueprint%20(UI)-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=unrealengine&logoColor=white)]()
[![Compatibility](https://img.shields.io/badge/All%20DLCs-Compatibility-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=opensourceinitiative&logoColor=white)]()

A **scroll bar for the Workshop side tabs**, so every tab stays on screen and reachable however many Workshop tab mods you run.

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

> Built from game build 27305688 (the 2026-12-11 update). **UI only**: it changes your own screen and nothing else. It does not touch your saves.

---

## The Problem

The Workshop (orbital research) screen shows one side tab per tab group. The game has **25**, and every mod that adds a Workshop tab adds one more. The tab list grows from the middle of the screen up and down, with nothing to stop it:

| Tabs | What you see in the game |
|---|---|
| 25 (game only) | Fits, between the currencies box and the key prompts |
| about 30 | The list runs over the currencies box (top left) and the key prompts (bottom left) |
| more than about 33 | The first and the last tabs fall off the screen and cannot be clicked |

Mod tabs are added at the end of the list, so they are the first to fall off.

## What It Does

| | Without this mod | With this mod |
|---|---|---|
| Tabs fit | List in the middle of the left side | **The same**: same place, same look |
| Too many tabs | List runs over the currencies box and the key prompts, then off the screen | List stops below the currencies box and above the key prompts; a thin **scroll bar** shows on its right |
| Mouse wheel over the tab list | Does not scroll the list | **Scrolls the list**, about one tab per wheel step |
| A tab cut off at the edge | - | Opens on the **first click** |
| Mouse wheel / drag over the graph | Moves the graph | **The same** |
| Controller | Tabs off the screen cannot be reached | The list **scrolls to the tab you move to** (seen in one test so far: please report it if it does not) |

Tested with 33 Workshop tabs. Works with any number of tabs (sized for 40 and more).

## How It Works

A Blueprint override of the game's Workshop screen, `/Game/BP/UI/Talents/Workshop/UMG_TalentView_Workshop`. The game's own tab list (`ArchetypeBox`) is moved, unchanged, into a new scroll box in the same place:

| Part | Setting |
|---|---|
| Scroll box place | Same slot as the game's tab list: left side, centred up and down, plus 230 top and 195 bottom padding (game UI units) |
| Room under the last tab | 35, so the last tab's "required level" line is not cut off |
| Mouse wheel | 2 x the engine step (64 units, about one 60-unit tab) |
| Controller / keyboard focus | Scrolls the focused tab into view (animated), 35 units from the edge |
| Scroll bar | Thin and purple, like the Workshop's own scroll bar; shown only when the tabs do not fit |
| Edge shadows | Off (the dark fade at the top and bottom edge of a scroll box), as in the game's own recipe list |

- **No game code changed**: all 12 functions of the screen are byte-identical to the game's.
- **No data rows**: the EXMOD sends nothing; only the screen file is replaced.
- **No saves touched**: nothing is stored in your character, prospect or world.
- Built by a script from the game's own file, so each game update is a re-run, not a redraw.

## Installation

Install via JimK72's Icarus Mod Manager: import `Workshop_Scroll_Bar.EXMODZ`, then **Install All**.

## Removing It

Turn the mod off (or delete it) in the Mod Manager, then install your mods again. The mod stores nothing, so you can remove it at any time: the Workshop goes back to the game's own tab list.

## Multiplayer

UI only: it changes only your own screen. The server and the other players do not need it.

## Compatibility

- Works with every mod that adds Workshop tabs (those are data mods).
- **Conflicts with any other mod that replaces the same Workshop screen file** (`UMG_TalentView_Workshop`). Only one of the two can load. None is known.
- **Game updates:** the mod carries a copy of the game's Workshop screen. If an update changes that screen, the copy is out of date and must be rebuilt (the build script checks the game file and stops when its layout changed). Until then, turn the mod off if the Workshop looks wrong.
- **Unreal Engine 5:** Icarus has announced a move to UE5 (no date yet). That update will change the format of the game files, so this UE4 file will not load there and the Workshop may fail to open. **Turn this mod off when the UE5 update arrives** until a UE5 build of this mod is out.

## Changelog

### v1.1 (2026-12-13)
- The scroll bar is now thinner and purple, like the Workshop's own scroll bar.

### v1.0 (2026-12-11)
- First release. Tested with 33 Workshop tabs: the list scrolls, a cut-off tab opens on the first click, and the graph pans and zooms as before.

---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
