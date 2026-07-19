# tmux cheat sheet

Prefix is `C-a` (not the default `C-b`).

## Sessions

| Keys | Action |
|---|---|
| `prefix s` | Session picker (`choose-tree`) in a zoomed popup |
| `prefix I` | Install plugins via TPM |
| `prefix U` | Update plugins via TPM |

Every new interactive shell auto-attaches to a tmux session named `main`
(see the block at the bottom of `.zshrc`) — except inside Zed's or
JetBrains' integrated terminals, which are left alone.

## Windows

| Keys | Action |
|---|---|
| `prefix <` | Swap current window left (repeatable) |
| `prefix >` | Swap current window right (repeatable) |
| `prefix ^` | Jump to last window |

## Panes

| Keys | Action |
|---|---|
| `prefix /` | Split horizontally, inherit cwd |
| `prefix -` | Split vertically, inherit cwd |
| `prefix h/j/k/l` | Move to pane left/down/up/right (repeatable) |
| `prefix H/J/K/L` | Resize pane left/down/up/right (repeatable) |
| Mouse | Click to select/resize panes |

## Copy mode (vi keys)

| Keys | Action |
|---|---|
| `prefix [` | Enter copy mode |
| `v` | Start selection |
| `y` | Copy selection to macOS clipboard (`pbcopy`) and exit |

## Popups

| Keys | Action |
|---|---|
| `prefix g` | Floating scratch shell (session `scratch`), doesn't disturb your layout |
| `prefix D` | "Dev layout": splits the window into your current pane + a side pane running `claude` |
| `prefix \` | tmux-menus context menu |

## Misc

| Keys | Action |
|---|---|
| `prefix r` | Reload `~/.tmux.conf` |

## Plugins (via TPM)

- `tmux-plugins/tmux-sensible` — sane defaults
- `mattdavis90/base16-tmux` — themed status bar (`@tinted-color base16-default-dark`)
- `jaclu/tmux-menus` — context menus (`prefix \`)
- `tmux-plugins/tmux-resurrect` + `tmux-plugins/tmux-continuum` — persist and
  auto-restore sessions across reboots/iTerm restarts
