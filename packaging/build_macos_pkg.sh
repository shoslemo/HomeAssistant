#!/usr/bin/env bash
set -euo pipefail

# Builds a macOS .pkg installer containing:
#   - /usr/local/bin/ha-retro-tui          (CLI binary, runnable anywhere as `ha-retro-tui`)
#   - /Applications/HA Retro TUI.app       (native macOS .app bundle with custom retro CRT icon)
#
# Usage:
#   ./packaging/build_macos_pkg.sh <binary_path> <version> <arch> <output_pkg_path>

BINARY_PATH="${1:?Missing binary path}"
VERSION="${2:?Missing version}"
ARCH="${3:?Missing arch (arm64 or x64)}"
OUTPUT_PKG="${4:?Missing output pkg path}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ICON_ICNS="$SCRIPT_DIR/assets/AppIcon.icns"

STAGE_DIR="$(mktemp -d)"
PKG_SCRIPTS="$(mktemp -d)"
trap 'rm -rf "$STAGE_DIR" "$PKG_SCRIPTS"' EXIT

APP_DIR="$STAGE_DIR/Applications/HA Retro TUI.app"
mkdir -p "$STAGE_DIR/usr/local/bin" "$APP_DIR/Contents/MacOS" "$APP_DIR/Contents/Resources"

# 1. CLI binary
cp "$BINARY_PATH" "$STAGE_DIR/usr/local/bin/ha-retro-tui"
chmod 755 "$STAGE_DIR/usr/local/bin/ha-retro-tui"

# 2. App icon (.icns)
if [ -f "$ICON_ICNS" ]; then
  cp "$ICON_ICNS" "$APP_DIR/Contents/Resources/AppIcon.icns"
fi

# 3. Info.plist for native .app bundle (Dock, Launchpad, Spotlight, Finder icon)
cat > "$APP_DIR/Contents/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleDevelopmentRegion</key>
  <string>en</string>
  <key>CFBundleDisplayName</key>
  <string>HA Retro TUI</string>
  <key>CFBundleExecutable</key>
  <string>HA Retro TUI</string>
  <key>CFBundleIconFile</key>
  <string>AppIcon</string>
  <key>CFBundleIdentifier</key>
  <string>com.shoslemo.ha-retro-tui</string>
  <key>CFBundleInfoDictionaryVersion</key>
  <string>6.0</string>
  <key>CFBundleName</key>
  <string>HA Retro TUI</string>
  <key>CFBundlePackageType</key>
  <string>APPL</string>
  <key>CFBundleShortVersionString</key>
  <string>${VERSION}</string>
  <key>CFBundleVersion</key>
  <string>${VERSION}</string>
  <key>LSMinimumSystemVersion</key>
  <string>12.0</string>
  <key>NSHighResolutionCapable</key>
  <true/>
</dict>
</plist>
EOF

# 4. Native launcher executable inside .app (opens Terminal.app and runs ha-retro-tui)
cat > "$APP_DIR/Contents/MacOS/HA Retro TUI" <<'EOF'
#!/usr/bin/env bash
/usr/bin/osascript <<'APPLESCRIPT'
tell application "Terminal"
  activate
  do script "/usr/local/bin/ha-retro-tui; exit"
end tell
APPLESCRIPT
EOF
chmod 755 "$APP_DIR/Contents/MacOS/HA Retro TUI"

# 5. Postinstall script: remove legacy .command launcher if present & refresh icon cache
cat > "$PKG_SCRIPTS/postinstall" <<'EOF'
#!/usr/bin/env bash
rm -f "/Applications/HA Retro TUI.command"
/usr/bin/touch "/Applications/HA Retro TUI.app" 2>/dev/null || true
exit 0
EOF
chmod 755 "$PKG_SCRIPTS/postinstall"

mkdir -p "$(dirname "$OUTPUT_PKG")"

pkgbuild \
  --root "$STAGE_DIR" \
  --scripts "$PKG_SCRIPTS" \
  --identifier "com.shoslemo.ha-retro-tui.${ARCH}" \
  --version "$VERSION" \
  --install-location "/" \
  "$OUTPUT_PKG"

echo "Built macOS installer with native .app bundle & icon: $OUTPUT_PKG"
