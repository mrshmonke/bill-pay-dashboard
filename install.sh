#!/usr/bin/env bash
# Installs Bill Pay Dashboard for your user only (no sudo needed).
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
APP_ID="io.github.billpay.Dashboard"
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
DEST="$DATA/bill-pay-dashboard/app"
BIN="$HOME/.local/bin"

mkdir -p "$DEST" "$BIN" "$DATA/applications" "$DATA/icons/hicolor/scalable/apps"
rm -rf "$DEST"; mkdir -p "$DEST"
cp -r "$SRC/web" "$SRC/bill-pay-dashboard" "$SRC/VERSION" "$SRC/icon.svg" "$DEST/"
chmod +x "$DEST/bill-pay-dashboard"
ln -sf "$DEST/bill-pay-dashboard" "$BIN/bill-pay-dashboard"
cp "$SRC/icon.svg" "$DATA/icons/hicolor/scalable/apps/$APP_ID.svg"

cat > "$DATA/applications/$APP_ID.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Bill Pay Dashboard
Comment=Upcoming bills and what to keep in bill pay
Exec=python3 $DEST/bill-pay-dashboard
Icon=$APP_ID
Terminal=false
Categories=Office;Finance;
Keywords=budget;bills;money;rocket;
StartupWMClass=$APP_ID
DESKTOP

update-desktop-database "$DATA/applications" >/dev/null 2>&1 || true
gtk-update-icon-cache -q "$DATA/icons/hicolor" >/dev/null 2>&1 || true

echo "Installed version $(cat "$SRC/VERSION"). Open it from Activities by typing \"Bill Pay\". From now on it updates itself when you open it."
if python3 -c 'import gi; gi.require_version("WebKit","6.0")' 2>/dev/null \
   || python3 -c 'import gi; gi.require_version("WebKit2","4.1")' 2>/dev/null; then
  echo "It will open in its own native window."
else
  echo
  echo "Optional: for a native window instead of a browser app window, install WebKitGTK:"
  echo "  Fedora:        sudo dnf install python3-gobject webkitgtk6.0"
  echo "  Ubuntu/Debian: sudo apt install python3-gi gir1.2-webkit-6.0"
  echo "  Arch:          sudo pacman -S python-gobject webkitgtk-6.0"
fi
