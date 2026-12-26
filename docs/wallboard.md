[← Back to README](../README.md) · [Getting Started](getting-started.md) · **Wallboard Pro** · [Media Remote](media-remote.md) · [IBM TSO](tso-reference.md) · [Debugging Tools](debugging-tools.md) · [Hotkeys & Safety](hotkeys.md)

# Wallboard Pro Guide

Press **`w`** (or launch with `--wallboard`) to open **Wallboard Pro** — a multi-board retro status dashboard and control surface saved in `~/.ha_dos_wallboards.json`.

---

## 1. Boards, Grids & Kiosk Mode

- **Multiple named Wallboards:** Switch with **`[`** / **`]`**, click board tabs in the top bar, or run `:wall <name>` in TSO.
- **Flexible grids:** Presets from `2x1` up to **`6x6` (36 tiles)** plus custom **`Cols×Rows` up to `8x6` (48 tiles)**.
- **Board management (`b`):** Create, rename, duplicate, change grid size, set default click behavior (`Open Control Popup` vs `Direct Toggle`), configure status backgrounds, or delete boards.
- **Kiosk Fullscreen Mode (`Shift+K` or `:kiosk`):** Hides the header, top menu, Watch bar, and footer for dedicated wall/touchscreen displays. Press `K`, `ESC`, or click `[K:Exit Kiosk]` to exit.
- **Swap tiles:** Press **`e`** (or right-click a tile) → **Swap position with another tile...** to reorganize layouts effortlessly.

---

## 2. Tile Types (`e` or Right-Click)

| Mode | Description |
|------|-------------|
| **Single** | Big 7-segment ASCII digits for numeric sensors, live countdown timers with progress bar, live "Now Playing" media cards, or status + metadata |
| **Chart** | Big value + full-width 24-hour history sparkline with Min / Max |
| **Multi-entity** | Up to **12 sub-entities** inside one tile — each with its own display style, label, status background, and thresholds |
| **Aggregate** | Live **SUM**, **AVG**, **MIN**, or **MAX** across multiple numeric entities, showing the top contributor |
| **To-Do list** | Live open items from a `todo.*` entity (click/Enter jumps to that list) |
| **Calendar** | Upcoming 7-day events from a `calendar.*` entity |
| **TSO Macro** | One-click button that runs any saved multi-step `:macro` |

---

## 3. Multi-Entity Tiles (Up to 12 Sub-Entities)

Open **`e` → `Sub-entities ▸`** to configure each sub-entity individually:

- **Repeat the same entity with different styles:** For example, add `sensor.coffee_power` once as **Big ASCII** (huge watt digits) and again below it as **Full Chart** (24h graph) in the same tile — while `tile["entities"]` stays deduplicated for batch actions.
- **Quick style cycling:** Press **`←` / `→`** directly on a sub-entity in the list to cycle styles immediately, or **`Enter`** for full settings.
- **Live height budget:** The editor header shows `Height: 8/10L` calculated from your actual terminal size and grid, so you immediately see how everything fits.

### Sub-Entity Display Styles
| Style | Height | Best For |
|-------|--------|----------|
| **`banner`** *(Status Banner)* | 2L | Prominent `● ON` / `○ OFF` / `● HEATING` block with full status background |
| **`big`** *(Big ASCII)* | 3–4L | Huge 7-segment digits (`1487W`, `230V`) **and** short A–Z/Å/Ø/Æ words (`ON`, `OFF`, `HEAT`, `OK`) |
| **`chart`** *(Full 24h Chart)* | 2–3L | Full-width 24h sparkline with `Min / Max` |
| **`sparkline`** *(Mini Sparkline)* | 1L | Compact single-row value + inline mini graph |
| **`bar`** *(Progress Bar)* | 1L | Dimmer brightness, cover position, fan %, or 0–100 sensor `[████░░] %` |
| **`badge`** *(Status Badge)* | 1L | Inverted retro `[ STATE ]` badge |
| **`compact`** *(Compact)* | 1L | Name + live state/value |

Each sub-entity also supports **Show Label (`Yes`/`No`)** (hide the label to save 1 line on `big`/`banner`/`chart`), **Divider Line (`───`)**, individual **Status Background**, and individual **Thresholds**.

---

## 4. Independent Target Press Actions (Any Tile Type)

Under **`e` → `Press action ▸`**, every tile type lets you decouple what a tile *displays* from what it *controls* — for example, display `sensor.coffee_power` (Watts) while pressing the tile controls `switch.coffee_maker`:

- **Auto:** Follows the board's default `click_mode` (`popup` or `toggle`) on the tile's primary entity.
- **Open Control Popup (`popup`):** Always opens the CRT Touch Control Popup.
- **Direct Toggle (`toggle`):** Toggles the tile's primary entity directly.
- **Open Media Remote Control (`remote`):** Jumps straight into the built-in [Media Remote Control](media-remote.md).
- **Control target entity (popup) (`entity`):** Pick **any** HA entity — click/`Enter` opens its CRT Touch Control Popup; `Space` and hotkey toggle it directly.
- **Toggle target entity directly (`entity_toggle`):** Pick **any** HA entity — click/`Enter`, `Space`, and hotkey all toggle it directly without opening a popup.
- **Toggle all controllable (`toggle_all`):** *(Multi tiles)* Toggles all controllable entities in the tile.
- **Run TSO Macro (`macro`)** / **Open in Inspector (`inspector`)** / **None (display only) (`none`)**.

---

## 5. Status-Tinted Backgrounds & Threshold Rules

Enable board-wide in **`b` → Status background**, or per tile / per sub-entity (`Auto` / `On` / `Off`):

- **Visual styles:** `Fade` (subtle raster tint with configurable opacity **`25%` / `40%` / `55%` / `75%`** in `View` or `b`), `Left Bar` (`▌`), or `Solid`.
- **Automatic domain intelligence:**
  - **Dimmers:** 4-step warm brightness gradient controlled strictly by the bulb's actual brightness (unaffected by the global opacity setting).
  - **RGB bulbs:** Automatic xterm-256 color tint matched to `rgb_color`.
  - **States:** Heating/red, cooling/blue, playing/green, paused/amber, active timers, security sensors, low battery, and unavailable/error alerts.

### Custom Threshold Modes *(Available on Single, Chart, Aggregate & Multi Sub-Entities)*
1. **Upper Load (`upper`)** — *Ideal for Watts / Current / Load:*
   - `Yellow / Warn ≥`, `Red / Alert ≥`, optional `Green below` + optional `Green min ≥` (e.g. only show green when load is actively above `10W`).
2. **Normal Band (`band`)** — *Ideal for Voltage (`225–235V`), Temperature, Humidity:*
   - `Normal from ≥` and `Normal to ≤` (Green inside band, Yellow just outside), plus `Low Red Alert <` and `High Red Alert >` (e.g. `< 220V` or `> 240V`).
3. **Text / State Rules (`state`)** — *Ideal for status sensors, fire panels, HVAC, locks, presence:*
   - Set custom values per color: **Green (OK)**, **Yellow (Warn)**, **Red (Alert)**, **Blue (Info)**, plus **Other states (Fallback)** (great when only one value like `1.00,1.00` or `ok` is normal and everything else should alert red!).
   - Separate multiple values with `;`, `|`, or `,` (comma-containing values like `1.00,1.00` are matched verbatim first), and use `*` / `?` wildcards (e.g. `heat*`, `*fault*`).

*(Numeric tiles with active thresholds automatically highlight red if the sensor becomes `unavailable`, `unknown`, or `error`.)*

---

## 6. CRT Touch Control Popup & Unique Hotkeys

- **CRT Touch Control Popup:** Clicking/tapping a tile (or pressing `Enter` on Wallboard/Console) opens a domain-tailored button panel with big clickable/keyboard-navigable controls for lights (presets, `±10%`, Kelvin, RGB), timers (Start/Pause/Cancel/Finish + duration presets), climate, covers, locks, media players (+ `Remote...`), scenes, scripts, automations (+ `TRACES`), inputs, and vacuums.
- **32 Conflict-Free Hotkeys:** Tiles 1–9 default to `[1]`–`[9]` (`Auto`), or assign any of 32 conflict-free keys (`1–9, 0, a, c, d, j, k, s, v, z, F–Z`) strictly unique per board and active only while on Wallboard.
