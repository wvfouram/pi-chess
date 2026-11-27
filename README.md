# pi-chess

Chess Gauntlet as a real desktop app for the Raspberry Pi (built for the Pi 5). It opens in its own window with the Windows 11 dark title bar, like the other Pi apps, and needs no web browser.

![Chess Gauntlet](screenshots/home.png)

## Features

- **24 computer opponents**, each with their own style and things to say, and **6 difficulty levels**
- **Computer vs Computer**: pick a style for each side and watch
- Drag or click to move, legal-move dots, hints, undo, flip board, move list
- Runs as its own window with no web browser needed (it uses the WebKitGTK engine)
- Online play works when the game is opened from your Chess Gauntlet server

![opponents](screenshots/opponents.png)

## Install

In a terminal on the Pi (as your normal user, not with sudo):

```
git clone https://github.com/wvfouram/pi-chess.git && bash pi-chess/install.sh
```

Then open **Chess Gauntlet** from the menu (Games), or run `pi-chess`.

To update later:

```
cd ~/pi-chess && git pull && bash install.sh
```

## Uninstall

```
bash pi-chess/uninstall.sh
```

## License

MIT
