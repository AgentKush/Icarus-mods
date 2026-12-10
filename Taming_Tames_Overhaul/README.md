<div align="center">

# Taming & Tames Overhaul

[![Version](https://img.shields.io/badge/v1.2-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/EXMOD-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=databricks&logoColor=white)]()
[![Compatibility](https://img.shields.io/badge/All%20DLCs-Compatibility-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=opensourceinitiative&logoColor=white)]()

Tame faster, breed faster, and grow your animals quicker — across all 35 tameable creatures. No combat-stat changes, so it stays compatible with difficulty mods.

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

---

## Features

- **3x faster taming** — `TameDurationInSeconds` cut to a third on every tameable creature (Moa / Buffalo / Horse 15 min -> 5 min, wolves 10 min -> ~3 min, Mammoth / Raptor 30 min -> 10 min).
- **2x faster breeding** — `GestationPeriodSeconds` halved.
- **Double juvenile chance** — `PercentChanceToSpawnJuvenile` doubled (capped at 100%).
- **Easier to keep happy** — the food (`DesiredNutritionPercentage`) needed during taming is halved.
- **Faster mounts** — `Husbandry_MountSpeed` talent boosted to 20% (from 5%), and `Husbandry_RidingEfficiency` doubled so riding costs less O2/food/water.
- **Faster tame growth** — the Well-Fed (Guided Growth) feeding XP (`Tame_Fed`) tripled, so juveniles mature sooner.

## Why no HP / damage buffs?

Tamed combat stats come from the Guided Growth talent and per-creature base stats — buffing those would collide with **Creature Difficulty Scaling** and **Hardcore Rebalance Pack**. This mod sticks to the taming / breeding loop so it layers cleanly with the rest of the collection.

## Using it with War Beasts

War Beasts also changes the `Husbandry_MountSpeed` (Like the wind) talent: this mod sets it to +20%, War Beasts sets +10% (game: +5%). Only one value can apply: whichever mod the Mod Manager merges last wins that one talent. To get the +20%, have this mod merge after War Beasts. Everything else in the two mods works together.

## Files Modified

- `AI-D_Tames` (35 entries)
- `Experience-D_ExperienceEvents` (1 entry — `Tame_Fed`)
- `Talents-D_Talents` (2 entries — `Husbandry_MountSpeed`, `Husbandry_RidingEfficiency`)

## Version History

- **v1.2** - Added the 6 missing tames (Bear Cub, Bunny, Fox, Lizard, Tortoise, Kiwi), so all 35 tameable creatures are covered. Filled rules that 16 older rows had missed: Blueback, Blueback (Lava) and Wooly Zebra now get the doubled juvenile chance (33% -> 66%); Blueback, Blueback (Lava), both Raptors, Chew and Piglet now get the halved taming food (50% -> 25%); Piglet, Blueback (Lava) and the pets now get the halved gestation (1500 s -> 750 s; no effect on animals that do not breed). Added a note on the Husbandry_MountSpeed overlap with War Beasts.
- **v1.1.1** - New icon and banner, drawn from the mod's live data. No gameplay change.
- **v1.1** - Added faster mounts (Husbandry_MountSpeed 5%->20%) and cheaper riding (Husbandry_RidingEfficiency doubled).
- **v1.0** - Initial release. 3x taming, 2x breeding, double juvenile chance, half taming food, 3x tame-growth XP.

---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
