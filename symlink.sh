#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <VSCodium User directory>"
    exit 1
fi

src="$1"
repo="$(pwd)"

[ ! -e backup ] || { echo "Error: backup already exists"; exit 1; }

mkdir backup

mv "$src/settings.json" backup/
mv "$src/keybindings.json" backup/

ln -s "$repo/settings.json" "$src/settings.json"
ln -s "$repo/keybindings.json" "$src/keybindings.json"

echo "Done."
