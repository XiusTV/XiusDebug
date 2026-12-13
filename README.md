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
- **Compatibility shim** — Keeps other addons that expect a global error handler working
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

## Author

**Xius** ([Twitch](https://www.twitch.tv/xiustv) | [GitHub](https://github.com/XiusTV))
