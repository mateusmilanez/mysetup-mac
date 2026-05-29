#!/bin/bash
LOG=/tmp/aerospace-move.log
echo "--- start ---" >> "$LOG"

win_id=$(/opt/homebrew/bin/aerospace list-windows --focused --format '%{window-id}')
echo "win_id: $win_id" >> "$LOG"

ws=$(/opt/homebrew/bin/aerospace list-workspaces --all | /opt/homebrew/bin/choose -m)
echo "ws: $ws" >> "$LOG"

if [ -n "$ws" ]; then
  result=$(/opt/homebrew/bin/aerospace move-node-to-workspace --window-id "$win_id" "$ws" 2>&1)
  echo "result: $result" >> "$LOG"
  echo "exit: $?" >> "$LOG"
fi
