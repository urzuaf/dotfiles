#!/usr/bin/env bash
set -e

echo "🚀 Starting workstation kickstart for macOS..."

# Ensure Homebrew is available on macOS
if ! command -v brew >/dev/null 2>&1; then
    echo "📦 Homebrew not found. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Configure Homebrew environment for the current shell session
    if [[ -f "/opt/homebrew/bin/brew" ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [[ -f "/usr/local/bin/brew" ]]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi
else
    echo "✓ Homebrew is already installed"
fi

# Required command line tools
CLI_TOOLS=(
    git
    neovim
    tmux
    fzf
    ripgrep
    fd
    zk
)

echo ""
echo "🔍 Checking CLI tools..."
for tool in "${CLI_TOOLS[@]}"; do
    if brew list "$tool" >/dev/null 2>&1 || command -v "$tool" >/dev/null 2>&1; then
        echo "  ✓ $tool is already installed"
    else
        echo "  ⬇ Installing $tool..."
        brew install "$tool"
    fi
done

# Required terminal emulator and fonts
CASKS=(
    kitty
    font-caskaydia-cove-nerd-font
)

echo ""
echo "🎨 Checking casks and fonts..."
for cask in "${CASKS[@]}"; do
    if brew list --cask "$cask" >/dev/null 2>&1; then
        echo "  ✓ $cask is already installed"
    else
        echo "  ⬇ Installing $cask..."
        brew install --cask "$cask"
    fi
done

# Execute symlink installation script
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -f "$DOTFILES_DIR/install.sh" ]]; then
    echo ""
    bash "$DOTFILES_DIR/install.sh"
fi

echo ""
echo "✨ Kickstart complete! Your macOS environment is fully set up."
