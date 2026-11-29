# Security Policy

## Supported Versions

Only the latest version of each mod is supported. Older versions do not receive security updates.

| Version | Supported |
|---------|-----------|
| Latest release | Yes |
| Previous releases | No |

## Reporting a Vulnerability

If you discover a security issue in any mod file (malicious code, compromised assets, etc.), please report it responsibly:

1. **Do not** open a public issue
2. **Email** finlayhansford66@gmail.com with details of the vulnerability
3. Include which mod and version is affected
4. Describe the potential impact

You should receive a response within 48 hours. Critical issues will be patched and released as quickly as possible.

## Mod Safety

Most mods in this repository are JSON data changes (EXMOD format); some also ship Unreal Engine Blueprint or PAK files that the game loads like its own files. A few mod downloads also include scripts. None of them is needed to play, and none makes network calls:

- **Python build scripts:** `build_mod.py` in Armor Attachment Expansion, More Eye Colours, Night Vision Goggles and Survival Attachments; `turret_los_patcher.py` and `update_exmod_v3.py` in Turret Variants. The author uses them to rebuild those mods' files (`turret_los_patcher.py` also runs Unreal's UnrealPak tool).
- **Agents Individual Item Kits:** Restore_Kit_Research, an optional tool you start yourself (a `.bat` file that runs a PowerShell script). It updates kit research in your local Profile.json and saves a backup copy first.
- **Linked Storage:** LinkedStorageCompanion, an optional UE4SS Lua script. It runs only if you copy it into your UE4SS Mods folder, does nothing on a dedicated server, and changes no files (its messages go to UE4SS.log).

Every mod is open source and can be inspected by extracting the EXMODZ (zip) file. The scripts are plain text; the Item Kits and Linked Storage ones are also in those mods' folders in this repository.

The automated validation workflow checks all submitted mods for structural integrity and correct formatting before they are merged.
