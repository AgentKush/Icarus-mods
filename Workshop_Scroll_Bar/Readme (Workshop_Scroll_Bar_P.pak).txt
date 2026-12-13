Workshop_Scroll_Bar
----------------------------------------------------------------------
Mod Version: 1.1
Author: AgentKush
Compatible with Icarus: All Weeks (built from game build 27305688, the 2026-12-11 update)
Mod Type: EXMOD (no data rows) + Blueprint override (UI only)

## Description:
The Workshop (orbital research) screen lists one side tab per tab group. The game has 25,
and every mod that adds a Workshop tab adds one more. At about 30 tabs the list runs over
the currencies box (top left) and the key prompts (bottom left), and past about 33 tabs the
first and last tabs fall off the screen and cannot be clicked.

This mod puts the tab list in a scroll box:
- While the tabs fit, the list looks and sits exactly as in the game.
- When there are more, the list stops above the key prompts and below the currencies box,
  and a thin purple scroll bar shows on its right.
- Mouse wheel over the tab list: scrolls the list (about one tab per wheel step).
  Mouse wheel and drag over the tree graph still move the graph as before.
- A tab cut off at the edge opens on the first click.
- Controller: the list scrolls to the tab you move to (seen in one test so far).

No game code is changed and no data rows are sent: the game's own tab list is moved into
the scroll box. Works with any number of tab mods.

Ver 1.1
The scroll bar is now thinner and purple, like the Workshop's own scroll bar.

Ver 1.0
First release. Tested with 33 Workshop tabs.

## Good to know:
- UI only: it changes only your own screen. It does not touch your saves, characters or
  prospects. The server and other players do not need it.
- It replaces the game's Workshop screen file (UMG_TalentView_Workshop). Another mod that
  replaces the same file cannot run together with this one (only one of the two would load).
- After a game update that changes the Workshop screen, this mod must be rebuilt. If the
  Workshop looks wrong after an update, turn this mod off until a new version is out.
- After the planned move of Icarus to Unreal Engine 5, turn this mod off until a UE5 build
  is out.

## Removing it:
Turn the mod off (or delete it) in the Mod Manager and install your mods again. Nothing is
saved by this mod, so you can remove it at any time; the Workshop goes back to the game's
own tab list.

## Installation:
  1. Install JimK72's Icarus Mod Manager
  2. Download Workshop_Scroll_Bar.EXMODZ
  3. Import via Mod Manager

----------------------------------------------------------------------
Made by AgentKush
https://github.com/AgentKush/Icarus-mods
