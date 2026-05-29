#!/bin/bash
ws=$(/opt/homebrew/bin/aerospace list-workspaces --all | /opt/homebrew/bin/choose -m)
[ -n "$ws" ] && /opt/homebrew/bin/aerospace workspace "$ws"
