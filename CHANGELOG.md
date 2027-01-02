# Changelog

All notable changes to the Icarus mod collection are documented here.

Each release is available as an EXMODZ download from [GitHub Releases](https://github.com/AgentKush/Icarus-mods/releases). Install via [JimK72's Mod Manager](https://github.com/Jimk72/Icarus_Software).

---

## 2027-01-02

- **Modular Buff Enhancer** `v1.2.1` — Fixed Chocolate Cake: it made you 15% hungrier, where the game's cake cuts food use by 15%. It now cuts it by 22%. Added 4 pet and tame auras (256 -> 260 total): Forager (Fox) 15% -> 22% foraging yield, Slow and Steady (Tortoise) 25% -> 38% slower food spoilage, the water aura (Tortoise and Chew) 30% -> 45% less water use, and the crop aura (Bunny and Pig) 50% -> 75% crop yield. No other buff changed.

## 2026-12-31

- **Agent's Individual Item Kits** `v5.9` — Fixed unresearched kits getting padlocked once you had researched 500 Workshop items, a limit built into the game. The mod now lifts it for the whole Workshop. Prices and existing research are unchanged. 2,857 kits.

## 2026-12-25

- **Slow Crafting (5x)** `v1.1.2` — The new Camo and Synthetic Backpacks are now 5x slower too. 2,048 recipes.
- **Faster Crafting** `v1.7.4` — The new Camo and Synthetic Backpacks are now 2x faster too. 2,331 recipes.
- **Fast Processing (5x, 10x, 15x, 25x, Instant)** `v5.3.2` — The new Camo and Synthetic Backpacks now craft faster too, in all five versions. 2,331 recipes each.

## 2026-12-24

- **Agent's Hidden Things** `v1.1.1` — The Camo and Synthetic Backpack kits now describe the new stats the game gave those backpacks when it released them today. Items, prices and research are unchanged.
- **Agent's Individual Item Kits** `v5.8.2` — Added kits for the new Skulk Fertility Serum (40 Ren to research, 20 to buy) and for the Camo and Synthetic Backpacks the game made craftable today (50 Ren to research, 25 to buy). 2,857 kits.
- **Slow Crafting (5x)** `v1.1.1` — The 2 new Skulk Fertility Serum recipes (normal and exotic) are now 5x slower too, like the other serums. 2,046 recipes.
- **Faster Crafting** `v1.7.3` — The 2 new Skulk Fertility Serum recipes are now 2x faster too. 2,329 recipes. Readme corrected: use either this or one Fast Processing mod, not both, because they change the same recipes.
- **Fast Processing (5x, 10x, 15x, 25x, Instant)** `v5.3.1` — The 2 new Skulk Fertility Serum recipes are now faster too, in all five versions. 2,329 recipes each.
- **Workshop Recyclers** `v5.11.4` — The new Camo and Synthetic Backpacks can be deconstructed for their full crafting cost, or incinerated. 5,586 recipes.
- **Workshop Recyclers** `v5.11.3` — 5 more fertility serums can be deconstructed or incinerated: the new Skulk serum, plus Boar, Ubis, Gribbler and Tusker. 5,582 recipes.

## 2026-12-20

- **Performance Optimizer** `v2.2.3` — Removed the engine settings pak (`Performance_Optimizer_P.pak`). It replaced three whole game settings files (`DefaultEngine`, `DefaultScalability`, `DefaultDeviceProfiles`) instead of adding to them, which can break online play, collision and other game settings. If you copied it into `Icarus\Content\Paks\mods\`, delete it. The data-table half is unchanged; a new, safe settings pak is planned for 3.0.
- **Extended Spoil Timers** `v1.3` — Food now really lasts 5x longer before it rots (raw meat 50 min instead of 10, cooked meat 2 h 13 min instead of 27 min), and ice, bait and volatile substance 3x longer. Earlier versions only changed how long dropped items stay on the ground (`DecayTime`), never the spoil time (`SpoilTime`). Fixed: saddle carts, landing pads and other never-despawn items vanished after about 28 hours. Spoil times now work alongside Hardcore Rebalance Pack and Performance Optimizer; only the ground-despawn time overlaps.
- **Slow Crafting (5x)** `v1.1` — Cooking keeps the normal speed: 180 recipes made at campfires, firepits, stoves, the cooking station, kitchen benches, smokers, roasters, drying racks and butchery benches are no longer slowed. Everything else is still 5x slower, and furnace smelting stays normal. 2,044 recipes (was 2,224).

## 2026-12-19

- **Hardcore Rebalance Pack (Normal Durability)** `v2.2.5` — NEW MOD. The full Hardcore Rebalance Pack 2.2.5 with the durability nerfs removed: the difficulty tiers no longer lower item durability (were -20% to -90%) and the 46 steel, titanium, lithium and meta gear rows keep the game's durability. Everything else is the same pack. Use it instead of Hardcore Rebalance Pack, not with it.
- **Slow Crafting (5x)** `v1.0` — NEW MOD. The opposite of Fast Processing: every recipe takes 5x longer than vanilla (a wood wall goes from about 2 to about 10 seconds), while furnace smelting keeps the normal speed. 2,224 recipes. Use it instead of Fast Processing or Faster Crafting, not with them; recipes another mod already times (Creature Drop Enhancer, UDA Terminal Laptop) are left to that mod.

## 2026-12-11

- **Workshop Scroll Bar** `v1.0` — NEW MOD. The Workshop side tabs get a scroll bar, so every tab stays on screen and clickable however many Workshop tab mods you run (tested with 33 tabs). UI only: it replaces the game's Workshop screen (`UMG_TalentView_Workshop`) and touches no saves.

## 2026-12-10

- **Bestiary Fix** retired. The game now has both of its fixes (Sulfur Worm kill XP and the Geothermal Spider skinning event), so the mod no longer changes anything. Its last release (v1.1.1) cut the game's Sulfur Worm kill XP from 2000 to 500, so remove it if you still have it installed.

## 2026-06-27

- **Taming & Tames Overhaul** `v1.1` — Added faster mounts (Husbandry_MountSpeed 5%->20%) and cheaper riding (Husbandry_RidingEfficiency doubled).
- **Better Mission Rewards** `v1.0` — NEW MOD. 2x credits, account XP, and faction reputation across all 173 reward-bearing faction missions (talent unlocks untouched).
- **Genetics & Breeding Overhaul** `v1.0` — NEW MOD. Doubles the Genetics talent rewards (mutation / twins / gestation / recovery / lineage / better wild genetics) and rebalances bloodline rarity (Wild 300->75, Alpha 10->25) so selective breeding is far less grindy.
- **Taming & Tames Overhaul** `v1.0` — NEW MOD. 3x faster taming, 2x faster breeding (+ double juvenile chance), half taming food, and 3x tame-growth XP across all 29 tameable creatures.
- **Solar Panel Expansion** `v1.1` — Added the Bunker Solar Panel as a 4th workshop kit.
- **Survival Attachments** `v1.1` — Added Arms (Endurance Brace, -25% stamina use) and Feet (Recovery Treads, +25% stamina regen) attachments for the empty arms/feet slots.
- **Tier Upgrade Forge** `v1.3` — Added Spear / Shovel / Sickle / Sledgehammer tier-upgrade paths (18 new recipes; previously only Pickaxe/Axe/Knife/Bow/Crossbow).
- **Ammo Crafting Overhaul** `v1.2` — Added 50x Sniper special-ammo batches (Explosive, Incendiary).
- **Creature Drop Enhancer** `v1.2` — Doubled drops now cover 15 more creatures (Komodo, Orka, Storca, Slinker, juveniles, tundra fauna).
- **No Food Spoilage** `v2.2` — Restored coconut ripening (young -> mid -> mature) broken by the no-spoil change; mature coconuts no longer rot. (#10)
- **Fish and Farming Boost** `v1.3` — StageMesh embedded so crops stay visible under farming-mod merges (NoSeedFatigue); fixed Sugar Cane reward (Sugar_Cane_Crops); added the 13 Elysium fish zones for full 70/70 coverage. (#9)
- **Fast Processing** `v5.1` (5x / 10x / 15x / 25x / Instant) — Reverted the v4.9 over-correction of the Scoria roof corner recipe — the game's recipe name really is the misspelled "Scoria_Bick_Roof_Corner", so the mod now matches it and that recipe gets the speed boost again.
- **Faster Crafting** `v1.6` — Reverted the v4.9 over-correction of the Scoria roof corner recipe — the game's recipe name really is the misspelled "Scoria_Bick_Roof_Corner", so the mod now matches it and that recipe gets the speed boost again.
- **Stack Size Overhaul** `v1.5` — Removed a stale test-item entry (Item_Light_Test) no longer in the game.
- **Hardcore Rebalance Pack** `v2.1` — Removed 4 stale XP-event references replaced by per-creature events.

## 2026-06-01

- **Fast Processing** `v5.0` (5x / 10x / 15x / 25x / Instant) — Fixed water dropping to negative millions on dedicated servers when crafting water-consuming recipes (soups, dough, pickled items, geode lamps, tempered glass, etc.). Restored the 500 MJ water floor — lost when the recipe list was rebuilt for the DangerousHorizons update — and applied it to all 67 water-consuming recipes across every speed variant. (#7)
- **UDA Terminal Laptop** `v1.2` — Fixed the laptop not placing (no deployment ghost). Switched the deployable blueprint from `BP_Terminal_C` (a lore-note BP that overrode interactions and blocked the placement preview) to `BP_Deer_Trophy_C`, the generic deployable the vanilla collectable laptop uses. (#8)

## 2026-04-12

- **Workshop Recyclers** `v5.4` — Two recycling machines (Biofuel T3 + Organic T4) plus Incinerator for instant item destruction.
- **Turret Variants** `v3.1` — Fixed 1 recipe outputs from D_ItemsStatic to D_ItemTemplate (crash fix).
- **Trap and Defense Expansion** `v1.2` — Fixed 23 recipe outputs from D_ItemsStatic to D_ItemTemplate (crash fix).
- **Tier Upgrade Forge** `v1.2` — Fixed 26 recipe outputs from D_ItemsStatic to D_ItemTemplate (crash fix).
- **Passive Ore Extractor Drills** `v7.6` — 23 passive ore extractors - one per ore type.
- **No Food Spoilage** `v2.1` — Fixed 134 recipe outputs from D_ItemsStatic to D_ItemTemplate (crash fix).
- **Night Vision Goggles** `v2.1` — Fixed 0 recipe outputs from D_ItemsStatic to D_ItemTemplate (crash fix).
- **Hidden Building Pieces** `v3.0.1` — Fixed 0 recipe outputs from D_ItemsStatic to D_ItemTemplate (crash fix).
- **Hardcore Rebalance Pack** `v2.0` — For survivors who think Icarus is too easy. 4-tier creature scaling, 37 alpha hunters, rebalanced horde waves, deadly weather, harsher survival. 1438 changes...
- **Exotic Economy Overhaul** `v2.1` — Crash fix - all recipe outputs corrected from D_ItemsStatic to D_ItemTemplate. Added 14 missing buy/sell recipes (Refined Copper, Refined Metal, sell-back fo...
- **Culinex Food Boost Fix** `v2.8` — Fixed 1 recipe outputs from D_ItemsStatic to D_ItemTemplate (crash fix).
- **Creature Drop Enhancer** `v1.1` — Fixed 209 recipe outputs from D_ItemsStatic to D_ItemTemplate (crash fix).
- **Creature Difficulty Scaling** `v2.3` — DarkAngel edition — adds affliction system (poison, concussion, sprains, bee swarms, komodo bites, sandworm poison, enraged buff), epic creatures with exotic...
- **Ammo Crafting Overhaul** `v1.1` — Fixed 48 recipe outputs from D_ItemsStatic to D_ItemTemplate (crash fix).
- **Agents Individual Item Kits** `v4.0` — 2056 individual item kits with real game icons in a single workshop tab.

## 2026-04-11

- **Workshop Recyclers** `v5.3` — Two recycling machines (Biofuel T3 + Organic T4) plus Incinerator for instant item destruction.
- **Waste Not** `v2.2` — Mining yields useful secondary resources instead of Stone.
- **Turret Variants** `v3.0` — Adds 15 new automated turret variants with unique characteristics.
- **Trap and Defense Expansion** `v1.1` — Defense expansion with 23 recipes using real game items.
- **Tier Upgrade Forge** `v1.1` — 26 tool/weapon upgrade recipes.
- **Stack Size Overhaul** `v1.3` — Increases stack sizes on 1232 items.
- **Solar Panel Expansion** `v1.0` — Adds all solar panels and the solar backpack to a dedicated Workshop tab with fair pricing.
- **Performance Optimizer** `v2.2` — Comprehensive FPS optimization - PAK config overrides (foliage/shadow/fog/LOD reduction) plus data table changes (reduced spawns, slower hordes, extended dec...
- **Passive Ore Extractor Drills** `v7.5` — 23 passive ore extractors - one per ore type.
- **No Food Spoilage** `v2.0` — Prevents all food spoilage.
- **Night Vision Goggles** `v2.0` — Adds craftable Night Vision Goggles with improved durability, no decay, lighter weight.
- **More Eye Colours** `v2.0` — Massive eye color expansion - 60 new colors across every color family, plus unlocked hidden content.
- **Modular Buff Enhancer** `v1.1` — Comprehensive buff enhancement - 83 core buffs plus 156 food buffs, all boosted by ~50%.
- **Modular Affliction Adjuster** `v2.0` — Comprehensive affliction adjustment - reduces stat penalties by ~50%, extends escalation times by ~50%, and reduces damage over time by ~50%.
- **Indestructible Tools & Weapons** `v1.8` — All tools, weapons, armor, buildings, doors, and crafting stations will never break.
- **Hidden Building Pieces** `v3.0.0` — Unlocks 60 hidden building pieces including diagonal curved sets, frames, corner stairs, roof peaks, and half-pieces for 11+ materials.
- **Hardcore Rebalance Pack** `v1.18` — For survivors who think Icarus is too easy. 4-tier creature scaling, 37 alpha hunters, rebalanced horde waves, deadly weather, harsher survival. 1438 changes...
- **Fish and Farming Boost** `v1.1` — Farming and fishing overhaul with 335 changes.
- **Faster Crafting** `v1.4` — All crafting and processing 2x faster.
- **Fast Processing (Instant)** `v4.8` — All crafting and processing instant.
- **Fast Processing (5x)** `v4.8` — All crafting and processing 5x faster.
- **Fast Processing (25x)** `v4.8` — All crafting and processing 25x faster.
- **Fast Processing (15x)** `v4.8` — All crafting and processing 15x faster.
- **Fast Processing (10x)** `v4.8` — All crafting and processing 10x faster.
- **Extended Wire and Pipe Tool** `v1.0` — Extends power cable and water/fuel pipe connection range by 10x.
- **Extended Spoil Timers** `v1.2` — Extends decay timers on 29 items.
- **Exotic Economy Overhaul** `v2.0` — Full currency exchange system. Buy and sell materials with Ren, convert between exotics and currencies, cross-convert ingots, and bulk smelt ores at the corr...
- **Dev Tools Kit** `v1.1.2` — Unlocks 10 hidden developer tools from the workshop including Thor Hammer (fly mode), Fireball, Inspection Tool, Transform Tool, Destroy Tool, and more.
- **Culinex Food Boost Fix** `v2.7` — Fixes Culinex (Chef's Backpack) 25% food effectiveness boost to apply to all cooked foods.
- **Creature Drop Enhancer** `v1.0` — Doubles all creature butchery and skinning outputs across 62 recipes.
- **Creature Difficulty Scaling** `v2.2` — Dynamic creature level scaling for level 500 cap. v2.3: DarkAngel edition — adds affliction system (poison, concussion, sprains, bee swarms, komodo bites, sa...
- **Bestiary Fix** `v1.0` — Adds missing Kill/Skin experience events for Sulfur Worm, Sulfur Vesper, Cave Worm, and Vesper to help Bestiary tracking.
- **Armor Set Bonuses Enhanced** `v2.0` — Enhanced armor set bonuses with 3-piece partial bonuses for mix-and-match builds.
- **Ammo Crafting Overhaul** `v1.0` — 48 new ammo recipes.
- **Always Show Buildings On Map** `v1.0` — Always shows player-built structures on the map and minimap without requiring any special stats or radar.
- **Agents Individual Item Kits** `v3.1` — 2056 individual item kits with real game icons in a single workshop tab.
- **Agent's BioLab** `v2.0` — Adds all Bio Lab Legendary weapons to the Workshop! Includes Frontier Revolver, Kinetic Rifle, Tactical Bow, Mining Armature, Ape Club, Heavy Flamethrower, A...
- **Absolute Chaos - Core** `v0.2.1` — Base layer of the Absolute Chaos modpack.

---

*This changelog is generated from GitHub release tags. For detailed mod descriptions, see the [README](README.md) or [browse mods online](https://agentkush.github.io/Icarus-mods/).*