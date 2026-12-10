<div align="center">

# ModularAfflictionAdjuster

[![Version](https://img.shields.io/badge/v2.1.0-Version-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=github&logoColor=white)]()
[![Author](https://img.shields.io/badge/AgentKush-Author-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=steam&logoColor=white)]()
[![Type](https://img.shields.io/badge/EXMOD-Type-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=databricks&logoColor=white)]()
[![Compatibility](https://img.shields.io/badge/All%20DLCs-Compatibility-0d1117?style=for-the-badge&labelColor=1a1e2e&logo=opensourceinitiative&logoColor=white)]()

Comprehensive affliction adjustment - reduces stat penalties by ~50%, extends escalation times by ~50%, and reduces damage over time by ~50%. Covers 127 player affliction states. Biome atmospheres (Cold Atmosphere, Very Cold Atmosphere and other biome world traits) are not included.

Requires **[JimK72's Icarus Mod Manager](https://github.com/Jimk72/Icarus_Software)**

</div>

---

## Overview

A comprehensive rebalancing of negative status effects that reduces survival penalties without eliminating challenge. Stat debuffs are reduced by approximately 50%, escalation timers extended, and damage-over-time effects halved.

## Features

### Modification Categories

| Category | Effects Adjusted |
|----------|------------------|
| Diseases | Pneumonia, Dysentery, Food Poisoning, Infections |
| Wounds | Wounds, Deep Wounds, Bleeding, Fractures, Sprains |
| Temperature | Hypothermia, Hyperthermia, Frostbite |
| Poisons | Venom, Toxins, Ape Gas, Neurotoxin, Acid, Corrosive, Molotov fire |
| Environmental | Cave Sickness, Storm and Weather Exposure (chill/heat, water, oxygen, food, spoil, clog and sprint effects halved), Radiation Poisoning |
| Exotic | Exotic Flu, Exotic debuffs |

### Adjustment Values

| Modifier Type | Reduction |
|---------------|-----------|
| Stat Penalties | ~50% |
| Escalation Time | +50% extension |
| Damage Over Time | ~50% |
| Movement Penalties | ~50% |

## Technical Specifications

| Metric | Value |
|--------|-------|
| Total Modifications | 127 |
| Affliction States | 127 |

### Files Modified
- `Modifiers-D_ModifierStates.json` (127 entries)

## Installation

1. Download the `.EXMODZ` file from this repository
2. Open JimK72's Icarus Mod Manager
3. Import the mod file
4. Enable and launch Icarus

## Gameplay Notes

- Maintains survival challenge while reducing frustration
- More time to find cures before afflictions escalate
- Pairs effectively with Modular Buff Enhancer for balanced gameplay
- Recommended for solo players or difficult mission attempts

## Compatibility

| Mod | Status |
|-----|--------|
| Modular Buff Enhancer | ✅ Recommended pairing |
| All AgentKush mods | ✅ Compatible |
| Other D_ModifierStates mods | ⚠️ May conflict |

## Version History

| Version | Changes |
|---------|---------|
| 2.1.0 | Weather exposure now halves the chill/heat, water, oxygen, food, spoil and clog effects instead of removing them; removed a sprint penalty the game does not have from 6 weather rows; weather sprint penalties are half the game value instead of a flat -10; wound health regen (-80/-95 to -40/-48) and Komodo Bite, Gas Flyer and Lava Slug penalties are true halves; Lava Dysentery and Radiation damage keep the game difficulty scaling; 17 more afflictions halved (no-escalation wounds, escalated frostbite, radiation poisoning 1-3, swamp parasites, hammerhead and ape gas poisons, landshark bacteria, clicker neurotoxin, ice mammoth trap, acid, corrosive and molotov damage, exotic reaction). 127 entries. |
| 2.0.1 | New icon and banner, drawn from the mod's live data. No gameplay change. |
| 2.0 | Comprehensive overhaul with 110 affliction modifications |
| 1.0 | Initial release |
---

<div align="center">

**Made by AgentKush** · [All Mods](https://github.com/AgentKush/Icarus-mods) · [Report a Bug](https://github.com/AgentKush/Icarus-mods/issues) · [Mod Manager](https://github.com/Jimk72/Icarus_Software)

*All mods are free. If you enjoy them, leave a star on the repo!*

</div>
