# Xius Debug

**Xius Debug** is a lightweight, unified Lua error, secret-value, and combat-taint capture viewer for **World of Warcraft: Forever** and **Retail**.

Built as a module for **Xius Core**, **Xius Debug** suppresses intrusive Blizzard error popups, tags the exact source addon, preserves full stack traces and local variables safely, and integrates directly into **Xius Core**'s settings workspace.

---

## Requirements

- **[Xius Core](https://www.curseforge.com/wow/addons/xius-core)** *(Required)*

---

## Core Features

- **Unified Error & Taint Capture (`/xbug`):** Captures Lua errors, secret-value errors, blocked or forbidden addon and macro actions, stack overflows, and Lua warnings safely through **Xius Core**'s secret-value service.
- **Automatic Popup Suppression & Flood Protection:** Suppresses Blizzard's red error popup, automatically disables conflicting legacy error addons (`!BugGrabber`, `BugSack`, `!Swatter`, `!ImprovedErrorFrame`), deduplicates repeat errors with an `×N` counter, throttles burst floods, and stores up to 50 errors.
- **Clear Error Classification & Source Badges:** Color-codes every entry by type (**LUA ERROR**, **SECRET VALUE**, **TAINT / BLOCKED**, **STACK OVERFLOW**) and tags the responsible addon—highlighting **Xius** suite modules separately from Blizzard and third-party addons.
- **Dark-Mode Error Viewer:** Movable, resizable, `Esc`-closable viewer featuring **All bugs** and **Current session** tabs, syntax-highlighted stack traces and local variables, a **Locals On/Off** toggle, per-error **Mute** (for the current session), an **All Addons / Xius Only** filter, `Shift`-click jump-to-first/newest navigation, and one-click **Copy**.
- **Smart Notifications & Alerts:** Prints a throttled, clickable `[Xius Debug: N new errors]` chat link that jumps straight to the error, with optional alert sound and out-of-combat auto-open.
- **BugGrabber & BugSack Compatibility:** Provides a drop-in BugGrabber-compatible interface (and `/bugsack` toggle alias) so other addons that expect BugGrabber work seamlessly.
- **Xius Core Integration:** Registers its settings panel directly inside **Xius Core** (`/xius xbug`) with an optional standalone minimap icon.

---

## Slash Commands & Controls

| Action | Command / Input |
| :--- | :--- |
| Toggle Error Viewer | `/xbug` *(or `/bugsack`)* |
| Open Debug Settings | `/xbug config` *(or `/xius xbug`)* |
| Wipe All Stored Errors | `/xbug wipe` |
| Show Command Help | `/xbug help` |
| Toggle Viewer *(if Minimap Icon enabled)* | `Left-Click` Minimap Icon |
| Open Settings *(if Minimap Icon enabled)* | `Right-Click` Minimap Icon |

---

## The Xius AddOn Suite

Install only the modules you want—every addon integrates seamlessly into **Xius Core**:

| AddOn | Command | Description | Links |
| :--- | :--- | :--- | :--- |
| **Xius Core** | `/xius` | Central settings hub, global frame mover, profiles & QoL toolkit | [CurseForge](https://www.curseforge.com/wow/addons/xius-core) \| [GitHub](https://github.com/XiusTV/XiusCore) |
| **Xius Gear Set** | `/xgear` | Equipment sets, slot flyouts, mount/zone/spec auto-swaps & trinket queue | [CurseForge](https://www.curseforge.com/wow/addons/xius-gear-set/) \| [GitHub](https://github.com/XiusTV/XiusGearSet) |
| **Xius Instances** | `/xinst` | Dungeon & raid maps, boss pins, routes, quests & live location tracking | [CurseForge](https://www.curseforge.com/wow/addons/xius-instances/) \| [GitHub](https://github.com/XiusTV/XiusInstances) |
| **Xius It's Dead** | `/xdead` | Active DoT lethal-threshold prediction, bar overlays & portrait kill markers | [CurseForge](https://www.curseforge.com/wow/addons/xius-its-dead/) \| [GitHub](https://github.com/XiusTV/XiusItsDead) |
| **Xius Kill Streak** | `/xkill` | Ten-tier escalating kill streak announcer, banner & audio callouts | [CurseForge](https://www.curseforge.com/wow/addons/xius-kill-streak) \| [GitHub](https://github.com/XiusTV/XiusKillStreak) |
| **Xius Layer Swap** | `/xlayer` | Zone layer detection, layer-hop requests & automated swap hosting | [CurseForge](https://www.curseforge.com/wow/addons/xius-layer-swap/) \| [GitHub](https://github.com/XiusTV/XiusLayerSwap) |
| **Xius Marks Bar** | `/xmark` | Compact raid target marker bar, pull timers, checks & radial wheels | [CurseForge](https://www.curseforge.com/wow/addons/xius-marks-bar) \| [GitHub](https://github.com/XiusTV/XiusMarksBar) |
| **Xius Max Graphics** | `/xgfx` | Granular graphics presets, screen tints & gather/loot sparkles | [CurseForge](https://www.curseforge.com/wow/addons/xius-max-graphics) \| [GitHub](https://github.com/XiusTV/XiusMaxGFX) |
| **Xius Spell Ranks** | `/xspell` | Outdated action-bar spell rank scanner & one-click upgrade review | [CurseForge](https://www.curseforge.com/wow/addons/xius-spell-upgrade) \| [GitHub](https://github.com/XiusTV/XiusSpellUpgrade) |
| **Xius Threat Meter** | `/xthreat` | Live combat threat meter, aggro alerts & out-of-combat ability estimator | [CurseForge](https://www.curseforge.com/wow/addons/xius-threat-meter) \| [GitHub](https://github.com/XiusTV/XiusThreatMeter) |
| **Xius XP/Rep Tracker** | `/xxp` | HUD XP/reputation card, quest-log predictions & session telemetry | [CurseForge](https://www.curseforge.com/wow/addons/xius-xp-and-reputation-tracker) \| [GitHub](https://github.com/XiusTV/XiusXPTracker) |
| **Xius Debug** | `/xbug` | Clean Lua error, secret-value & combat-taint capture viewer | [CurseForge](https://www.curseforge.com/wow/addons/xius-debug) \| [GitHub](https://github.com/XiusTV/XiusDebug) |

---

## Author & Links

- **Author:** Xius
- **GitHub:** [github.com/XiusTV](https://github.com/XiusTV)
- **Twitch:** [twitch.tv/xiustv](https://www.twitch.tv/xiustv)

*Built with AI-assisted development workflows.*
