#!/bin/bash
# Removes Chess Gauntlet.
SRC="$(cd "$(dirname "$0")" && pwd)"
if [ "$(id -u)" = "0" ]; then
  echo "Run this as your normal user (not with sudo)."
  exit 1
fi

sudo rm -rf /opt/pi-chess /usr/local/bin/pi-chess /usr/share/applications/pi-chess.desktop \
  /usr/share/icons/hicolor/scalable/apps/pi-chess.svg
sudo update-desktop-database -q /usr/share/applications 2>/dev/null || true
echo "Chess Gauntlet removed. Your settings are still in ~/.config/pi-chess (delete that folder to remove them)."
