# Home Assistant Retro TUI (80s DOS & IBM 3270)

A single-file, retro-inspired terminal interface (TUI) for **Home Assistant** combining classic 80s DOS and IBM 3270 / ISPF mainframe aesthetics — built for both fast everyday control and deep Home Assistant debugging.

> **100% Bilingual Support — English (default) & Norwegian (Norsk):** Choose your language on first startup, switch live anytime in **Setup → Language**, launch with `--lang en|no`, or type `:lang en` / `:lang no` in the TSO command bar.

---

## Highlights

### 5 Mainframe-Style Views (with Persistent Top Menu & Hotkey Bar)
- **Console**: 4-column layout (*Areas → Domains → Entities → Details*) with an optional live activity log.
- **IBM 3270 Inspector (`F3` / `i`)**: Live search across all entities, ISPF control form (toggles, text inputs, selectors, sliders), REST debug state & attribute override, service calls, **Raw JSON**, and **History sparklines & bar charts** (`6h` / `24h` / `72h`).
- **SysMon (`y`)**: System health dashboard showing unavailable/unknown entities, battery levels with retro progress bars, active alerts, ASCII domain statistics, and HA system actions (*check_config*, *reload*, *restart*).
- **Wallboard Pro (`w`)**: Multiple named Wallboards with customizable grids up to **36–48 tiles** (`2x1` up to `6x6` + custom `Cols×Rows` up to `8x6`), **Kiosk fullscreen mode (`Shift+K`)**, **tile swapping**, **board duplication**, **32 conflict-free unique hotkeys**, **independent per-tile target actions** on any tile type (e.g. display a power sensor while Space/hotkey/click toggles or opens the control popup for a separate switch), **Multi-entity tiles** (up to 12 sub-entities — even the same entity repeated with different styles — each with its own style: *Status Banner*, *Big ASCII digits & A–Z words*, *Full-width 24h Chart*, *Mini Sparkline*, *Progress bar*, *Status badge*, or *Compact*, plus optional hide-label, divider lines, quick `←/→` style cycling, and live tile height indicator), and **Status-tinted backgrounds** (with **4-step dimmer brightness gradient**, **automatic RGB bulb color tinting**, **upper load / normal-band numeric thresholds & text/state rules with wildcards & fallback** on both tiles and sub-entities, and adjustable fade opacity `25%–75%` / left bar / solid fill), saved in `~/.ha_dos_wallboards.json`.
- **CRT Touch / Light-Pen Control Popup & Full Mouse/Touch UI**: Click/tap any Wallboard tile (or press `Enter` on Wallboard/Console) to open a domain-tailored retro button control panel (lights w/ brightness/Kelvin/RGB, locks, covers, climate HVAC/temp, live countdown timers w/ quick presets & duration input, media players, scenes w/ fade, scripts, automations w/ traces, inputs, vacuums). Includes full mouse/touch support across all pages, popups, scroll wheel, right-click tile editing, and a clickable footer hotkey bar.
- **To-Do (`n` / `Shift+T`)**: View and manage Home Assistant `todo.*` lists (check off items, add with optional due date, edit, delete, and clear completed items).

### Live Timers, Timestamps & "Now Playing" Media
- **Countdown timers (`timer.*`)**: Tick down live every 250 ms locally from `finishes_at` (no extra API calls) across Console, Inspector, Wallboard (big 7-segment ASCII digits + progress bar), Watch bar, and TSO — with full controls (*Start*, *Pause*, *Cancel*, *Finish*, *Start with duration*).
- **Timestamp sensors (`device_class: timestamp`)**: Display live relative time (e.g. `in 14m 20s` / `5m ago` or `om 14m 20s` / `for 5m siden`).
- **Media players (`media_player.*`)**: Show what is playing on Apple TV, Sonos, Spotify, etc. (*series/season/episode*, *artist – title*, *app/source*, *album*), **live playback progress bar** (`MM:SS / MM:SS`), plus *Previous/Next track* and *Mute* controls.

### Smart State Search, XREF & Power Debugging (Faster Than / Unavailable in Web UI)
- **Smart State Search (`Shift+S`) & Multi-Select Batch Control (`b` / `Shift+B`)**: Filter entities directly by state (`state:heat`, `=on`, `!=off`, `light =on`), mark multiple hits (`b`), and run batch actions (`Shift+B` — turn all on/off, toggle, custom service, or add to Watch bar).
- **XREF Entity Reference Finder (`Shift+R` / `:refs <entity_id>`)**: Read-only cross-reference scanner finding exact occurrences of any `entity_id` across Lovelace dashboards, automations (*trigger/condition/action*), scripts, scenes, groups, HA `search/related`, Retro-UI config, and an optional local/mounted `/config` YAML folder.
- **Watchman Dead-References Audit (`Shift+U` / `:audit`)**: Scans all dashboards, automations, scripts, scenes, groups, Retro-UI, and optional YAML files to list every referenced `entity_id` that is **MISSING** or **UNAVAILABLE/UNKNOWN**.
- **Snapshot Diff & Live Noise Monitor (`Shift+D` / `:diff` / `:activity`)**: Capture a live baseline snapshot (`t`), trigger something in your home, and see the exact state & attribute diff — plus a real-time **Noise / Activity Meter** showing `state_changed` events per minute to catch chatty sensors.
- **Automation Trace Viewer (`:traces` / Inspector / `Shift+A` → `v`)**: Inspect recent automation runs (`trace/list` + `trace/get`) with trigger, execution result, duration in ms, and step-by-step trace paths (highlighting failed conditions in red).
- **Entity Registry Audit (`:registry`)**: Browse `disabled`, `hidden`, `no-area`, and `orphaned` entities from HA's Entity Registry, and enable/disable or assign Areas right from the terminal.
- **Calendar & Persistent Notifications (`Shift+C` / `:cal`)**: View upcoming 7-day / 30-day events across all `calendar.*` entities alongside HA persistent notifications (with `d` to dismiss).
- **TSO Macros & Aliases (`:macro` / `~/.ha_dos_macros.json`)**: Save multi-step TSO command sequences (e.g. `:macro add movie dim light.living 15%; off light.kitchen`), run them directly as `:movie`, or pin them to Wallboard Macro tiles.

### IBM TSO Command Line, Debug Tools & Safety
- **IBM TSO Command Processor (`:`)**: Full keyboard control over Home Assistant with **smart domain-aware `set`** (`set timer.x on 10m`, `set media_player.tv pause`, `set light.living on 50% 2700k`, `set climate.bath 22.5`, etc.), raw debug state override (`set debug` / `rawset`), strict domain shortcuts (`timer`, `media`, `lock`, `unlock`, `scene`, `activate`, `run`, `trigger`, `press`, `dim`, `temp`, `vol`, `pos`), full UI & debug commands (`todo`, `wall`, `kiosk`, `ctrl`, `history`, `fav`, `unfav`, `check`, `update`, `readonly`/`ro`, `go`, `find`, `state`, `refs`, `audit`, `diff`, `activity`, `traces`, `registry`, `macro`, `cal`, `alerts`, `call`, `watch`, `theme`, `profile`, `page`, `lang`, `tmpl`, `reload`, `export`), **dynamic entity-aware autocomplete on arguments 1, 2 & 3** (live `source_list`, `hvac_modes`, `preset_modes`, `options`, timer presets), **inline ghost-text** (`Enter` / `→` / `Tab`), custom macros (`:<name>`), and command history.
- **Local Read-Only Mode with Optional PIN (`Shift+L`)**: Blocks all write calls locally inside `Retro-UI-py` without modifying Home Assistant. Supports salted SHA-256 PIN lock, *Always start in Read-Only* (`--readonly`), and *Auto-lock* after inactivity.
- **Built-in HA Debug Tools**:
  - **Live WebSocket Event Monitor (`o`)** (`ALL (*)`, `state_changed`, `call_service`, `automation_triggered`, `zha_event`, etc.) with pause and JSON viewer
  - **Jinja2 Template Tester (`g`)** against `/api/template` with presets and history
  - **HA Error Log Viewer (`Shift+E`)** (`/api/error_log`) with severity filter and search
  - **Automation Timeline (`Shift+A`)** sorted by `last_triggered`
- **Built-in GitHub Update Checker (`Help → Check for Updates` / `:update`)**: Non-blocking background check on startup (cached every 6h, toggleable in **Setup** or `--no-update-check`) showing a clickable `[UPD vX.Y.Z]` header badge and one-time startup status notification, with full Release Notes viewer, 1-click browser open, **direct OS/architecture-matched macOS `.pkg` / Windows `.exe` installer download to `~/Downloads/`**, and *Ignore version* support.
- **Quick Controls, Themes & Customization**:
  - **12 retro themes with live preview** (*DOS Blue/White*, *Dark Blue/White*, *Neon Green/Black*, *IBM 3270 Green*, *IBM 3270 ISPF*, *Black/Amber*, *Commodore 64*, *Borland Slate*, *VT220 Paper*, *Solarized Retro*, etc.)
  - Direct **`+` / `-`** quick-adjust for brightness, temperature, volume, cover, fan, and numbers
  - **Watch Bar (`Shift+W`)** monitoring up to 4 entities live with change flash and optional beep
  - **Multiple HA Profiles (`p`)**, **Export (`x`)** to `~/ha_exports/`, full mouse & touchscreen support (clicks, right-click, scroll wheel, clickable footer), live-preview View sub-menus, customizable borders/headers/footers, and optional retro BIOS boot sequence

---

## Installation

### Option 1: Standalone Installers & Binaries *(Recommended – No Python Required)*

Download the latest release directly from [**GitHub Releases**](https://github.com/shoslemo/HomeAssistant/releases/latest) — everything is bundled into a single standalone executable or installer (no Python, `venv`, or `pip` needed):

| Platform | Installer | Standalone / Portable |
|----------|-----------|-----------------------|
| **Windows (x64)** | `HA-Retro-TUI-vX.Y.Z-Windows-Setup.exe` *(Start Menu + optional PATH)* | `ha-retro-tui-vX.Y.Z-windows-x64.exe` |
| **macOS (Apple Silicon M1–M4)** | `HA-Retro-TUI-vX.Y.Z-macOS-arm64.pkg` *(installs `ha-retro-tui` + Applications launcher)* | `ha-retro-tui-vX.Y.Z-macos-arm64.tar.gz` |
| **macOS (Intel)** | `HA-Retro-TUI-vX.Y.Z-macOS-x64.pkg` | `ha-retro-tui-vX.Y.Z-macos-x64.tar.gz` |
| **Linux (x64)** | — | `ha-retro-tui-vX.Y.Z-linux-x64.tar.gz` |

> **First-Run Security Note (Unsigned Open-Source Builds):**
> - **Windows SmartScreen:** Click **More info → Run anyway** on first launch.
> - **macOS Gatekeeper:** Right-click the `.pkg` → **Open** (or for the portable binary, run `xattr -d com.apple.quarantine ./ha-retro-tui`).

---

### Option 2: Run from Source (Python 3.9+)

#### macOS & Linux

```bash
git clone https://github.com/shoslemo/HomeAssistant.git ha-tui
cd ha-tui
python3 -m venv .venv
source .venv/bin/activate
pip install requests websocket-client
.venv/bin/python Retro-UI-py
```

*(On Ubuntu/Debian, install `python3-venv` and `python3-pip` via `sudo apt install python3 python3-pip python3-venv` if needed.)*

#### Windows (PowerShell)

```powershell
git clone https://github.com/shoslemo/HomeAssistant.git ha-tui
cd ha-tui
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install requests websocket-client windows-curses
.venv\Scripts\python.exe Retro-UI-py
```

*(If PowerShell blocks script activation, run `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser` first.)*

---

## First-Time Setup

### 1. Create a Long-Lived Access Token in Home Assistant
1. Open Home Assistant in your browser.
2. Click your profile picture (bottom-left) → **Security**.
3. Scroll down to **Long-lived access tokens**, create a token, and copy it.

### 2. Guided Startup Wizard
On first launch (no editing of source code required):
1. **Select Language**: Choose **English (Default)** or **Norsk**.
2. **Connection & Profile Setup**: Enter a profile name (e.g. `Home`), your **HA URL** (e.g. `http://192.168.1.10:8123`), your **Token**, and an optional **Read-Only PIN**.
3. Select **[ Test and save connection ]** — the app verifies `/api/` and saves your config automatically.

### Configuration Files
- **`~/.ha_dos_tui.conf`** (`chmod 600`): Stores language, HA URL, token, profiles, theme, view preferences, favorites, Watch list, optional `/config` YAML path for XREF/Watchman, Read-Only settings, and encrypted PIN hash.
- **`~/.ha_dos_wallboards.json`**: Stores custom Wallboards, grid layouts, and tile configurations.
- **`~/.ha_dos_macros.json`**: Stores your custom TSO macros/aliases (`macro add` / `Tools → TSO Macros`).

### Command-Line Flags

```bash
python3 Retro-UI-py --lang en            # Launch in English (default) or Norwegian (--lang no)
python3 Retro-UI-py --setup              # Open connection setup menu on startup
python3 Retro-UI-py --inspector          # Start directly on IBM 3270 Inspector
python3 Retro-UI-py --sysmon             # Start directly on SysMon (System Health)
python3 Retro-UI-py --wallboard          # Start directly on Retro Wallboard
python3 Retro-UI-py --todo               # Start directly on To-Do lists
python3 Retro-UI-py --readonly           # Start in local Read-Only mode
python3 Retro-UI-py --no-update-check    # Disable automatic GitHub update check on startup
python3 Retro-UI-py --profile Cabin      # Start with a specific HA profile
python3 Retro-UI-py --config ./my.conf   # Use a custom config file path
```

---

## User Guide & Hotkeys

### Navigation & Pages

| Key | Action |
|-----|--------|
| **:** | Open **IBM TSO Command Line** (inline autocomplete + live suggestions) |
| **m** or **F9** | Activate / leave persistent top menu (`←`/`→`, `↓`/`Enter`, `ESC`) |
| **i** or **F3** | Switch between **Console** and **IBM 3270 Inspector** |
| **y** | Open / toggle **SysMon** (System Health & Control) |
| **w** | Open / toggle **Wallboard** |
| **n** or **Shift+T** | Open / toggle **To-Do Lists** |
| **Shift+L** | Lock / unlock local **Read-Only mode** (prompts for PIN if set) |
| **Tab / Shift+Tab** | Move between panels |
| **↑ / ↓ / PgUp / PgDn** | Scroll lists, forms, and details |
| **Space** | Toggle entity (on/off, start/pause timer, play/pause media, run scene/script) |
| **+ / -** | Quick-adjust brightness, temperature, volume, cover, fan, or number |
| **Enter** | Open control popup / edit field / jump to Inspector |
| **Mouse** | Click top menu, `[UPD]` badge, dropdowns, panels, Wallboard tiles, footer bar, and TSO suggestions |

### Global Tools & Shortcuts

| Key | Action |
|-----|--------|
| **Shift+R** | Open **XREF Entity Reference Finder** for the selected entity |
| **Shift+U** | Open **Watchman Dead-References Audit** (missing/broken references) |
| **Shift+D** | Open **Snapshot Diff & Live Noise Monitor** |
| **Shift+C** | Open **Calendar & HA Persistent Notifications** |
| **o** | Open **Live WebSocket Event Monitor** |
| **g** | Open **Jinja2 Template Tester** (`/api/template`) |
| **Shift+E** | Open **HA Error Log** (`/api/error_log`) |
| **Shift+A** | Open **Recently Triggered Automations** (`last_triggered`) |
| **f** | Toggle favorite (`*`) |
| **Shift+W** | Add / remove from live **Watch Bar** (max 4 entities) |
| **x** | Export entity (JSON), history (CSV), logs, XREF, Audit, or Diff report to `~/ha_exports/` |
| **p** | Switch, create, or delete HA profiles |
| **u** | Open Connection & Profile setup |
| **l** | Open full live log viewer |
| **r** or **F5** | Refresh states, areas, and history from HA |
| **t** | Edit header bar title |
| **h** or **?** | Open Help & full hotkey reference |
| **q** or **F10** | Save configuration and quit |

### Console-Specific Keys

| Key | Action |
|-----|--------|
| **d** or **F2** | Toggle Favorites view |
| **F1** | Cycle view mode (*Domain / Favorites / Search*) |
| **s** / **c** | Search entities (supports `state:heat`, `=on`, `!=off`) / clear search |

### Inspector-Specific Keys (IBM 3270)

| Key | Action |
|-----|--------|
| **F2** or **/** | Focus live search (`FIND ==>`, supports `state:heat`, `=on`, `!=off`) |
| **Shift+S** | Open **State Filter & Search Mode** (`ALL` / `STATE` / `STATE=` + active states list) |
| **b** / **Shift+B** | Toggle mark (`✓`) on entity / Open **Batch Actions** for all marked entities |
| **F4** | Filter by HA domain (`ALL` or specific domain) |
| **j** or **F7** | Cycle bottom panel: **Table → Raw JSON → History/Chart** |
| **v** | Show history and cycle range (`6h` / `24h` / `72h`) |
| **k** or **F6** | Call any HA service with JSON payload |
| **e** or **F8** | Debug REST state override |
| **c** | Clear search, search mode, and domain filter |

### Wallboard-Specific Keys & Touch/Mouse

| Key / Input | Action |
|-------------|--------|
| **Left-click / Enter** | Open **CRT Touch Control Popup** (or tile's configured action / board default) |
| **Right-click** or **e** | Edit selected tile (mode, sub-entities & styles, independent target press action, unique hotkey, status bg, numeric & text/state thresholds, swap position) |
| **Space** | Quick-toggle selected tile (or run Macro / toggle all controllable in multi tile) |
| **Shift+K** | Toggle **Kiosk Fullscreen Mode** (hides header/menu/footer; `K`, `ESC`, or clicking `[K:Exit Kiosk]` exits) |
| **[** / **]** or click tab | Switch between saved Wallboards |
| **b** | Manage Wallboards (switch, grids up to `6x6` / custom `8x6`, default click mode, status background & fade style/opacity, duplicate, rename, delete) |
| **1–9, 0, a/c/d/...** | Trigger tile's unique Wallboard hotkey (32 conflict-free keys, active only on Wallboard) |
| **Arrow keys / Scroll** | Navigate tiles (`+`/`-` quick-adjusts selected tile) |

### To-Do-Specific Keys (`n` / `Shift+T`)

| Key | Action |
|-----|--------|
| **Tab** / **←** / **→** | Switch between To-Do lists and items |
| **Space** / **Enter** | Check off / reopen selected item |
| **a** | Add new item (with optional due date) |
| **e** | Edit item text and due date |
| **d** | Delete item |
| **x** | Clear all completed items |
| **v** | Show / hide completed items |

### IBM TSO Command Examples (`:`)

```text
go living                 # Live-filters entities (domain optional) – pick with ↓ and Enter
go l.st                   # Domain-prefix shorthand (light.* matching 'st')
find light =on            # Search Inspector with smart state syntax (also state:heat, !=off)
state heat                # Filter Inspector directly by state (with live state autocomplete)
refs sensor.living_lux    # XREF: find all references across dashboards, automations, YAML, etc.
audit                     # Watchman: find all missing/unavailable referenced entity IDs
diff  |  activity         # Snapshot Diff & Live Noise / Activity Monitor
traces automation.evening # View step-by-step Automation Traces
registry                  # Audit disabled, hidden, and no-area Entity Registry entries
cal  |  alerts            # Open upcoming Calendar events & HA Persistent Notifications
macro add movie dim light.living 15%; off light.kitchen  # Create custom macro (run via :movie)
set timer.kitchen on 10m  # Smart set: start timer for 10 min (supports 1h30m, 90s, +5m)
timer kitchen pause       # Strict timer.* shortcut (on/start/pause/cancel/finish/change)
set media_player.tv pause # Smart set: control media player (play/pause/next/vol/source/mute)
media tv source "Apple TV"# Strict media_player.* shortcut (autocompletes live source_list)
set light.living on 50% 2700k # Smart set: combo on + brightness + Kelvin/RGB/color name
set climate.bath 22.5     # Smart set: temperature, hvac_mode, preset <name>, fan <mode>
set input_select.mode Night   # Smart set: autocompletes entity's live options
set debug sensor.x 1234   # Raw REST debug state override (alias: rawset <id> <state>)
lock front_door           # Lock physical lock.* door lock (unlock front_door to unlock)
readonly on  |  ro off    # Enable/disable local Retro-UI Read-Only mode (PIN protected)
todo add shopping Milk    # Add/done/del/clear/list HA To-Do items (bare 'todo' opens page)
wall Energy  |  kiosk     # Switch to named Wallboard / toggle Kiosk fullscreen mode
ctrl light.living         # Open CRT Touch Control Popup directly for any entity
history sensor.power 72   # Open entity directly on Inspector History/Chart tab (6/24/72h)
fav <id>  |  unfav <id>   # Add or remove entity from Favorites
check                     # Run Home Assistant configuration validation (check_config)
update                    # Check GitHub Releases for Retro-UI updates & download installer
dim light.living 50%      # Set brightness (filters lights + suggests % presets)
scene movie 2             # Activate scene (filters scene.*, optional transition sec; alias: activate)
run morning_routine       # Run a script (filters script.*)
trigger evening_lights    # Trigger an automation (filters automation.*)
press restart_router      # Press a button / input_button entity
temp climate.living 22.5  # Set target temperature
vol media_player.tv 35%   # Set volume
on / off / toggle <id>    # Turn on/off or toggle (works on timers, covers, media, lights, etc.)
call light.turn_on {"entity_id":"light.living","brightness":180}
watch sensor.outdoor_temp # Pin entity to live Watch Bar
lang en  |  lang no       # Switch UI language live (English / Norwegian)
theme neon                # Switch theme (e.g. Neon Green/Black, IBM 3270, Commodore 64)
profile Cabin             # Switch active HA profile
page sysmon               # Switch page (console / inspector / sysmon / wallboard / todo)
tmpl {{ now() }}          # Evaluate Jinja2 template against HA
reload automations        # Reload automations / scripts / scenes / templates / core
export light.living       # Export entity as JSON to ~/ha_exports/
```


## Bidra

Har du ideer til nye funksjoner, funnet en feil, eller vil legge til et nytt retro-tema? Pull requests og Issues er hjertelig velkomne!

## Lisens & Ansvarsfraskrivelse

Dette prosjektet er lisensiert under [GNU General Public License v3.0](LICENSE) – du står fritt til å bruke, endre og dele det videre, men alle distribuerte endringer og videreutviklinger må også være åpen kildekode under samme lisens.

Programvaren leveres «som den er» (as is), uten garantier av noe slag. Bruk skjer på eget ansvar. Verktøyet gir tilgang til kraftige funksjoner (som `set debug` / `rawset` REST state override og direkte tjenestekall) – ta gjerne backup av Home Assistant før du eksperimenterer.
---

## Roadmap / Planned Features

### Entity ID Rename & Cross-Reference Refactoring *(Planned)*
Currently, **XREF (`Shift+R`)** and **Watchman (`Shift+U`)** are intentionally **read-only** discovery tools, and automated `entity_id` renaming across all references is not yet implemented.

**Why not yet?** While renaming an entity in Home Assistant's Entity Registry is straightforward via WebSocket, safely rewriting *every* reference without breaking a live smart home has important Home Assistant API limitations:
- Home Assistant's API does not expose write access to manually authored YAML files (`configuration.yaml`, `!include` files, YAML-mode dashboards) or internal helper groups stored in `config_entries`.
- Dynamic Jinja2 templates (e.g., constructing entity IDs with variables) and external integrations (Node-RED, Grafana, voice assistants) cannot be reliably rewritten automatically.

**What's planned:** A future update will add a safe, opt-in **Rename & Refactor** workflow built on top of the existing XREF engine — featuring a **dry-run preview** separating auto-updatable targets (Entity Registry, storage dashboards, UI automations/scripts/scenes, Retro-UI config) from manual checklist items, **automatic JSON backups** before any write, and strict Read-Only protection.

---

## Screenshots

<img width="708" height="560" alt="Skjermbilde 2026-12-25 kl  12 46 39" src="https://github.com/user-attachments/assets/bd3671aa-5fb7-4dc7-b8f7-5c4fe44b54dc" />
<img width="349" height="230" alt="Skjermbilde 2026-12-25 kl  12 46 26" src="https://github.com/user-attachments/assets/ce288a62-2a41-4b98-a9dd-9c0ff7e521df" />
<img width="243" height="292" alt="Skjermbilde 2026-12-25 kl  12 46 08" src="https://github.com/user-attachments/assets/fcec9156-f3f8-44e9-8283-47939eedfd61" />
<img width="507" height="383" alt="Skjermbilde 2026-12-25 kl  12 45 59" src="https://github.com/user-attachments/assets/b9d9a833-b1cf-474f-87df-03cb7ea94522" />
<img width="1692" height="1058" alt="Skjermbilde 2026-12-25 kl  12 45 41" src="https://github.com/user-attachments/assets/d5aff856-0d86-453f-a6dc-5d2e332e8021" />
<img width="1700" height="1055" alt="Skjermbilde 2026-12-25 kl  12 44 04" src="https://github.com/user-attachments/assets/79644a9a-908f-4490-b0e2-c866590f7fb6" />
<img width="1688" height="1048" alt="Skjermbilde 2026-12-25 kl  12 43 36" src="https://github.com/user-attachments/assets/69d7d1c1-c644-4ea3-80eb-612ab2908438" />
<img width="1691" height="1047" alt="Skjermbilde 2026-12-25 kl  12 42 51" src="https://github.com/user-attachments/assets/2cf87ce4-9eee-483e-85f2-21c375f60b3f" />
<img width="1693" height="1052" alt="Skjermbilde 2026-12-25 kl  12 42 31" src="https://github.com/user-attachments/assets/4063fe29-cd62-496f-996a-9ed6d291772c" />
<img width="1701" height="1064" alt="Skjermbilde 2026-12-25 kl  12 42 13" src="https://github.com/user-attachments/assets/45c7527d-eeb1-46ce-93b4-9f5aa574940b" />
