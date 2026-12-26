[← Back to README](../README.md) · [Getting Started](getting-started.md) · [Wallboard Pro](wallboard.md) · [Media Remote](media-remote.md) · [IBM TSO](tso-reference.md) · [Debugging Tools](debugging-tools.md) · **Hotkeys & Safety**

# Hotkeys, Themes & Safety

## Global Navigation & Pages

| Key | Action |
|-----|--------|
| **:** | Open **IBM TSO Command Line** (inline autocomplete + live suggestions) |
| **m** or **F9** | Activate / leave persistent top menu (`←`/`→`, `↓`/`Enter`, `ESC`) |
| **i** or **F3** | Switch between **Console** and **IBM 3270 Inspector** |
| **y** | Open / toggle **SysMon** (System Health & Control) |
| **w** | Open / toggle **Wallboard Pro** |
| **n** or **Shift+T** | Open / toggle **To-Do Lists** |
| **Shift+L** | Lock / unlock local **Read-Only mode** (prompts for PIN if set) |
| **Tab / Shift+Tab** | Move between panels |
| **↑ / ↓ / PgUp / PgDn** | Scroll lists, forms, and details |
| **Space** | Toggle entity (on/off, start/pause timer, play/pause media, run scene/script) |
| **+ / -** | Quick-adjust brightness, temperature, volume, cover, fan, or number |
| **Enter** | Open CRT Touch control popup / edit field / jump to Inspector |
| **Mouse / Touch** | Click top menu, `[UPD]` badge, dropdowns, panels, Wallboard tiles, footer bar, and TSO suggestions; scroll wheel navigates lists |

---

## Global Tools & Shortcuts

| Key | Action |
|-----|--------|
| **Shift+R** | **XREF Entity Reference Finder** for the selected entity |
| **Shift+U** | **Watchman Dead-References Audit** (missing/broken references) |
| **Shift+D** | **Snapshot Diff & Live Noise Monitor** |
| **Shift+C** | **Calendar & HA Persistent Notifications** |
| **o** | **Live WebSocket Event Monitor** |
| **g** | **Jinja2 Template Tester** (`/api/template`) |
| **Shift+E** | **HA Error Log** (`/api/error_log`) |
| **Shift+A** | **Recently Triggered Automations** (`last_triggered`) |
| **f** | Toggle favorite (`*`) |
| **Shift+W** | Add / remove from live **Watch Bar** (max 4 entities) |
| **x** | Export entity JSON, history CSV, logs, XREF, Audit, or Diff to `~/ha_exports/` |
| **p** | Switch, create, or delete HA connection profiles |
| **u** | Open Connection & Profile setup |
| **l** | Open full live log viewer |
| **r** or **F5** | Refresh states, areas, and history from HA |
| **t** | Edit header bar title |
| **h** or **?** | Open in-app Help & hotkey reference |
| **q** or **F10** | Quit Retro-UI |

---

## Page-Specific Hotkeys

### Console
| Key | Action |
|-----|--------|
| **d** or **F2** | Toggle Favorites view |
| **F1** | Cycle view mode (*Domain / Favorites / Search*) |
| **s** / **c** | Search entities (`state:heat`, `=on`, `!=off`) / clear search |

### IBM 3270 Inspector (`i` / `F3`)
| Key | Action |
|-----|--------|
| **F2** or **/** | Focus live search (`FIND ==>`, supports `state:heat`, `=on`, `!=off`) |
| **Shift+S** | Open **State Filter & Search Mode** (`ALL` / `STATE` / `STATE=`) |
| **b** / **Shift+B** | Toggle mark (`✓`) / Open **Batch Actions** for marked entities |
| **F4** | Filter by HA domain |
| **j** or **F7** | Cycle bottom panel: **Table → Raw JSON → History/Chart** |
| **v** | Show history and cycle range (`6h` / `24h` / `72h`) |
| **k** or **F6** | Call any HA service with JSON payload |
| **e** or **F8** | Debug REST state override |
| **c** | Clear search, search mode, and domain filter |

### Wallboard Pro (`w`)
| Key / Input | Action |
|-------------|--------|
| **Left-click / Enter** | Run tile's configured action (default: **CRT Touch Control Popup**) |
| **Right-click** or **e** | Edit selected tile (mode, sub-entities & styles, target action, hotkey, status bg, thresholds, swap) |
| **Space** | Quick-toggle tile (or target entity / macro / toggle all) |
| **Shift+K** | Toggle **Kiosk Fullscreen Mode** (`K` or `ESC` exits) |
| **[** / **]** or click tab | Switch between saved Wallboards |
| **b** | Manage Wallboards (grid up to `8x6`, click mode, status bg & fade, duplicate, rename, delete) |
| **1–9, 0, a/c/d/...** | Trigger tile's unique Wallboard hotkey (32 conflict-free keys) |
| **Arrows / Scroll** | Navigate tiles (`+`/`-` quick-adjusts selected tile) |

### To-Do Lists (`n` / `Shift+T`)
| Key | Action |
|-----|--------|
| **Tab / ← / →** | Switch between To-Do lists and items |
| **Space / Enter** | Check off / reopen selected item |
| **a** / **e** / **d** | Add item (opt. due date) / Edit item / Delete item |
| **x** / **v** | Clear completed items / Show or hide completed items |

*(See [Media Remote](media-remote.md#3-keyboard--mouse-controls-labeled-on-every-button) for all remote popup keys.)*

---

## Local Read-Only Mode, Caps Lock Warning & Themes

- **Local Read-Only Mode (`Shift+L` or `:readonly on|off`):** Blocks all write calls locally inside Retro-UI without changing anything in Home Assistant. Supports an optional **salted SHA-256 PIN** (`Setup → Set Read-Only PIN`), *Always start in Read-Only* (`--readonly`), and *Auto-lock* after inactivity (`5` / `15` / `30` min).
- **Live `[CAPS LOCK]` Indicator:** Detects hardware Caps Lock state in real time on macOS and Windows and displays a `[CAPS LOCK]` warning badge in the header (and Wallboard Kiosk bar) so uppercase shortcuts like `Shift+E` (Error Log) don't surprise you when aiming for lowercase `e` (Edit).
- **12 Retro Themes with Live Preview (`Theme` menu or `:theme <name>`):** *DOS Blue/White*, *Dark Blue/White*, *Neon Green/Black*, *IBM 3270 Green*, *IBM 3270 ISPF*, *Black/Amber*, *Commodore 64*, *Borland Slate*, *VT220 Paper (Light)*, *Solarized Retro*, and more.
