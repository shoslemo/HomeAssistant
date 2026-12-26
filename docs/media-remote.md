[← Back to README](../README.md) · [Getting Started](getting-started.md) · [Wallboard Pro](wallboard.md) · **Media Remote** · [IBM TSO](tso-reference.md) · [Debugging Tools](debugging-tools.md) · [Hotkeys & Safety](hotkeys.md)

# Built-in Media Remote Control

Control Apple TV, smart TVs, streaming boxes, and receivers with a retro universal-remote popup featuring a live "Now Playing" LCD header, full keyboard D-pad navigation, clickable buttons, and per-device settings saved in `~/.ha_dos_remotes.json`.

---

## 1. How to Open

- **CRT Touch Control Popup:** Click **`[ Remote... ]`** on any `media_player.*` entity (or **`[ OPEN REMOTE CONTROL ]`** on any `remote.*` entity).
- **IBM 3270 Inspector:** Select **`[ ▶ OPEN REMOTE ]`** at the top of the control form for any `media_player.*` or `remote.*`.
- **Wallboard Pro:** Set a tile's **Press action** to **`Open Media Remote Control`** — clicking, pressing `Enter`, or hitting its hotkey opens the remote directly.
- **IBM TSO (`:`):**
  - `:remote stua` — opens the remote popup
  - `:remote stua home` / `:remote stua vol_up` / `:remote stua back` — sends a single key directly from the command line (with live key autocomplete)

---

## 2. Auto-Detection & Built-in Device Profiles

When you open a `media_player.*` (or `remote.*`), Retro-UI automatically pairs matching `media_player.<name>` ↔ `remote.<name>` entities (or matches by area/friendly name) and selects one of **8 built-in profiles**:

| Profile | Command Set / Service |
|---------|-----------------------|
| **Apple TV** | `up/down/left/right`, `select`, `menu` (Back), `top_menu` (Home Screen), `home` (TV / Control Center), `play_pause`, `wakeup` / `suspend`, `volume_up/down`, plus direct app launching via `source_list` |
| **Android TV / Google TV / Shield** | `DPAD_UP/DOWN/LEFT/RIGHT/CENTER`, `BACK`, `HOME`, `MENU`, `MEDIA_PLAY_PAUSE`, `POWER`, `VOLUME_UP/DOWN`, `MUTE`, `0–9` |
| **LG webOS TV** | `webostv.button` (`UP/DOWN/LEFT/RIGHT/ENTER/BACK/HOME/MENU/CHANNELUP/CHANNELDOWN/0–9`) + `media_player` volume/source/power |
| **Samsung TV** | `KEY_UP/DOWN/LEFT/RIGHT/ENTER/RETURN/HOME/MENU/CHUP/CHDOWN/VOLUP/VOLDOWN/MUTE/POWER/KEY_0–9` |
| **Sony Bravia TV** | `Up/Down/Left/Right/Confirm/Return/Home/Options/ChannelUp/ChannelDown/VolumeUp/VolumeDown/Mute/TvPower/Num0–9` |
| **Roku** | `up/down/left/right/select/back/home/info/play/reverse/forward/volume_up/volume_down/volume_mute/power` |
| **Generic Remote** | Standard `remote.send_command` keys (`up/down/left/right/select/back/home/menu/power/...`) |
| **Media Player Only** | Pure `media_player.*` transport, volume, mute, source, and power (ideal for Sonos, Spotify, speakers) |

---

## 3. Keyboard & Mouse Controls (Labeled on Every Button)

Every button in the remote popup is both **clickable with mouse/touch** and **labeled with its keyboard shortcut** for full keyboard-only / SSH / TTY operation:

| Key | Button | Action |
|-----|--------|--------|
| **↑ / ↓ / ← / →** | `▲ UP` / `▼ DOWN` / `◀` / `▶` | Send D-Pad navigation |
| **Enter** | `OK` | Select / Confirm |
| **Backspace** or **b** | `b:BACK` | Back / Menu |
| **h** | `h:HOME` | Home Screen (`top_menu` on Apple TV) |
| **t** | `t:TV` | TV / Control Center / Options (`home` on Apple TV) |
| **Space** | `Spc:▶/\|\|` | Play / Pause |
| **[** / **]** *(or `,` / `.`)* | `[:<<` / `]:>>` | Previous / Next track |
| **+** / **-** *(or `=`)* | `+:VOL+` / `-:VOL-` | Volume Up / Down (routes to linked Volume Entity if set!) |
| **m** | `m:MUTE` | Toggle Mute |
| **PgUp** / **PgDn** | `PgUp:CH+` / `PgDn:CH-` | Channel Up / Down |
| **s** | `s:Source` | Pick App / Input Source from `source_list` |
| **p** | `p:PWR` | Power toggle (default Apple TV wake/sleep, or linked Power Entity) |
| **0–9** | `[1]`–`[0]` | Numeric channel keys |
| **c** | `c:Send cmd...` | Send any raw `remote.send_command` string |
| **o** *(or `e`)* | `o:Setup` | Open Remote Setup & Linking dialog |
| **F1–F4** | `F1:...` – `F4:...` | Run your 4 custom quick buttons |
| **q** or **ESC** | — | Close Media Remote |

---

## 4. Per-Device Setup & Customization (`o:Setup`)

All settings are saved per entity in `~/.ha_dos_remotes.json` (and live-synced across SSH sessions):

- **Device Profile:** Switch between any of the 8 profiles (`←`/`→` or list picker).
- **Remote Entity & Media Entity:** Manually link or swap the paired `remote.*` and `media_player.*`.
- **Separate Volume Entity:** Point `VOL +/-`, `MUTE`, **and the live LCD volume bar** to a completely separate `media_player.*` (e.g. Sonos, soundbar, AV receiver, TV) or an IR `remote.*`!
- **Separate Power Entity:** By default toggles Apple TV (`wakeup`/`suspend`) or the main player, or assign **any** HA entity (`media_player.*`, `remote.*`, `switch.*`, etc.) so `p:PWR` turns your TV or amplifier on/off.
- **Key Overrides:** Override any individual button with a custom command — supports raw command names (`screensaver`), cross-remote commands (`remote.harmony_hub:KEY_INFO`), or HA entities (`script.movie_mode`, `scene.evening`).
- **4 Custom Quick Buttons (`F1–F4`):** Pin up to 4 buttons at the bottom of the remote for instant 1-press access to:
  - Favorite apps/inputs from `source_list` (e.g. `NRK TV`, `TV 2 Play`, `YouTube`, `HDMI 1`)
  - Custom `remote.send_command` strings
  - Any saved TSO `:macro`
