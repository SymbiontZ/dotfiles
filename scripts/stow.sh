#!/usr/bin/env bash

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$DOTFILES"

PACKAGES=(git hypr kitty mise portals ranger starship zsh waybar bin mako)

if [ "${1:-}" = "-n" ]; then
    stow -nv -R -t "$HOME" "${PACKAGES[@]}" #preview stow changes
else
    stow -v -R -t "$HOME" "${PACKAGES[@]}"
fi
