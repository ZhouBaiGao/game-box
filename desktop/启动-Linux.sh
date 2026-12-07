#!/bin/sh
DIR="$(cd "$(dirname "$0")" && pwd)"
F="file://$DIR/game-box.html"
[ -x "$(command -v google-chrome)" ] && google-chrome --app="$F" && exit 0
[ -x "$(command -v chromium)" ] && chromium --app="$F" && exit 0
[ -x "$(command -v microsoft-edge)" ] && microsoft-edge --app="$F" && exit 0
xdg-open "$DIR/game-box.html" 2>/dev/null || echo "请手动用浏览器打开 game-box.html"
