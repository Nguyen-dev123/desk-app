#!/bin/zsh
set -e

PROJECT_DIR="${0:A:h}"
FLUTTER="$HOME/develop/flutter/bin/flutter"
DART="$HOME/develop/flutter/bin/dart"

cd "$PROJECT_DIR"

if [[ ! -x "$FLUTTER" ]]; then
  echo "Flutter was not found at $FLUTTER"
  echo "Install Flutter first, then run this file again."
  read -k 1 "?Press any key to close..."
  exit 1
fi

echo "Building Excel to CMT Tool..."
"$FLUTTER" build web

echo "Opening desktop-like app window..."
"$DART" run tool/serve_desktop_like.dart
