#!/usr/bin/env bash
set -euo pipefail

# Builds a macOS .pkg installer containing:
#   - /usr/local/bin/ha-retro-tui          (CLI binary, runnable anywhere as `ha-retro-tui`)
#   - /Applications/HA Retro TUI.command   (double-clickable Terminal launcher)
#
# Usage:
#   ./packaging/build_macos_pkg.sh <binary_path> <version> <arch> <output_pkg_path>

BINARY_PATH="${1:?Missing binary path}"
VERSION="${2:?Missing version}"
ARCH="${3:?Missing arch (arm64 or x64)}"
OUTPUT_PKG="${4:?Missing output pkg path}"

STAGE_DIR="$(mktemp -d)"
trap 'rm -rf "$STAGE_DIR"' EXIT

mkdir -p "$STAGE_DIR/usr/local/bin" "$STAGE_DIR/Applications"
cp "$BINARY_PATH" "$STAGE_DIR/usr/local/bin/ha-retro-tui"
chmod 755 "$STAGE_DIR/usr/local/bin/ha-retro-tui"

cat > "$STAGE_DIR/Applications/HA Retro TUI.command" <<'EOF'
#!/usr/bin/env bash
exec /usr/local/bin/ha-retro-tui "$@"
EOF
chmod 755 "$STAGE_DIR/Applications/HA Retro TUI.command"

mkdir -p "$(dirname "$OUTPUT_PKG")"

pkgbuild \
  --root "$STAGE_DIR" \
  --identifier "com.shoslemo.ha-retro-tui.${ARCH}" \
  --version "$VERSION" \
  --install-location "/" \
  "$OUTPUT_PKG"

echo "Built macOS installer: $OUTPUT_PKG"
