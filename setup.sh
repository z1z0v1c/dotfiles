#!/bin/bash

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Setting up dotfiles..."

# Detect package manager
if command -v apt-get >/dev/null 2>&1; then
    INSTALL_CMD="apt-get"
elif command -v dnf >/dev/null 2>&1; then
    INSTALL_CMD="dnf"
fi

# Install Oh My Bash
if [ ! -f "$HOME/.oh-my-bash/oh-my-bash.sh" ]; then
    echo "Installing Oh My Bash..."
    git clone https://github.com/ohmybash/oh-my-bash.git \
        "$HOME/.oh-my-bash"
fi

# Install Gruvbox for Vim
if [ ! -d "$HOME/.vim/pack/plugins/start/gruvbox" ]; then
    echo "Installing Gruvbox..."
    mkdir -p "$HOME/.vim/pack/plugins/start"

    git clone https://github.com/morhetz/gruvbox.git \
        "$HOME/.vim/pack/plugins/start/gruvbox"
fi

# Create configuration directory
mkdir -p "$HOME/.config"

# Symlink function
link_file() {
    local source="$1"
    local target="$2"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
        echo "Backing up $target"
        mv "$target" "$target.backup"
    fi

    ln -sfn "$source" "$target"
}

# Symlink dotfiles
link_file "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc"
link_file "$DOTFILES_DIR/.vimrc" "$HOME/.vimrc"
link_file "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"

echo "Dotfiles setup complete!"

