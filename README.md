# Home Assistant Retro TUI (80s DOS & IBM 3270)

A fast, single-file terminal interface for **Home Assistant** inspired by 80s DOS and IBM 3270 mainframes — built as both a daily touch/keyboard control dashboard and a power-user debugging tool.

[![Latest Release](https://img.shields.io/github/v/release/shoslemo/HomeAssistant?label=Release&color=brightgreen)](https://github.com/shoslemo/HomeAssistant/releases/latest)
[![License: GPLv3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)
![Platforms](https://img.shields.io/badge/Platforms-macOS%20%7C%20Windows%20%7C%20Linux-informational)
![Languages](https://img.shields.io/badge/Languages-English%20%7C%20Norsk-orange)

> **100% Bilingual (English & Norwegian):** Pick your language on first launch, switch live anytime in **Setup → Language**, run `--lang en|no`, or type `:lang en` / `:lang no`.

<table>
  <tr>
    <td><img alt="Home Assistant Retro TUI – Wallboard & Inspector" src="https://github.com/user-attachments/assets/45c7527d-eeb1-46ce-93b4-9f5aa574940b" /></td>
    <td><img alt="Home Assistant Retro TUI – Mainframe Console" src="https://github.com/user-attachments/assets/d5aff856-0d86-453f-a6dc-5d2e332e8021" /></td>
  </tr>
</table>

---

## Features at a Glance

- **5 Mainframe Views:** **Console** · **IBM 3270 Inspector** (live search, JSON, `6h/24h/72h` charts) · **SysMon** (unavailable, batteries, system actions) · **Wallboard Pro** (up to 48 tiles, Kiosk mode) · **To-Do Lists**
- **Wallboard Pro:** Multiple boards, grids up to `6x6` / custom `8x6`, **Multi-entity tiles** (up to 12 sub-entities w/ *Status Banner*, *Big ASCII digits & A–Z words*, *24h Chart*, *Sparkline*, *Bar*, *Badge*), **independent target actions** (display a sensor, toggle a switch), **status/dimmer/RGB/threshold backgrounds** (*Upper Load*, *Normal Band*, and *Text/State rules*), and 32 unique hotkeys
- **CRT Touch Popup & Built-in Media Remote:** Domain-tailored retro button controls + full **Media Remote** (*Apple TV*, *Android TV*, *LG webOS*, *Samsung*, *Sony Bravia*, *Roku*, *Generic*) with live Now Playing LCD, separate volume/power entity linking, key overrides, and `F1–F4` quick buttons
- **IBM TSO Command Line (`:`):** Smart domain-aware `set` (`set timer.x on 10m`, `set media_player.tv pause`, `set light.living on 50% 2700k`), `set debug`/`rawset`, shortcuts (`timer`, `media`, `remote`, `lock`, `todo`, `wall`, `kiosk`), dynamic 3-argument autocomplete, and custom multi-step `:macros`
- **Power Debugging:** **XREF** Reference Finder · **Watchman** Dead-References Audit · **Snapshot Diff** & **Live Noise Meter** · **Automation Traces** · **Entity Registry Audit** · **Jinja2 Template Tester** · **Live Event Monitor** · **HA Error Log** · **State Search & Batch Control**
- **Safe, Multi-Profile & SSH-Ready:** Full **per-profile isolation** (separate Favorites, Watch bar, Wallboards, macros, remotes, YAML path & themes per HA instance) · Local **Read-Only mode + PIN** · **12 Retro Themes** · Full **Mouse & Touch** · **Multi-SSH live sync** & atomic saves · **VT100/TTY-safe** 1-width characters · Built-in **GitHub Update Checker** w/ direct `.py` self-updater & installer download

---

## Quick Installation

### Option 1: Standalone Installers *(Recommended – No Python Needed)*
Download the latest build from [**GitHub Releases**](https://github.com/shoslemo/HomeAssistant/releases/latest):

| Platform | Installer | Portable Binary |
|----------|-----------|-----------------|
| **Windows (x64)** | `HA-Retro-TUI-vX.Y.Z-Windows-Setup.exe` | `ha-retro-tui-vX.Y.Z-windows-x64.exe` |
| **macOS (Apple Silicon)** | `HA-Retro-TUI-vX.Y.Z-macOS-arm64.pkg` | `ha-retro-tui-vX.Y.Z-macos-arm64.tar.gz` |
| **macOS (Intel)** | `HA-Retro-TUI-vX.Y.Z-macOS-x64.pkg` | `ha-retro-tui-vX.Y.Z-macos-x64.tar.gz` |
| **Linux (x64)** | — | `ha-retro-tui-vX.Y.Z-linux-x64.tar.gz` |

*(Unsigned open-source builds: Windows SmartScreen → **More info → Run anyway**; macOS → right-click `.pkg` → **Open**.)*

<details>
<summary><strong>Option 2: Run from Source (Python 3.9+)</strong></summary>

**macOS & Linux:**
```bash
git clone https://github.com/shoslemo/HomeAssistant.git ha-tui && cd ha-tui
python3 -m venv .venv && source .venv/bin/activate
pip install requests websocket-client
.venv/bin/python Retro-UI-py
```

**Windows (PowerShell):**
```powershell
git clone https://github.com/shoslemo/HomeAssistant.git ha-tui; cd ha-tui
python -m venv .venv; .venv\Scripts\Activate.ps1
pip install requests websocket-client windows-curses
.venv\Scripts\python.exe Retro-UI-py
```
</details>

On first run, a guided wizard sets up your language, **Home Assistant URL**, **Long-Lived Access Token**, and optional **Read-Only PIN** — no manual file editing needed.

---

## Documentation

| Guide | What You'll Find |
|-------|------------------|
| [**Getting Started & Multi-SSH**](docs/getting-started.md) | Installers, HA token setup, config files, CLI flags, multi-SSH live sync, GitHub updater |
| [**Wallboard Pro Guide**](docs/wallboard.md) | Grids up to 48 tiles, Multi-entity styles, independent target actions, thresholds, Kiosk |
| [**Media Remote Control**](docs/media-remote.md) | Apple TV & 7 TV profiles, separate volume/power entities, key overrides, `F1–F4` buttons |
| [**IBM TSO Reference (`:`)**](docs/tso-reference.md) | Smart `set`, `set debug`, shortcuts, dynamic autocomplete, and custom `:macros` |
| [**Power Debugging Tools**](docs/debugging-tools.md) | XREF, Watchman, Snapshot Diff, Noise Meter, Traces, Registry, Templates, Events, Roadmap |
| [**Hotkeys, Themes & Safety**](docs/hotkeys.md) | Complete hotkey tables per view, Read-Only PIN, Caps Lock indicator, 12 retro themes |

---

<details>
<summary><strong>More Screenshots (click to expand)</strong></summary>

<br/>
<img alt="Screenshot 1" src="https://github.com/user-attachments/assets/79644a9a-908f-4490-b0e2-c866590f7fb6" />
<img alt="Screenshot 2" src="https://github.com/user-attachments/assets/69d7d1c1-c644-4ea3-80eb-612ab2908438" />
<img alt="Screenshot 3" src="https://github.com/user-attachments/assets/2cf87ce4-9eee-483e-85f2-21c375f60b3f" />
<img alt="Screenshot 4" src="https://github.com/user-attachments/assets/4063fe29-cd62-496f-996a-9ed6d291772c" />
<img alt="Screenshot 5" src="https://github.com/user-attachments/assets/bd3671aa-5fb7-4dc7-b8f7-5c4fe44b54dc" />
<img alt="Screenshot 6" src="https://github.com/user-attachments/assets/b9d9a833-b1cf-474f-87df-03cb7ea94522" />
<img alt="Screenshot 7" src="https://github.com/user-attachments/assets/ce288a62-2a41-4b98-a9dd-9c0ff7e521df" />
<img alt="Screenshot 8" src="https://github.com/user-attachments/assets/fcec9156-f3f8-44e9-8283-47939eedfd61" />

</details>

---

## Contributing & License

Pull requests, bug reports, and ideas for new retro themes or features are always welcome!

Licensed under the [**GNU General Public License v3.0**](LICENSE). Provided *as is* without warranty — this tool includes powerful Home Assistant controls (such as `set debug` / `rawset` REST overrides and direct service calls), so keep regular Home Assistant backups.
