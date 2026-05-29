#!/bin/bash
current=$(/opt/homebrew/bin/aerospace list-workspaces --focused)

new_name=$(/opt/homebrew/bin/aerospace list-workspaces --all | /opt/homebrew/bin/choose -m -q "$current")

[ -z "$new_name" ] && exit 0
[ "$new_name" = "$current" ] && exit 0

/opt/homebrew/bin/aerospace list-windows --workspace "$current" --format '%{window-id}' | while read -r win_id; do
  /opt/homebrew/bin/aerospace move-node-to-workspace --window-id "$win_id" "$new_name"
done

/opt/homebrew/bin/aerospace workspace "$new_name"
