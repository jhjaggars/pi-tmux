# pi-tmux

Tmux customizations for [pi](https://github.com/earendil-works/pi-mono) agent workflows — session management, worktree integration, and a status bar that shows what your agents are doing.

## What's Included

### Status Bar (Catppuccin Mocha)

A clean status bar with session name, window tabs with bell indicators (🔔 when an agent finishes), pane titles, and time/date.

### Keybindings

| Binding | Description |
|---------|-------------|
| `prefix-w` | **Worktree picker** — fzf branch list → creates/reuses a git worktree under `~/.worktrees/` → opens a pi workspace |
| `prefix-W` | **Workspace picker** — fzf directory browser → creates/reuses a pi session |
| `prefix-s` | **Session switcher** with pi status: `●` idle (green), `◆` working (yellow), `○` no status (gray) |

### Helper Scripts

- **`tmux-worktree-open`** — Branch → worktree → pi workspace in one step. Marks branches that already have worktrees with `●`. Creates worktrees under `~/.worktrees/<repo>/<branch>`.
- **`tmux-workspace-open`** — Directory → pi workspace. Marks directories that already have tmux sessions. Previews directory contents in the picker.

### Other

- Pane border titles (shows agent/pane names above each pane)
- Bell propagation across windows (agents can signal when they finish)

## Requirements

- tmux 3.2+
- [fzf](https://github.com/junegunn/fzf)
- [fd](https://github.com/sharkdp/fd) (optional, falls back to `find`)
- [pi](https://github.com/earendil-works/pi-mono)

## Install

```bash
git clone <this-repo> ~/pi-tmux
cd ~/pi-tmux
./install.sh
```

This will:
1. Copy helper scripts to `~/.local/bin/`
2. Add a `source-file` line to your `~/.tmux.conf`
3. Reload tmux if it's running

### Manual Install

```bash
# Copy scripts
cp bin/tmux-worktree-open bin/tmux-workspace-open ~/.local/bin/

# Add to ~/.tmux.conf
echo 'source-file /path/to/pi-tmux.conf' >> ~/.tmux.conf

# Reload
tmux source-file ~/.tmux.conf
```

## Customization

Edit `pi-tmux.conf` directly — it's well-commented. The color scheme uses [Catppuccin Mocha](https://github.com/catppuccin/catppuccin) palette tokens (`#1e1e2e`, `#89b4fa`, etc.) which you can swap for your preferred theme.

## Screenshot

```
┌─────────────────────────────────────────────────────────────┐
│  scratch  1:pi 🔔 2:agent                                  │
├─ main-agent ────────────────────────────────────────────────┤
│ > working on the feature...                                 │
│                                                             │
├─ test-runner ───────────────────────────────────────────────┤
│ All tests passed ✓                                          │
│                                                             │
│                        pane_title  14:32 │ Wed Jul 09       │
└─────────────────────────────────────────────────────────────┘
```
