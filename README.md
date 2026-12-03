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

## 🧩 More From Xius

- **[Xius Core](https://www.curseforge.com/wow/addons/xius-core)** — Central dark-mode settings hub, Quality of Life automation, Flight Map upgrade, and Account Gold tracker
- **[Xius Debug](https://www.curseforge.com/wow/addons/xius-debug)** (`/xbug`) — Unified Lua error and taint capture viewer
- **[Xius Gear Set](https://www.curseforge.com/wow/addons/xius-gear-set)** (`/xgear`) — Equipment manager, slot flyouts, gear automation, and trinket queue
- **[Xius Instances](https://www.curseforge.com/wow/addons/xius-instances)** (`/xinst`) — Interactive dungeon maps, boss pins, loot viewer, and recommended routes
- **[Xius It's Dead](https://www.curseforge.com/wow/addons/xius-its-dead)** (`/xdead`) — DoT kill prediction overlays on unit frames and nameplates
- **[Xius Kill Streak](https://www.curseforge.com/wow/addons/xius-kill-streak)** (`/xkill`) — Ten-tier escalating PvE/PvP kill streak announcer
- **[Xius Layer Swap](https://www.curseforge.com/wow/addons/xius-layer-swap)** (`/xlayer`) — Open-world layer detection, swap requests, and automated hosting
- **[Xius Marks Bar](https://www.curseforge.com/wow/addons/xius-marks-bar)** (`/xmark`) — Compact raid marking bar, radial mark wheels, and pull timers
- **[Xius Max Graphics](https://www.curseforge.com/wow/addons/xius-max-graphics)** (`/xgfx`) — Tiered graphics presets, color tints, and gathering/quest sparkles
- **[Xius Spell Upgrade](https://www.curseforge.com/wow/addons/xius-spell-upgrade)** (`/xspell`) — Action-bar spell upgrade scanner and one-click upgrade workspace
- **[Xius Threat Meter](https://www.curseforge.com/wow/addons/xius-threat-meter)** (`/xthreat`) — Real-time group threat meter and out-of-combat Ability Threat Estimator
- **[Xius XP/Rep Tracker](https://www.curseforge.com/wow/addons/xius-xp-and-reputation-tracker)** (`/xxp`) — Movable XP, reputation, battleground record, and session telemetry HUD card

---

## Author & Links

- **Author:** Xius
- **GitHub:** [github.com/XiusTV](https://github.com/XiusTV)
- **Twitch:** [twitch.tv/xiustv](https://www.twitch.tv/xiustv)

*Built with AI-assisted development workflows.*
