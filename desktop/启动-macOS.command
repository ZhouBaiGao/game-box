#!/bin/bash
DIR="$(cd "$(dirname "$0")" && pwd)"
F="file://$DIR/game-box.html"
open -na "Google Chrome" --args --app="$F" 2>/dev/null || \
open -na "Microsoft Edge" --args --app="$F" 2>/dev/null || \
open -a Safari "$F" 2>/dev/null || open "$DIR/game-box.html"
