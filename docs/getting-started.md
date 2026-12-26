[← Back to README](../README.md) · **Getting Started** · [Wallboard Pro](wallboard.md) · [Media Remote](media-remote.md) · [IBM TSO](tso-reference.md) · [Debugging Tools](debugging-tools.md) · [Hotkeys & Safety](hotkeys.md)

# Getting Started & Multi-SSH Setup

## 1. Installation

### Option A: Standalone Installers & Portable Binaries *(No Python Required)*
Download the latest release from [**GitHub Releases**](https://github.com/shoslemo/HomeAssistant/releases/latest):

| Platform | Installer | Portable Binary |
|----------|-----------|-----------------|
| **Windows (x64)** | `HA-Retro-TUI-vX.Y.Z-Windows-Setup.exe` *(Start Menu + optional PATH)* | `ha-retro-tui-vX.Y.Z-windows-x64.exe` |
| **macOS (Apple Silicon M1–M4)** | `HA-Retro-TUI-vX.Y.Z-macOS-arm64.pkg` *(installs `ha-retro-tui` + Applications launcher)* | `ha-retro-tui-vX.Y.Z-macos-arm64.tar.gz` |
| **macOS (Intel)** | `HA-Retro-TUI-vX.Y.Z-macOS-x64.pkg` | `ha-retro-tui-vX.Y.Z-macos-x64.tar.gz` |
| **Linux (x64)** | — | `ha-retro-tui-vX.Y.Z-linux-x64.tar.gz` |

> **First-Run Security Note (Unsigned Open-Source Builds):**
> - **Windows SmartScreen:** Click **More info → Run anyway** on first launch.
> - **macOS Gatekeeper:** Right-click the `.pkg` → **Open** (or for the portable binary: `xattr -d com.apple.quarantine ./ha-retro-tui`).

### Option B: Run from Source (Python 3.9+)

**macOS & Linux:**
```bash
git clone https://github.com/shoslemo/HomeAssistant.git ha-tui
cd ha-tui
python3 -m venv .venv
source .venv/bin/activate
pip install requests websocket-client
.venv/bin/python Retro-UI-py
```
*(Ubuntu/Debian: install `python3-venv` and `python3-pip` with `sudo apt install python3 python3-pip python3-venv` if needed.)*

**Windows (PowerShell):**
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

## 2. First-Time Setup

### Create a Home Assistant Long-Lived Access Token
1. Open Home Assistant in your browser.
2. Click your profile avatar (bottom-left) → **Security**.
3. Scroll to **Long-lived access tokens**, generate a token, and copy it.

### Guided Startup Wizard
On first launch (no source editing needed):
1. **Language:** Choose **English (Default)** or **Norsk** *(switch anytime in `Setup → Language` or `:lang en|no`)*.
2. **Connection & Profile:** Enter a profile name (e.g. `Home`), your **HA URL** (e.g. `http://192.168.1.10:8123`), your **Token**, and an optional **Read-Only PIN**.
3. Select **[ Test and save connection ]** — Retro-UI verifies `/api/` and saves your config automatically.

---

## 3. Configuration Files & Per-Profile Isolation

Retro-UI stores all configuration in 4 files in your home directory. When you connect to **multiple Home Assistant instances** (profiles), all HA-instance-specific data is **completely isolated per profile** while global UI/system preferences stay shared:

- **Per-Profile (isolated per HA instance):** HA URL & token, Favorites, Watch bar, local `/config` YAML path, header Title, Theme, Wallboards, TSO Macros, and Media Remotes *(existing single-profile files migrate automatically and losslessly to v2 `by_profile` storage)*.
- **Shared System Settings (global across profiles):** Language, border/header/footer styles, start/last page, live log & beep settings, Read-Only PIN/auto-lock, status background opacity, and GitHub update-check preferences.

| File | Purpose |
|------|---------|
| `~/.ha_dos_tui.conf` (`chmod 600`) | Global system settings + per-profile HA URL, token, favorites, Watch bar, `/config` YAML path, title, and theme |
| `~/.ha_dos_wallboards.json` | Per-profile (`by_profile`) named Wallboards, grid layouts, tiles, sub-entities, thresholds, and hotkeys |
| `~/.ha_dos_macros.json` | Per-profile (`by_profile`) custom multi-step TSO macros (`:macro add`) |
| `~/.ha_dos_remotes.json` | Per-profile (`by_profile`) saved Media Remote device profiles, linked remotes, volume/power entities, key overrides, and F1–F4 quick buttons |

---

## 4. Command-Line Flags

```bash
python3 Retro-UI-py --lang en            # Launch in English (default) or Norwegian (--lang no)
python3 Retro-UI-py --setup              # Open connection setup menu on startup
python3 Retro-UI-py --inspector          # Start directly on IBM 3270 Inspector
python3 Retro-UI-py --sysmon             # Start directly on SysMon (System Health)
python3 Retro-UI-py --wallboard          # Start directly on Wallboard Pro
python3 Retro-UI-py --todo               # Start directly on To-Do lists
python3 Retro-UI-py --readonly           # Start in local Read-Only mode
python3 Retro-UI-py --no-update-check    # Disable automatic GitHub update check on startup
python3 Retro-UI-py --profile Cabin      # Start with a specific HA profile
python3 Retro-UI-py --config ./my.conf   # Use a custom config file path
python3 Retro-UI-py --version            # Print installed version
```

---

## 5. Running on a VM / Multiple Simultaneous SSH Sessions

Retro-UI is designed to work cleanly over SSH, serial/TTY consoles (using 1-width ASCII/CP437 characters with zero wide color emojis), and across **multiple simultaneous SSH sessions** sharing the same home directory:

- **Atomic file writes:** All four config/JSON files are written to a temporary file, synced (`fsync`), and replaced atomically (`os.replace`) so concurrent sessions can never corrupt saved data.
- **Automatic 2-second live sync:** Changes made to config, favorites, themes, Wallboards, macros, or Media Remotes in one SSH session are detected via file `mtime` and hot-reloaded live in all other open sessions (`[SYNC] Live-reloaded`).
- **Independent active view & profile per client:** Live sync preserves each session's own active HA profile, active page, and active Wallboard name — so one SSH terminal can monitor *Cabin* while another edits *Home* without overwriting each other's profile data.
- **No blind exit overwrite:** Closing an older SSH session (or losing network) never overwrites newer changes saved by another session.

---

## 6. Built-in GitHub Update Checker

- Runs a **non-blocking background check** against GitHub Releases on startup (cached for 6 hours; fails silently when offline; toggleable in **Setup** or via `--no-update-check`).
- When a newer version is published, a clickable **`[UPD vX.Y.Z]`** badge appears in the header bar along with a one-time notice in the status bar and live log.
- Open the update dialog via **`Help → Check for Updates`**, clicking **`[UPD]`**, or typing **`:update`** in TSO to:
  - **Update `.py` script directly from GitHub** *(when running from source / VM — validates Python syntax with `ast.parse`, creates an automatic `.bak` backup, writes atomically, and offers instant restart)*
  - Read the full scrollable **Release Notes**
  - Open GitHub Releases in your browser
  - **Download the matching macOS `.pkg` (arm64/x64) or Windows `.exe` installer directly to `~/Downloads/`**
  - Ignore a specific version until the next release
