#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🔗 Configurando enlaces simbólicos desde $DOTFILES_DIR..."

mkdir -p "$HOME/.config"
mkdir -p "$HOME/.local/bin"

# Remove existing target before creating symlink to avoid nested links
link_path() {
  local src="$1"
  local dest="$2"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    rm -rf "$dest"
  fi
  ln -s "$src" "$dest"
  echo "  ✓ $dest -> $src"
}

# Preserve existing non-symlink .zshrc as .zshrc.local before linking
if [ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
  if [ ! -f "$HOME/.zshrc.local" ]; then
    mv "$HOME/.zshrc" "$HOME/.zshrc.local"
    echo "  ↪ Existing ~/.zshrc moved to ~/.zshrc.local"
  else
    mv "$HOME/.zshrc" "$HOME/.zshrc.bak"
    echo "  ↪ Existing ~/.zshrc backed up to ~/.zshrc.bak"
  fi
fi

# Application configurations
link_path "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
link_path "$DOTFILES_DIR/kitty" "$HOME/.config/kitty"
link_path "$DOTFILES_DIR/tmux/tmux.conf" "$HOME/.tmux.conf"
link_path "$DOTFILES_DIR/zsh/zshrc" "$HOME/.zshrc"
link_path "$DOTFILES_DIR/zk" "$HOME/.config/zk"

# Custom scripts and binaries
chmod +x "$DOTFILES_DIR/bin/tmux-sessionizer"
link_path "$DOTFILES_DIR/bin/tmux-sessionizer" "$HOME/.local/bin/tmux-sessionizer"
chmod +x "$DOTFILES_DIR/bin/tmux-session-picker"
link_path "$DOTFILES_DIR/bin/tmux-session-picker" "$HOME/.local/bin/tmux-session-picker"
chmod +x "$DOTFILES_DIR/bin/zk-daily"
link_path "$DOTFILES_DIR/bin/zk-daily" "$HOME/.local/bin/zk-daily"
chmod +x "$DOTFILES_DIR/bin/theme-switch"
link_path "$DOTFILES_DIR/bin/theme-switch" "$HOME/.local/bin/theme-switch"
chmod +x "$DOTFILES_DIR/bin/tmux-scratch"
link_path "$DOTFILES_DIR/bin/tmux-scratch" "$HOME/.local/bin/tmux-scratch"

# Initialize default theme if none is configured yet
if [ ! -f "$HOME/.config/current-theme/name" ]; then
  "$HOME/.local/bin/theme-switch" vscode-dark
fi

echo ""
echo "Reload:"
echo "  zsh:   source ~/.zshrc"
echo "  tmux:  tmux source-file ~/.tmux.conf"
echo "  kitty: Ctrl+Cmd+, (or: pkill -USR1 kitty)"
