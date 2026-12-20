<div align="center">

# Extended Spoil Timers

[![Version](https://img.shields.io/badge/v1.3-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/EXMOD-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=databricks&logoColor=white)]()
[![Compatibility](https://img.shields.io/badge/All%20DLCs-Compatibility-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=opensourceinitiative&logoColor=white)]()

Food takes 5x longer to rot; ice, bait and volatile substance last 3x longer. Dropped items also stay on the ground longer before they despawn.

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

---

## Changes

Times are for food in a normal bag or box. Fridges and freezers slow spoiling further, as in the base game.

### Food (5x longer before it rots)
| Food | Vanilla | With this mod |
|------|---------|---------------|
| Raw meat and raw fish (also grilled fish) | 10 min | 50 min |
| Mature coconut | 10 min | 50 min |
| Most cooked dishes: soups, stews, savoury pies, curries, egg dishes, cake slices, dough | 13 min | 1 h 7 min |
| Fruit and vegetables, and simple dishes made from them (porridge, onion soup, banana bread) | 13 min | 1 h 7 min |
| Kiwifruit sorbet | 13 min | 1 h 7 min |
| Cream | 15 min | 1 h 15 min |
| Raw chicken | 20 min | 1 h 40 min |
| Cooked meat, fish, chicken and bacon | 27 min | 2 h 13 min |
| Dried fish | 33 min | 2 h 47 min |
| Raw eggs, whole cakes, fruit and pumpkin pie, pizza, cookies, animal gruel | 1 h | 5 h |
| Dried meat | 1 h 23 min | 6 h 57 min |
| Dried vegetables | 1 h 23 min | 6 h 57 min |
| Smoked meat and fish fillets | 1 h 40 min | 8 h 20 min |
| Milk | 2 h | 10 h |
| Bread, crackers, energy, berry and honey bars, butter, jelly, animal feed, fertility serums | 3 h | 15 h |

### Other items (3x longer)
| Item | Vanilla | With this mod |
|------|---------|---------------|
| Ice (melting) | 45 min | 2 h 15 min |
| Fishing bait and poisoned bait | 40 min | 2 h |
| Volatile substance (turning inert) | 10 min | 30 min |

Advanced leather curing and coconut ripening (young to mid to mature) are left at the game's speed, so you don't wait longer for them.

### Dropped items (stay on the ground longer)
How long an item lying on the ground lasts before it despawns. This is separate from spoiling.

| Items | Vanilla | With this mod |
|-------|---------|---------------|
| Temperature delivery objects | 1 s | 1 min |
| Delivery objects, mission crystals | 10 s | 1 min |
| Illumination sniper rounds | 1 min | 3 min |
| Spears, knives and arrows | 2 min | 6 min |
| Wolf pack carcasses | 3 min | 9 min |
| Kiwifruit sorbet | 3 min | 17 min |
| Most items (resources, tools, building pieces), ice, advanced leather, volatile substance | 5 min | 15 min |
| Food | 5 min | 25 min |
| Animal carcasses, benches, lights and other deployables; fishing bait | 10 min | 30 min |
| Coconuts | 10 min | 50 min |
| Felled tree trunks | 10 min | 30 min |
| Workshop items | 20 min | 1 h |
| Mission items | 30 min | 1 h 30 min |
| Caltrops, speeder kit | 1 h | 3 h |

Items that never despawn in the base game (saddle carts, landing pads and similar) still never despawn.

## Compatibility

- **Not compatible with No Food Spoilage.** Both change spoiling on the same items (No Food Spoilage turns it off), and merged together you get a mix of the two.
- **Hardcore Rebalance Pack (either version) and Performance Optimizer:** the spoil times work with them. All three also set how long dropped items stay on the ground, and for that the mod merged last wins.
- Works with every other mod, and pairs well with Creature Drop Enhancer and Fish Farming Boost.

## Technical Details

- Sets `SpoilTime` (time before an item rots or converts to its spoiled item) in `D_Decayable`: x5 on 15 food rows, x3 on ice, bait and volatile substance.
- Sets `DecayTime` (how long a dropped item lasts in the world) on 32 rows: the same values as v1.2.1, minus the `Decay_NoDecay` row.
- 32 rows in total. `SpoiledItem` is not changed, so food still turns into spoiled meat or plants when it does rot.

## Installation

1. Download the `.EXMODZ` file
2. Place in your Mod Manager's mod folder
3. Enable in JimK72's Mod Manager
4. Launch Icarus

## Changelog

### v1.3 (2026-12-20)
- **Food now really lasts 5x longer.** Earlier versions only changed how long dropped items stay on the ground (`DecayTime`), not how long food takes to rot (`SpoilTime`), so food spoiled at the normal rate. Raw meat now lasts 50 min instead of 10, cooked meat 2 h 13 min instead of 27 min.
- Ice, fishing bait and volatile substance now last 3x longer too. Times in the tables are the real ones, checked against the game data.
- Fixed: saddle carts, landing pads and other items that never despawn in the base game vanished after about 28 hours.
- The tables now show the real times. The 1-second and delivery items were listed as 3 s and 30 s but have been 60 s since v1.1; that is unchanged.

### v1.2.1 (2026-11-08)
- New icon and banner, drawn from the mod's live data. No gameplay change.

### v1.2
- Added Decay_NoDecay entry (DecayTime: 99999)
- Total decay entries: 33

### v1.1
- Added Decay_Arrow, Decay_Delivery_Object, Decay_Quick rows (32 total)

### v1.0
- Initial release, 29 decay timers extended
---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
