#!/usr/bin/env bash

# Dotfiles installation script

set -e

echo "Installing dotfiles..."

# Check if stow is installed
if ! command -v stow &> /dev/null; then
    echo "GNU Stow is not installed. Please install it first:"
    echo "  brew install stow"
    exit 1
fi

# Backup existing dotfiles
echo "Backing up existing dotfiles..."
for file in ~/.zshrc ~/.zprofile ~/.gitconfig ~/.config/starship.toml; do
    if [ -f "$file" ] && [ ! -L "$file" ]; then
        echo "Backing up $file to $file.backup"
        mv "$file" "$file.backup"
    fi
done

# Ensure .config directory exists
mkdir -p ~/.config

# Stow packages
echo "Creating symlinks..."
stow -v zsh
stow -v git
stow -v -t ~/.config config

echo "Dotfiles installed successfully!"
echo "Please restart your terminal or run 'source ~/.zshrc' to apply changes."