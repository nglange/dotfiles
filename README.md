# Dotfiles

My personal dotfiles managed with GNU Stow.

## Structure

Each top-level directory represents a "package" that can be symlinked to your home directory:

```
dotfiles/
├── zsh/          # Shell configuration
├── git/          # Git configuration
├── vim/          # Vim/Neovim configuration
├── tmux/         # Tmux configuration
└── config/       # .config directory items
```

## Installation

1. Install GNU Stow:
   ```bash
   brew install stow
   ```

2. Clone this repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```

3. Install dotfiles:
   ```bash
   stow zsh git config  # Or use individual packages
   ```

## Usage

- `stow <package>` - Create symlinks for a package
- `stow -D <package>` - Remove symlinks for a package
- `stow -R <package>` - Restow (remove then recreate) symlinks

## Adding New Dotfiles

1. Create a new directory for the package
2. Mirror the home directory structure inside it
3. Run `stow <package>` to create symlinks