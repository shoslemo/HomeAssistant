[← Back to README](../README.md) · [Getting Started](getting-started.md) · [Wallboard Pro](wallboard.md) · [Media Remote](media-remote.md) · **IBM TSO** · [Debugging Tools](debugging-tools.md) · [Hotkeys & Safety](hotkeys.md)

# IBM TSO Command Reference (`:`)

Press **`:`** from any view to open the **IBM TSO Command Line (`COMMAND ===>`)**.

### Live Autocomplete & Navigation
- **Inline Ghost-Text:** Accept the top suggestion with **`→`**, **`Tab`**, or **`Enter`**.
- **Live-Filtered Suggestion List:** Use **`↑` / `↓`** to pick from ranked matches (type a few letters of an entity name or domain shorthand like `l.st` for `light.*` matching `st`).
- **Dynamic Entity-Aware Autocomplete on Args 1, 2 & 3:**
  - Arg 1 filters strictly by domain where relevant (`timer`, `media`, `remote`, `lock`, `scene`, `run`, `trigger`, `press`, `dim`, `temp`, `vol`, `pos`).
  - Arg 2 & 3 dynamically read the chosen entity's live attributes (`source_list`, `hvac_modes`, `preset_modes`, `fan_modes`, `options`, timer durations, remote keys, etc.).
- **Command History:** Press **`↑` / `↓`** when the input line is empty to recall previous commands.

---

## 1. Smart Domain-Aware `set`

`set <entity> <action/value> [extra]` executes real Home Assistant services based on the entity's domain:

```text
set timer.kitchen on 10m           # Start timer for 10 min (supports 1h30m, 90s, 00:15:00)
set timer.kitchen change +5m       # Add/subtract time on active timer (+5m / -30s)
set timer.kitchen pause            # Pause / cancel / finish
set media_player.tv pause          # play / pause / stop / next / prev / mute / unmute / on / off
set media_player.tv vol 35%        # Set volume
set media_player.tv source "Apple TV"  # Switch source/app (autocompletes source_list)
set light.living on 50% 2700k      # Combo: turn on + brightness + Kelvin (or color name / rgb r,g,b)
set light.living warm              # Color presets: warm, cool, red, green, blue, purple, etc.
set climate.bath 22.5              # Set target temperature
set climate.bath heat              # Set HVAC mode (autocompletes hvac_modes)
set climate.bath preset eco        # Set preset mode (autocompletes preset_modes)
set climate.bath fan high          # Set fan mode (autocompletes fan_modes)
set cover.blinds 60%               # Set position (or open / close / stop)
set lock.front_door unlock         # Lock / unlock
set input_select.mode Night        # Select option (autocompletes options)
set input_number.limit 42          # Set numeric value
set input_text.msg Hello world     # Set text value
```

### Raw REST Debug State Override
To override an entity's state directly in Home Assistant's state machine without calling a service (debug only):
```text
set debug sensor.power 1234
rawset sensor.power 1234
```

---

## 2. Domain Shortcuts & Quick Control

```text
timer <id> <on|start|pause|cancel|finish|change> [10m]
media <id> <play|pause|stop|next|prev|mute|unmute|vol|source|on|off> [val]
remote <id> [up|down|left|right|ok|back|home|tv|play|vol_up|vol_down|mute|power|...]
lock <lock_id>            # Lock physical lock.* door lock
unlock <lock_id>          # Unlock physical lock.* door lock
on / off / toggle <id>    # Universal turn on / off / toggle
scene <scene_id> [sec]    # Activate scene with optional transition seconds (alias: activate)
run <script_id>           # Run script.*
trigger <automation_id>   # Trigger automation.*
press <button_id>         # Press button.* or input_button.*
dim <light_id> <50%|128>  # Set light brightness
temp <climate_id> <22.5>  # Set climate target temperature
vol <media_id> <35%|0.35> # Set media_player volume
pos <cover_id> <0-100>    # Set cover position
call light.turn_on {"entity_id":"light.living","brightness":180}
```

---

## 3. UI, To-Do, Wallboard & Favorites

```text
ctrl <id>                 # Open CRT Touch Control Popup for any entity
go <id>                   # Open entity in IBM 3270 Inspector (alias: insp)
history <id> [6|24|72]    # Open entity directly on Inspector History/Chart tab
find light =on            # Search Inspector (supports state:heat, =on, !=off)
state heat                # Filter Inspector directly by state (with live state counts)
wall [board_name|num]     # Open Wallboard (optionally switch to named/numbered board)
kiosk [on|off]            # Toggle Wallboard Kiosk fullscreen mode
todo                      # Open To-Do page
todo list [todo_list]     # Open specific To-Do list
todo add <list> <text>    # Add To-Do item
todo done <list> <item>   # Mark matching item completed
todo del <list> <item>    # Delete matching item
todo clear <list>         # Clear all completed items
fav <id>  |  unfav <id>   # Add / remove entity from Favorites
watch <id> | unwatch <id|all>  # Pin/unpin entity on live Watch Bar (max 4)
page <console|inspector|sysmon|wallboard|todo>
theme <name>              # Switch retro color theme live
profile <name>            # Switch active HA connection profile
lang <en|no>              # Switch UI language live (English / Norwegian)
```

---

## 4. Debugging, Safety & System

```text
refs <id>                 # XREF: find all references to entity_id across HA
audit                     # Watchman: find all missing / unavailable referenced entities
diff  |  activity         # Snapshot Diff & Live Noise / Activity Monitor
traces <automation_id>    # View step-by-step Automation Traces
registry                  # Audit Entity Registry (disabled/hidden/no-area/orphaned)
cal  |  alerts            # Open Calendar events & HA Persistent Notifications
tmpl {{ now() }}          # Evaluate Jinja2 template against HA (/api/template)
events                    # Open Live WebSocket Event Monitor
errlog                    # Open HA Error Log (/api/error_log)
check                     # Run Home Assistant configuration validation (check_config)
reload <automations|scripts|scenes|templates|core>
export <id>               # Export entity JSON to ~/ha_exports/
readonly <on|off|toggle>  # Toggle local Retro-UI Read-Only protection (alias: ro)
update                    # Check GitHub Releases for updates & download installer
refresh                   # Refresh all states, areas, and server info from HA
help                      # Show full in-app TSO command reference
quit                      # Exit Retro-UI (aliases: exit, logoff)
```

---

## 5. Custom Multi-Step Macros (`~/.ha_dos_macros.json`)

Chain multiple TSO commands with `;` and save them under a short alias:

```text
macro add movie dim light.living 15%; off light.kitchen; scene movie 2
:movie                    # Run your saved macro directly!
macro list                # List saved macros
macro del movie           # Delete a macro
```

Saved macros can also be pinned to **Wallboard Macro tiles** or **Media Remote `F1–F4` quick buttons**.
