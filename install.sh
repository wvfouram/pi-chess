#!/bin/bash
# Installer for Chess Gauntlet (Windows 11 style) on Raspberry Pi
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
if [ "$(id -u)" = "0" ]; then
  echo "Run this as your normal user (not with sudo). It will ask for sudo when needed."
  exit 1
fi

echo "==> Installing packages"
sudo apt-get update || echo "   (apt update had errors, continuing)"
if ! sudo apt-get install -y python3-gi python3-gi-cairo gir1.2-gtk-3.0 gir1.2-webkit2-4.1 xdg-utils; then
  for p in python3-gi python3-gi-cairo gir1.2-gtk-3.0 gir1.2-webkit2-4.1 xdg-utils; do
    sudo apt-get install -y "$p" || echo "   (could not install $p)"
  done
fi
sudo apt-get install -y fonts-open-sans || echo "   (Open Sans font not available, using system font)"
for p in ; do
  sudo apt-get install -y "$p" || echo "   ($p not available, skipping)"
done

echo "==> Installing app"
sudo install -d /opt/pi-chess
sudo install -m 644 "$SRC/pi_chess.py" /opt/pi-chess/pi_chess.py
printf '#!/bin/sh\nexec /usr/bin/python3 /opt/pi-chess/pi_chess.py "$@"\n' | sudo tee /usr/local/bin/pi-chess >/dev/null
sudo chmod 755 /usr/local/bin/pi-chess

echo "==> Adding menu entry and icon"
sudo install -D -m 644 "$SRC/pi-chess.svg" /usr/share/icons/hicolor/scalable/apps/pi-chess.svg
sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor >/dev/null 2>&1 || true
sudo tee /usr/share/applications/pi-chess.desktop >/dev/null <<'DESK'
[Desktop Entry]
Type=Application
Name=Chess Gauntlet
GenericName=Chess
Comment=Chess against 24 computer opponents
Exec=pi-chess 
Icon=pi-chess
Terminal=false
Categories=Game;BoardGame;GTK;
StartupWMClass=pi-chess
StartupNotify=true
DESK
sudo update-desktop-database -q /usr/share/applications 2>/dev/null || true
sudo install -m 644 "$SRC/chess.html" /opt/pi-chess/chess.html

echo
echo "Done. Open Chess Gauntlet from the menu or run: pi-chess"
