#!/bin/bash
set -e

echo "Installing AeroSpace config..."

cp .aerospace.toml ~/.aerospace.toml

mkdir -p ~/.aerospace
cp move.sh ~/.aerospace/move.sh
cp switch.sh ~/.aerospace/switch.sh
cp rename.sh ~/.aerospace/rename.sh
chmod +x ~/.aerospace/move.sh ~/.aerospace/switch.sh ~/.aerospace/rename.sh

echo "Done. Reload AeroSpace with alt-shift-; then esc."
