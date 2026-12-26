#!/bin/bash

# Exit on error
set -eu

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

# Install vim-plug
echo "Installing vim-plug..."

mkdir -p "$HOME/.vim/autoload"

if [[ ! -f "$HOME/.vim/autoload/plug.vim" ]]; then
    curl -fLo "$HOME/.vim/autoload/plug.vim" --create-dirs \
        https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi


# Install Vim plugins
VIM_PLUGIN_DIR="$HOME/.vim/pack/plugins/start"

mkdir -p "$VIM_PLUGIN_DIR"

install_plugin() {
    local repo="$1"
    local name="$2"

    if [ ! -d "$VIM_PLUGIN_DIR/$name" ]; then
        echo "Installing $name..."
        git clone "$repo" "$VIM_PLUGIN_DIR/$name"
    fi
}

install_plugin \
    https://github.com/morhetz/gruvbox.git \
    gruvbox

install_plugin \
    https://github.com/preservim/nerdtree.git \
    nerdtree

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

