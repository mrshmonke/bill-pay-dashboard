#!/usr/bin/env bash
# Removes the app. Your saved settings and loaded data are removed too.
set -eu
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
APP_ID="io.github.billpay.Dashboard"
rm -rf "$DATA/bill-pay-dashboard" "$HOME/.local/bin/bill-pay-dashboard" \
       "$DATA/applications/$APP_ID.desktop" "$DATA/icons/hicolor/scalable/apps/$APP_ID.svg"
echo "Removed. Your config at ~/.config/bill-pay-dashboard was left in place."
