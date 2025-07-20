# ============================================================================
# ZSH Configuration
# ============================================================================

# ----------------------------------------------------------------------------
# Environment Variables
# ----------------------------------------------------------------------------

# Path additions
export PATH="$PATH:/Users/ngl/.local/bin"  # pipx binaries

# API Keys (stored securely in macOS keychain)
export OPENAI_API_KEY=$(security find-generic-password -a "$(whoami)" -s "openai-api-key" -w 2>/dev/null)
export ANTHROPIC_API_KEY=$(security find-generic-password -a "$(whoami)" -s "anthropic-api-key" -w 2>/dev/null)
export GOOGLE_API_KEY=$(security find-generic-password -a "$(whoami)" -s "google-api-key" -w 2>/dev/null)
export XAI_API_KEY=$(security find-generic-password -a "$(whoami)" -s "xai-api-key" -w 2>/dev/null)

# Default editor
export EDITOR="vim"
export VISUAL="$EDITOR"

# ----------------------------------------------------------------------------
# ZSH Options
# ----------------------------------------------------------------------------

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY          # Share history between sessions
setopt HIST_IGNORE_DUPS       # Don't record duplicate commands
setopt HIST_REDUCE_BLANKS     # Remove unnecessary blanks
setopt HIST_VERIFY            # Show command before executing from history

# Directory navigation
setopt AUTO_CD                # cd by typing directory name
setopt AUTO_PUSHD             # Push directories onto stack
setopt PUSHD_IGNORE_DUPS      # Don't push duplicates
setopt PUSHD_SILENT           # Don't print directory stack

# Completion
setopt COMPLETE_IN_WORD       # Complete from cursor position
setopt AUTO_MENU              # Show completion menu on tab

# ----------------------------------------------------------------------------
# Completion System
# ----------------------------------------------------------------------------

fpath+=~/.zfunc
autoload -Uz compinit && compinit

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Colorful completion
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# ----------------------------------------------------------------------------
# Aliases - General
# ----------------------------------------------------------------------------

# Better ls
alias ls='ls --color=auto'
alias ll='ls -lh'
alias la='ls -lah'
alias l='ls -CF'

# Safety nets
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# Shortcuts
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'

# Better defaults
alias grep='grep -n --color=auto'
alias mkdir='mkdir -pv'
alias df='df -h'
alias du='du -h'
alias free='free -h'

# Quick edits
alias zshrc='${EDITOR:-vim} ~/.zshrc'
alias reload='source ~/.zshrc && echo "Reloaded ~/.zshrc"'

# ----------------------------------------------------------------------------
# Aliases - macOS Specific
# ----------------------------------------------------------------------------

# Show/hide hidden files in Finder
alias showfiles='defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder'
alias hidefiles='defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder'

# Flush DNS cache
alias flushdns='sudo dscacheutil -flushcache && sudo killall -HUP mDNSResponder'

# Quick Look from terminal
alias ql='qlmanage -p 2>/dev/null'

# ----------------------------------------------------------------------------
# Aliases - Development
# ----------------------------------------------------------------------------

# Git shortcuts
alias g='git'
alias gs='git status'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline --graph --decorate'
alias gla='git log --oneline --graph --decorate --all'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gpu='git pull'
alias gco='git checkout'
alias gb='git branch'

# Python
alias py='python3'
alias pip='pip3'
alias venv='python3 -m venv'
alias activate='source venv/bin/activate'

# Application shortcuts
alias claude='/Users/ngl/.claude/local/claude'

# ----------------------------------------------------------------------------
# Functions
# ----------------------------------------------------------------------------

# Create directory and cd into it
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Extract various archive formats
extract() {
    if [ -f "$1" ]; then
        case "$1" in
            *.tar.bz2) tar xjf "$1" ;;
            *.tar.gz) tar xzf "$1" ;;
            *.bz2) bunzip2 "$1" ;;
            *.rar) unrar e "$1" ;;
            *.gz) gunzip "$1" ;;
            *.tar) tar xf "$1" ;;
            *.tbz2) tar xjf "$1" ;;
            *.tgz) tar xzf "$1" ;;
            *.zip) unzip "$1" ;;
            *.Z) uncompress "$1" ;;
            *.7z) 7z x "$1" ;;
            *) echo "'$1' cannot be extracted" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}

# Find files by name
findfile() {
    find . -iname "*$1*" 2>/dev/null
}

# Find text in files
findtext() {
    grep -r "$1" . 2>/dev/null
}

# Quick backup of a file
backup() {
    cp "$1" "$1.backup-$(date +%Y%m%d-%H%M%S)"
}

# Show PATH entries, one per line
path() {
    echo $PATH | tr ':' '\n'
}

# Quick notes
note() {
    local note_file="$HOME/notes.md"
    if [ $# -eq 0 ]; then
        ${EDITOR:-vim} "$note_file"
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" >> "$note_file"
        echo "Note added to $note_file"
    fi
}

# Weather
weather() {
    curl -s "wttr.in/${1:-}" | head -n 17
}

# ----------------------------------------------------------------------------
# Prompt & Theme
# ----------------------------------------------------------------------------

eval "$(starship init zsh)"