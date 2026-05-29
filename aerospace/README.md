# AeroSpace Config

Configuration for [AeroSpace](https://nikitabobko.github.io/AeroSpace/), a tiling window manager for macOS.

## Dependencies

- [AeroSpace](https://github.com/nikitabobko/AeroSpace) — install via `brew install --cask aerospace`
- [choose](https://github.com/chipsenkbeil/choose) — fuzzy picker GUI — install via `brew install choose-gui`
- [borders](https://github.com/FelixKratz/JankyBorders) — window borders — install via `brew install FelixKratz/formulae/borders`

## Installation

```bash
cp .aerospace.toml ~/.aerospace.toml
mkdir -p ~/.aerospace
cp move.sh ~/.aerospace/move.sh
cp switch.sh ~/.aerospace/switch.sh
chmod +x ~/.aerospace/move.sh ~/.aerospace/switch.sh
```

## Files

| File | Description |
|------|-------------|
| `.aerospace.toml` | Main AeroSpace configuration |
| `move.sh` | Script to move the focused window to a chosen workspace |
| `switch.sh` | Script to switch to a chosen workspace |
| `rename.sh` | Script to rename the current workspace |

## Interactive Workspace Picker

Three keybindings use `choose` to open a fuzzy-search popup listing all open workspaces. You can either select an existing workspace or type a new name — AeroSpace creates it automatically.

| Keybinding | Action |
|------------|--------|
| `alt-p` | Switch to a workspace |
| `alt-shift-p` | Move the focused window to a workspace |
| `alt-shift-r` | Rename the current workspace |

## Key Bindings Reference

### Layouts
| Keybinding | Action |
|------------|--------|
| `alt-/` | Toggle tiles horizontal/vertical |
| `alt-,` | Toggle accordion horizontal/vertical |
| `alt-shift-space` | Toggle floating/tiling |
| `alt-s` | Vertical accordion layout |
| `alt-shift-enter` | Fullscreen |
| `alt-w` | Close window |

### Focus
| Keybinding | Action |
|------------|--------|
| `alt-h/j/k/l` | Focus left/down/up/right |

### Move
| Keybinding | Action |
|------------|--------|
| `alt-shift-h/j/k/l` | Move window left/down/up/right |

### Workspaces
| Keybinding | Action |
|------------|--------|
| `alt-1` to `alt-0` | Switch to workspace 1–10 |
| `alt-shift-1` to `alt-shift-0` | Move window to workspace 1–10 |
| `alt-p` | Switch to workspace (interactive picker) |
| `alt-shift-p` | Move window to workspace (interactive picker) |
| `alt-shift-r` | Rename current workspace (interactive picker) |
| `alt-tab` | Toggle last workspace |
| `alt-shift-tab` | Move workspace to next monitor |

### Resize
| Keybinding | Action |
|------------|--------|
| `alt--` | Shrink |
| `alt-=` | Grow |
| `alt-shift-=` | Move workspace to next monitor |

### Service Mode (`alt-shift-;`)
| Keybinding | Action |
|------------|--------|
| `esc` | Reload config and exit service mode |
| `r` | Reset layout |
| `f` | Toggle floating/tiling |
| `backspace` | Close all windows but current |
| `alt-shift-h/j/k/l` | Join window with neighbor |
| `up/down` | Volume up/down |
| `shift-down` | Mute |
