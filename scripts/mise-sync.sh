#!/usr/bin/env bash
set -euo pipefail

CONFIG="$HOME/.config/mise"
SRC="$CONFIG/config.example.toml"
DEST="$CONFIG/config.toml"

if [ -f "$DEST" ] && ! cmp -s "$SRC" "$DEST"; then
    cp "$DEST" "$DEST.bak"
fi
cp "$SRC" "$DEST"

if [ "${1:-}" = "--dry-run" ]; then
  mise prune --dry-run
  mise ls --missing
  exit 0
fi

mise install
mise prune --yes
