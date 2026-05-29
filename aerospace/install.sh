#!/bin/bash
set -e

echo "Installing AeroSpace config..."

cp .aerospace.toml ~/.aerospace.toml

mkdir -p ~/.aerospace
cp move.sh ~/.aerospace/move.sh
cp switch.sh ~/.aerospace/switch.sh
chmod +x ~/.aerospace/move.sh ~/.aerospace/switch.sh

echo "Done. Reload AeroSpace with alt-shift-; then esc."
