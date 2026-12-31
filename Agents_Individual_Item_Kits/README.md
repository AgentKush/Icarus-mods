<div align="center">

# Agents Individual Item Kits

[![Version](https://img.shields.io/badge/v5.9-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/EXMOD-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=databricks&logoColor=white)]()
[![Compatibility](https://img.shields.io/badge/All%20DLCs-Compatibility-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=opensourceinitiative&logoColor=white)]()

2,857 individual item kits with real game icons across 20 categorized workshop tabs. Fair pricing based on complexity (5-300 credits).

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

---

## Overview

A comprehensive Workshop expansion featuring 2,857 individual item kits, each with its real in-game icon and organized into 20 dedicated workshop tabs. Every kit contains a single item, enabling precise inventory management and eliminating the need to craft items from scratch.

## Features

- **2,857 Individual Items** - Every craftable item and raw material available separately
- **Real Game Icons** - Each kit displays its actual in-game item icon for easy identification
- **20 Workshop Tabs** - Items sorted into logical categories (Armor, Weapons, Building, Food, etc.)
- **Armor Sorted by Slot** - Head → Chest → Arms → Legs → Feet per set for clean mix-and-match
- **5-Row Grid** - Tighter layout that fits more items on-screen at 1080p
- **Dynamic Pricing** - Fair costs based on item complexity and rarity (5-300 credits)

## Get Back Kits You Already Researched

Version 4.0 renamed every kit's research ID. If you researched kits on v1.0 to v3.1, the game still has that research saved under the old IDs, so those kits show as locked and ask for Ren again. Version 5.5 also merged 6 duplicate kits into the kit that gives the same item, and the tool moves their research to that kit too.

The **Restore_Kit_Research** tool renames the old IDs in your Icarus profile to the current ones, so those kits are researched again at no cost. It only changes kit research entries.

1. Close Icarus completely.
2. Open the `Restore_Kit_Research` folder that comes with this mod, or [download it here](https://github.com/AgentKush/Icarus-mods/tree/main/Agents_Individual_Item_Kits/Restore_Kit_Research) (get both files).
3. Double-click `Restore_Kit_Research.bat`.
4. Start Icarus. The restored kits show as researched again.

- It backs up your profile first (`Profile.json.kitrestore_<date>.bak`, next to the original).
- Running it again is safe. If there is nothing to restore, it changes nothing.
- To see what it would change without changing anything, run `Restore_Kit_Research.bat -DryRun`.
- Dedicated server or a custom save location: `Restore_Kit_Research.bat -PlayerDataPath "<PlayerData folder>"`.
- Kits that were retired in earlier versions (because the item left the game or the kit was dev-only) cannot come back. The tool lists any it finds in your profile.

## Good to Know

- Kit research is saved to your account, not to a character, so it stays when a character dies or you make a new one.
- You can research every kit, and kits need no tech tree, talents or levels. The game itself stops at 500 researched Workshop items in total; since v5.9 this mod lifts that limit for the whole Workshop.
- Kits cost only Ren: 5 to 300 to research, then about half that each time you buy one.

## Dedicated Servers

On a dedicated server it is the server, not your PC, that builds the items you order from the Orbital Exchange or carry down from orbit. If only your PC has this mod, the kits show in the Workshop but the server cannot make them, so they vanish when they arrive.

1. Build your mod list in JimK72's Mod Manager as usual.
2. Copy `IMM_Merged_Mod_P.pak` and `IMM_Merged_Mod.txt` from your game's `Icarus\Content\Paks\mods` folder into the same folder on the server.
3. Restart the server. Keep the same mods and versions on the server and on every player's PC.

## Workshop Categories

| Category | Items | Category | Items |
|----------|-------|----------|-------|
| Raw Resources | 123 | Shields | 10 |
| Refined Materials | 71 | Armor | 208 |
| Seeds | 51 | Attachments | 195 |
| Food | 327 | Tools | 109 |
| Drinks & Medicine | 117 | Gear | 68 |
| Melee Weapons | 99 | Building Pieces | 285 |
| Bows & Crossbows | 25 | Crafting Stations | 137 |
| Firearms | 26 | Deployables | 350 |
| Ammunition | 108 | Lighting | 54 |
| Explosives | 25 | Trophies & Decor | 469 |

## Pricing Structure

| Tier | Credit Range | Item Examples |
|------|--------------|---------------|
| Basic | 5-10 | Seeds, raw materials, basic ores |
| Standard | 20-35 | Food, building pieces, ammo, equipment |
| Advanced | 50-75 | Backpacks, legendary weapons, workshop animals, envirosuits |
| Premium | 100-300 | Rare materials, high-tier gear, specialized items |

## Technical Specifications

| Metric | Value |
|--------|-------|
| Individual Items | 2,857 |
| Workshop Category Groups | 20 |
| Icon Coverage | 100% (all icons verified against game data) |
| Price Range | 5-300 credits |
| Grid Layout | 5 rows × unlimited columns per category |

### Files Modified
- `Items-D_ItemsStatic.json` (2,857 entries)
- `Traits-D_Itemable.json` (2,857 entries)
- `Items-D_ItemTemplate.json` (2,857 entries)
- `Traits-D_Consumable.json` (2,857 entries)
- `Talents-D_TalentArchetypes.json` (1 entry)
- `Talents-D_TalentTrees.json` (1 entry)
- `Talents-D_Talents.json` (2,857 entries)
- `MetaWorkshop-D_WorkshopItems.json` (2,857 entries)

## Installation

1. Download the `.EXMODZ` file from this repository
2. Open JimK72's Icarus Mod Manager
3. Import the mod file
4. Enable and launch Icarus
5. Browse the 20 Workshop tabs to find individual items
6. Updating from v3.1 or older? Run the restore tool above to get your researched kits back
7. Playing on a dedicated server? Install the mod on the server too (see Dedicated Servers above)

## Compatibility

| Mod | Status |
|-----|--------|
| All AgentKush mods | Compatible |
| Other Workshop mods | Fine, unless they also replace the game file `UMG_Talent_Workshop` (the Workshop item tile): then only one of the two works |

## Version History

| Version | Changes |
|---------|---------|
| 5.9 | Fixed kits getting padlocked after a lot of research. The game only allows 500 researched Workshop items in total, counting its own items and every mod's, and then locks everything you have not researched yet. The Workshop now ignores that limit, so you can research every kit. Research and buying cost the same as before, and kits you already researched stay researched. Items that need a DLC, a mission or an earlier item stay locked until you have it. No kit was added, removed or moved. |
| 5.8.2 | Added kits for the 3 items the late December 2026 game updates released: the Skulk Fertility Serum (40 Ren to research, 20 to buy, like the other serums) and the craftable Camo and Synthetic Backpacks (50 Ren to research, 25 to buy, like the Cured Leather Backpack). They sit in the next free slots of the Drinks & Medicine and Armor groups. No other kit changed or moved. 2,857 individual item kits. |
| 5.8.1 | 17 December 2026: the 15 Larkwell armor kits now use the names the December 2026 game update gave the pieces. The Larkwell Martinez Tachyon, LM Beastmaster and LM Deepground kits are now Tachyon, Beastmaster and Deepground kits, for example Tachyon Head Armor Kit, and each kit says "Kit item contains 1x Tachyon Head Armor". Names only: research IDs, costs and layout are unchanged, so nothing has to be researched again. 2,854 individual item kits. |
| 5.8 | Added kits for the 5 Deepground armor pieces (the Larkwell White set: head, chest, arms, legs and feet) that the 14 December 2026 game update released. They sit in the next free slots of the Armor group and cost the same as the other Larkwell armor kits (35 Ren to research, 18 to buy). Later groups moved one column right to keep the gap between groups. 2,854 individual item kits. |
| 5.7 | Added 122 kits for new game items: the 19 new workshop pets (3 bunnies, 3 foxes, 9 lizards and 4 tortoises), vestiges and trophies for the bunny, fox, lizard and tortoise (38), 40 pet collars and bandanas, the MXC Dehumidifier and the Inaris Lantern (missed earlier) from the workshop, the fish pond and large fish pond, 3 terrariums, 5 faux boulders, faux log, butterfly hutch, birdhouse and garden waterfall, chain-link and fortified glass floor, wall and ramp, the paint brush, the captured bear cub and the woolly mammoth fertility serum. Each kit sits in the next free slots of its category and is priced like the closest existing kit. 2,849 individual item kits. |
| 5.6.1 | Removed the Fish Roll and Chilled Fish Platter kits: the game removed both foods in its 26 November 2026 update, so the kits could no longer give anything. Restore_Kit_Research lists them as retired. 2,727 individual item kits. |
| 5.6 | Updated for the 19 November 2026 game update. Added a kit for the new Advanced Armor Stand, the powered T4 stand that slowly repairs stored armor. 2,729 individual item kits across 20 workshop categories. |
| 5.5.2 | Restore_Kit_Research: research for the 6 duplicate kits v5.5 merged (Beer and Wine Bottle, two extra MXC Venom Arrows, second Platinum Sheath and Noxious Crust) now moves to the kit that gives the same item, so updating from v5.4 or older keeps it. The 7 kits removed in v5.4 (Electric Motor, Explosive Sniper Round, Slug Launcher, Building Upgrade Tool and three small signs) are now listed as retired instead of being reported as restored. Added a Good to Know section. No change to the kits themselves. |
| 5.5.1 | New icon and banner, drawn from the mod's live data. No gameplay change. |
| 5.5 | Icons, names, 22 new kits and 6 duplicates removed. Every kit icon now exists and matches its item: fixed 4 icons the game deleted, 9 leather placeholders and 19 wrong icons (seed, flag and Assault Rifle kits keep their own specific icons). Kits now use the game's real item names: branded workshop gear such as the Inaris and Shengong axes, bows and arrows no longer shows as just Axe Kit or Arrow Kit, the 11 kits called Seed Kit are named after their seed, and stack kits say how many they give (Wood x250). Added kits for the wall charging station, seed extractor, C0NT4CT device, both C0NT4CT upgrades and radio, HEAL device, biofuel pipe tool, Inaris powerbank, prototype power source, workshop repair kit, 9 workshop pets and livestock, the Sulfur Vesper trophy and orbital laser controls. Removed 6 kits that gave exactly the same item as another kit: the Beer and Wine Bottle kits (they gave a plain Glass Bottle), two extra MXC Venom Arrow kits, and second Platinum Sheath and Noxious Crust kits. 40 newer kits got the item tags every other kit already had. 2,728 individual item kits across 20 workshop categories. |
| 5.4 | Updated for the November 2026 game update. Added 17 kits for the new items - 11 fish dishes, Poultice Bandage, Kiwi Bait, Fish Paste Lure, Sandhorn Horn, Glass Display Cabinet and the Rifle Auto-Turret. Removed 7 kits for items the game can no longer build: Electric Motor and Explosive Sniper Round (deleted by the update), plus the Slug Launcher, Building Upgrade Tool and three small signs, which have no item data in the game. Dedicated servers: the server needs this mod installed too, or kits vanish when they arrive - see the readme. 2,712 individual item kits across 20 workshop categories. |
| 5.3 | Get back kits you already researched - v4.0 renamed every kit's research ID, so kits researched on v1.0 to v3.1 showed as locked and asked for Ren again. Close Icarus and run Restore_Kit_Research.bat (in the Restore_Kit_Research folder) to restore them for free; it backs up your profile first. Added 23 kits for items from the Sept 2026 update. Fixed 4 kits that gave nothing when used (Sandwyrm SMG, Scout SMG, Checkered Flag, Speeder Kit). Removed 2 kits for fish the game deleted and 2 duplicate kits that overwrote each other. Removed two properties (Icon, Category) from every workshop entry that the game does not read. 2,702 individual item kits across 20 workshop categories. |
| 5.2 | Fixed workshop grid clipping — items no longer overlap the top sell bar (Y offset shifted from 100 to 250). Re-sorted all 2,683 kits into 20 category groups with box-width spacing between each group for clear visual separation. Categories scroll left to right: Raw Resources → Refined Materials → Seeds → Food → Drinks & Medicine → Melee Weapons → Bows & Crossbows → Firearms → Ammunition → Explosives → Shields → Armor → Attachments → Tools → Gear → Building Pieces → Crafting Stations → Deployables → Lighting → Trophies & Decor. |
| 5.1 | Major cleanup and organization pass. Removed 23 dev/cosmetic kits (ExoticsReward, Spacesuit variants, Skin_Head variants) that couldn't spawn correctly. Removed the empty "Agents Individual Items" workshop tab. Re-sorted all 2,683 kits into 20 logical categories. Armor now sorted by slot per set (head → chest → arms → legs → feet) for clean mix-and-match. Seeds grouped together (previously scattered). Grid changed from 4 rows to 5 rows per category. Fixed 13 broken or mismatched icon paths (Polarbear Arm/Leg Armor, Reed/Sugar Cane seed packs, 5 seed variants, Rifle_Assault, Pig_Trophy, Charcoal_From_Wood, Dropship flare). |
| 5.0 | Added 650 new individual item kits, bringing total to 2,706. New content: full Alloy Armor set, ammo variants (Lithium, Uranium), arrow variants, 41 armor pieces, 45 attachments, 34 medicine & husbandry serums, 29 weapons (bows, spears), 70 tools & scanners, 49 food items, 58 refined resources, 150 decorations & vestiges, 69 Limestone building pieces, 18 workstations. Merged into existing 21 categories with matching pricing tiers. Removed 2 orphaned kits (FlagPole, Wood_Build_HalfNormal) that no longer exist in the game. Layout remains 4 rows per category so all new items fit within borderless 1080p bounds. |
| 4.1 | Rearranged the workshop grid to 4 rows × unlimited columns per category so kits no longer go off the bottom of the screen in borderless 1080p (the Workshop only scrolls horizontally). Fixed 2055 Item Kit icons that were showing the generic gray crate in inventory - each kit now uses its actual in-game item icon in D_Itemable so the Workshop grid and inventory both show the real icons. Category spacing preserved (21 groups, 900-unit gap between each). |
| 4.0 | Added real game icons to all 2,056 kits. Organized into 21 categorized workshop tabs (Armor, Weapons, Building, Food, Tools, etc.). Rebuilt talent grid layouts. Zero uncategorized items. |
| 3.1 | Description update |
| 3.0 | Added 657 new kits (fish, flags, props, seeds, food, animals, building pieces, envirosuits, legendary weapons, ammo, backpacks, and more). Fixed 4 broken item references. Total: 2,056 kits. |
| 2.1 | Week 213+ compatibility update |
| 2.0 | Complete reorganization into 73 categories, revised pricing system |
| 1.0 | Initial release |

---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
