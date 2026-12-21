# Xius Debug

> Unified Lua error, secret-value, and combat-taint capture with a clean viewer.

## Overview

**Xius Debug** catches Lua errors, secret-value failures, and blocked/tainted actions without the noisy Blizzard popup. It tags the source addon, keeps stack traces and locals readable, and opens a dark-mode viewer that fits the rest of the Xius suite.

Settings live inside **Xius Core**. Open the viewer with `/xbug`, or settings with `/xbug config`.

## Features

- **Unified capture** — Lua errors, secret-value errors, blocked/forbidden actions, stack overflows, and warnings
- **Popup suppression & flood control** — Hides the red Blizzard popup, deduplicates repeats (`×N`), throttles bursts, and stores recent errors
- **Clear classification** — Color-coded entry types with source-addon badges (Xius modules highlighted separately)
- **Dark-mode viewer** — Movable, resizable, Esc-closable window with All Bugs / Current Session tabs, stack traces, locals toggle, mute, filters, and one-click Copy
- **Smart chat alerts** — Throttled clickable chat link to jump to new errors; optional alert sound and out-of-combat auto-open
- **Error handler** — Keeps the global Lua error handler in place while Xius Debug captures errors
- **Optional minimap icon** — Left-click toggles the viewer; right-click opens settings
- **Xius Core integration** — Settings panel registered in the shared `/xius` workspace

## Slash Commands

Primary command: `/xbug` (aliases: `/xdebug`, `/xiusdebug`)

| Command | Action |
| :--- | :--- |
| `/xbug` | Toggle the error viewer |
| `/xbug config` | Open Debug settings in Xius Core |
| `/xbug wipe` | Clear stored errors |
| `/xbug help` | Show command help |

## Dependencies

Requires **[Xius Core](https://github.com/XiusTV/XiusCore)** (`/xius`).

## Compatibility

Built for **WoW Forever**.

## More from Xius

- **[Xius Core](https://www.curseforge.com/wow/addons/xius-core):** Central configuration hub and QoL suite.
- **[Xius Tooltip](https://www.curseforge.com/wow/addons/xius-tooltip):** Classic unit and item tooltips with Gear Rating, class borders, and docked bars.
- **[Xius Threat Meter](https://www.curseforge.com/wow/addons/xius-threat-meter):** Lightweight aggro tracking.
- **[Xius XP & Rep Tracker](https://www.curseforge.com/wow/addons/xius-xp-and-reputation-tracker):** Session progress monitoring.
- **[Xius Marks Bar](https://www.curseforge.com/wow/addons/xius-marks-bar):** Compact raid marking.
- **[Xius Max Graphics](https://www.curseforge.com/wow/addons/xius-max-graphics):** Engine optimization tool.
- **[Xius Kill Streak](https://www.curseforge.com/wow/addons/xius-kill-streak):** Combat performance announcements.
- **[Xius It's Dead](https://www.curseforge.com/wow/addons/xius-its-dead):** DoT lethality and TTK tracker.
- **[Xius Gear Set](https://www.curseforge.com/wow/addons/xius-gear-set):** Quick equipment set manager.
- **[Xius Spell Upgrade](https://www.curseforge.com/wow/addons/xius-spell-upgrade):** Action bar spell rank upgrade alerts.

## Author

**Xius** ([Twitch](https://www.twitch.tv/xiustv) | [GitHub](https://github.com/XiusTV))
