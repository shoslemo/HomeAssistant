[← Back to README](../README.md) · [Getting Started](getting-started.md) · [Wallboard Pro](wallboard.md) · [Media Remote](media-remote.md) · [IBM TSO](tso-reference.md) · **Debugging Tools** · [Hotkeys & Safety](hotkeys.md)

# Power Debugging Tools

Retro-UI includes a suite of Home Assistant diagnostic tools designed to be faster than the web UI — and to provide cross-system insights that aren't available in the stock web interface.

---

## 1. Smart State Search & Batch Control (`Shift+S`, `b`, `Shift+B`)
- **Smart State Syntax:** Works in Console (`s`), Inspector (`/` or `F2`), and TSO (`find` / `state`):
  - `state:heat` — entities whose state contains `heat`
  - `=on` — exact state match
  - `!=off` — exclude entities in state `off`
  - `light =on` — combine text/domain search with exact state filter
- **Multi-Select Batch Control:** In Inspector, press **`b`** to mark (`✓`) multiple entities and **`Shift+B`** to turn all on/off, toggle all, call a custom service across them, or pin them to the Watch bar.

---

## 2. XREF Entity Reference Finder (`Shift+R` or `:refs <entity_id>`)
Read-only cross-reference scanner that finds exact occurrences of any `entity_id` across:
- Lovelace storage dashboards
- Automations (*trigger*, *condition*, *action*)
- Scripts, Scenes, and Groups
- Home Assistant `search/related` WebSocket API
- Retro-UI config, Wallboards, and Macros
- Optional local or mounted `/config` YAML directory *(configure under `Setup → HA /config YAML path`)*

Export any XREF report to `~/ha_exports/` via **`x`**.

---

## 3. Watchman Dead-References Audit (`Shift+U` or `:audit`)
Scans dashboards, automations, scripts, scenes, groups, Retro-UI config, optional YAML files, and Home Assistant's **Entity Registry** (automatically filtering out HA service/action calls like `remote.send_command` or `tts.cloud_say`) to categorize every referenced issue into three clear states:
- **`[MISSING]`** — ghost reference that no longer exists anywhere in HA (press `Enter` for XREF to see exact locations to clean up)
- **`[DISABLED]`** — exists in HA Entity Registry but is disabled (`disabled_by`)
- **`[UNAVAIL]`** — active entity currently reporting `unavailable` or `unknown`

**Single-row & Batch Actions right inside Watchman:**
- **`Space` / `b`** to mark individual rows, **`a`** to mark/unmark all visible in the current filter (`f`: `ALL` / `MISSING` / `DISABLED` / `UNAVAIL`)
- **`d`** for instant single-row **Disable / Enable** in HA Entity Registry
- **`Shift+B`** for **Batch Actions** across all marked entities: *Disable*, *Enable*, *Hide*, *Unhide*, *Remove from Entity Registry*, or *Remove from Retro-UI Favorites & Watch Bar* (with confirmation & full Read-Only protection)

---

## 4. Snapshot Diff & Live Noise Monitor (`Shift+D`, `:diff`, `:activity`)
- **Snapshot Diff:** Capture a baseline snapshot of all entity states and attributes (`t`), trigger an automation or flip a switch in your home, and inspect the exact state and attribute changes that occurred.
- **Live Noise / Activity Meter:** Ranks the noisiest entities by real-time `state_changed` events per minute over WebSocket so you can spot chatty sensors flooding your recorder database.

---

## 5. Automation Trace Viewer (`:traces`, Inspector, `Shift+A` → `v`)
Inspect recent automation executions via WebSocket (`trace/list` + `trace/get`):
- Shows trigger description, execution result, timestamp, and duration in milliseconds
- Displays step-by-step trace paths and highlights failed conditions in red

---

## 6. Entity Registry Audit (`:registry`)
Browse Home Assistant's Entity Registry filtered by **`disabled`**, **`hidden`**, **`no-area`**, or **`orphaned`** entries — and enable/disable entities or assign Areas right from the terminal.

---

## 7. Built-in Live Diagnostic Viewers
- **Live WebSocket Event Monitor (`o`):** Stream `ALL (*)`, `state_changed`, `call_service`, `automation_triggered`, `zha_event`, etc. with pause and full JSON viewer.
- **Jinja2 Template Tester (`g`):** Evaluate templates live against `/api/template` with built-in presets and history.
- **HA Error Log Viewer (`Shift+E`):** Inspect `/api/error_log` with severity filters (`ERROR`, `WARNING`) and live search.
- **Recently Triggered Automations (`Shift+A`):** Timeline sorted by `last_triggered` with direct Trace jump (`v`).
- **Calendar & Persistent Notifications (`Shift+C` / `:cal`):** 7-day / 30-day calendar agenda + active HA notifications (`d` to dismiss).
- **SysMon (`y`):** Unavailable/unknown list, battery monitor with progress bars, domain counts, and HA system actions (`check_config`, `reload`, `restart`).
- **Export (`x`):** Save entity JSON, history CSV (`6h`/`24h`/`72h`), live logs, XREF, Watchman Audit, or Snapshot Diff reports to `~/ha_exports/`.

---

## Roadmap: Entity ID Rename & Cross-Reference Refactoring *(Planned)*
Currently, **XREF** and **Watchman** are intentionally read-only. Safely rewriting every reference to a renamed `entity_id` has Home Assistant API constraints (no write API for manual YAML files, `!include` files, dynamic Jinja2 templates, or external tools like Node-RED/Grafana). A future update will add an opt-in **Rename & Refactor** workflow with a dry-run preview, automatic JSON backups before writing, and a manual checklist for non-API targets.
