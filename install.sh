#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🔗 Configurando enlaces simbólicos desde $DOTFILES_DIR..."

mkdir -p "$HOME/.config"
mkdir -p "$HOME/.local/bin"

# Función robusta: si ya existe una carpeta o archivo físico (ej: creado por Kitty o Neovim),
# lo remueve primero para evitar crear enlaces anidados como ~/.config/kitty/kitty
link_path() {
  local src="$1"
  local dest="$2"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    rm -rf "$dest"
  fi
  ln -s "$src" "$dest"
  echo "  ✓ $dest -> $src"
}

# Configuraciones de aplicaciones
link_path "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
link_path "$DOTFILES_DIR/kitty" "$HOME/.config/kitty"
link_path "$DOTFILES_DIR/tmux/tmux.conf" "$HOME/.tmux.conf"

# Scripts y binarios personalizados
chmod +x "$DOTFILES_DIR/bin/tmux-sessionizer"
link_path "$DOTFILES_DIR/bin/tmux-sessionizer" "$HOME/.local/bin/tmux-sessionizer"

echo ""
echo "🎉 ¡Dotfiles instalados correctamente!"
echo "Dependencias recomendadas en macOS:"
echo "  brew install neovim tmux fzf ripgrep fd"
echo "  brew install --cask kitty font-caskaydia-cove-nerd-font"
