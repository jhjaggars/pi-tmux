#!/usr/bin/env bash
#
# Install pi-tmux: tmux customizations for pi agent workflows
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONF_FILE="$SCRIPT_DIR/pi-tmux.conf"
BIN_DIR="${HOME}/.local/bin"
TMUX_CONF="${HOME}/.tmux.conf"

echo "pi-tmux installer"
echo "─────────────────"

# 1. Install helper scripts to ~/.local/bin
echo ""
echo "Installing helper scripts to $BIN_DIR ..."
mkdir -p "$BIN_DIR"
cp "$SCRIPT_DIR/bin/tmux-worktree-open" "$BIN_DIR/"
cp "$SCRIPT_DIR/bin/tmux-workspace-open" "$BIN_DIR/"
chmod +x "$BIN_DIR/tmux-worktree-open" "$BIN_DIR/tmux-workspace-open"
echo "  ✓ tmux-worktree-open"
echo "  ✓ tmux-workspace-open"

# Check PATH
if ! echo "$PATH" | tr ':' '\n' | grep -qx "$BIN_DIR"; then
  echo ""
  echo "  ⚠  $BIN_DIR is not in your PATH."
  echo "     Add to your shell rc:  export PATH=\"\$HOME/.local/bin:\$PATH\""
fi

# 2. Source pi-tmux.conf from .tmux.conf
echo ""
SOURCE_LINE="source-file $CONF_FILE"
if [ -f "$TMUX_CONF" ] && grep -qF "$SOURCE_LINE" "$TMUX_CONF" 2>/dev/null; then
  echo "tmux.conf already sources pi-tmux.conf ✓"
else
  echo "Adding source line to $TMUX_CONF ..."
  echo "" >> "$TMUX_CONF"
  echo "# pi-tmux: agent workflow customizations" >> "$TMUX_CONF"
  echo "$SOURCE_LINE" >> "$TMUX_CONF"
  echo "  ✓ Added: $SOURCE_LINE"
fi

# 3. Reload if tmux is running
echo ""
if tmux info &>/dev/null 2>&1; then
  tmux source-file "$TMUX_CONF" 2>/dev/null && echo "Reloaded tmux config ✓" || echo "Run: tmux source-file ~/.tmux.conf"
else
  echo "Start tmux to use the new config."
fi

echo ""
echo "Done! Keybindings:"
echo "  prefix-w   worktree picker (fzf → branch → pi workspace)"
echo "  prefix-W   workspace picker (fzf → directory → pi workspace)"
echo "  prefix-s   session switcher with pi status indicators"
