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
export CARGO_REGISTRY_TOKEN=$(security find-generic-password -a "$(whoami)" -s "cargo-api-key" -w 2>/dev/null) 

# Default editor
export EDITOR="hx"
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

# Enable prompt substitution
setopt PROMPT_SUBST

# Nerd Font Icons
local ICON_GIT=$'\ue0a0'
local ICON_PYTHON=$'\ue73c'
local ICON_HOME=$'\uf015'
local ICON_FOLDER=$'\uf07b'
local ICON_DOWNLOAD=$'\uf019'
local ICON_DESKTOP=$'\uf108'
local ICON_CODE=$'\uf121'
local ICON_CONFIG=$'\uf013'
local ICON_NODE=$'\ue718'
local ICON_RUST=$'\ue7a8'
local ICON_GO=$'\ue626'
local ICON_RUBY=$'\ue21e'
local ICON_SSH=$'\uf489'
local ICON_CLOCK=$'\u23f1'

# Load vcs_info for git integration
autoload -Uz vcs_info
autoload -Uz add-zsh-hook

# Configure vcs_info for git
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' stagedstr ' %F{150}✓%f'
zstyle ':vcs_info:*' unstagedstr ' %F{167}✗%f'
zstyle ':vcs_info:git:*' formats " %F{139}${ICON_GIT} %b%f%c%u"
zstyle ':vcs_info:git:*' actionformats " %F{139}${ICON_GIT} %b%f|%F{167}%a%f%c%u"

# Hook vcs_info to precmd
add-zsh-hook precmd vcs_info

# ----------------------------------------------------------------------------
# Command execution time tracking
# ----------------------------------------------------------------------------

# Start time tracking
function preexec() {
    timer=${timer:-$SECONDS}
}

# Calculate and format execution time
function precmd() {
    if [ $timer ]; then
        elapsed=$(($SECONDS - $timer))
        unset timer
        
        if [ $elapsed -gt 3 ]; then  # Show if > 3 seconds
            local human=""
            local days=$((elapsed / 86400))
            local hours=$(( (elapsed % 86400) / 3600 ))
            local mins=$(( (elapsed % 3600) / 60 ))
            local secs=$((elapsed % 60))
            
            if [ $days -gt 0 ]; then
                human="${days}d ${hours}h ${mins}m"
            elif [ $hours -gt 0 ]; then
                human="${hours}h ${mins}m ${secs}s"
            elif [ $mins -gt 0 ]; then
                human="${mins}m ${secs}s"
            else
                human="${secs}s"
            fi
            
            RPS1="%F{241}${ICON_CLOCK} ${human}%f"
        else
            RPS1=""
        fi
    fi
}

# ----------------------------------------------------------------------------
# Directory display with smart replacements
# ----------------------------------------------------------------------------

function prompt_dir() {
    local current_dir="${PWD/#$HOME/~}"
    
    # Special directory replacements with Nerd Font icons
    case "$current_dir" in
        "~") echo "${ICON_HOME} ~" ;;
        "~/dotfiles"*) echo "${ICON_FOLDER} ${current_dir#~/dotfiles}" ;;
        "~/Documents"*) echo "${ICON_FOLDER} ${current_dir#~/Documents}" ;;
        "~/Downloads"*) echo "${ICON_DOWNLOAD} ${current_dir#~/Downloads}" ;;
        "~/Desktop"*) echo "${ICON_DESKTOP} ${current_dir#~/Desktop}" ;;
        "~/Projects"*) echo "${ICON_CODE} ${current_dir#~/Projects}" ;;
        "~/Code"*) echo "${ICON_CODE} ${current_dir#~/Code}" ;;
        "~/.config"*) echo "${ICON_CONFIG} ${current_dir#~/.config}" ;;
        *)
            # Truncate long paths
            if [ ${#current_dir} -gt 40 ]; then
                echo "…${current_dir:(-38)}"
            else
                echo "$current_dir"
            fi
            ;;
    esac
}

# ----------------------------------------------------------------------------
# Python virtualenv detection
# ----------------------------------------------------------------------------

function virtualenv_info() {
    [ $VIRTUAL_ENV ] && echo " %F{222}${ICON_PYTHON} ${VIRTUAL_ENV:t}%f"
}

# ----------------------------------------------------------------------------
# Language version detection
# ----------------------------------------------------------------------------

function language_versions() {
    local versions=""
    
    # Python (not in venv)
    if [[ -z $VIRTUAL_ENV ]] && command -v python3 &>/dev/null; then
        if [[ -f "pyproject.toml" || -f "setup.py" || -f "requirements.txt" || -f ".python-version" ]] || (setopt nullglob; local py_files=(*.py); [[ ${#py_files[@]} -gt 0 ]]); then
            local py_version=$(python3 --version 2>&1 | awk '{print $2}')
            versions+=" %F{222}${ICON_PYTHON} ${py_version}%f"
        fi
    fi
    
    # Node.js
    if command -v node &>/dev/null && [[ -f "package.json" ]]; then
        local node_version=$(node --version | sed 's/v//')
        versions+=" %F{150}${ICON_NODE} ${node_version}%f"
    fi
    
    # Rust
    if command -v rustc &>/dev/null && [[ -f "Cargo.toml" ]]; then
        local rust_version=$(rustc --version | awk '{print $2}')
        versions+=" %F{173}${ICON_RUST} ${rust_version}%f"
    fi
    
    # Go
    if command -v go &>/dev/null && [[ -f "go.mod" ]]; then
        local go_version=$(go version | awk '{print $3}' | sed 's/go//')
        versions+=" %F{109}${ICON_GO} ${go_version}%f"
    fi
    
    # Ruby
    if command -v ruby &>/dev/null && [[ -f "Gemfile" ]]; then
        local ruby_version=$(ruby --version | awk '{print $2}')
        versions+=" %F{167}${ICON_RUBY} ${ruby_version}%f"
    fi
    
    echo "$versions"
}

# ----------------------------------------------------------------------------
# SSH detection
# ----------------------------------------------------------------------------

function ssh_info() {
    [[ -n "$SSH_CLIENT" || -n "$SSH_TTY" ]] && echo "%F{blue}${ICON_SSH} %f"
}

# ----------------------------------------------------------------------------
# Main prompt
# ----------------------------------------------------------------------------

# Nord Color Palette
# Polar Night (grays): 0-3
# Snow Storm (whites): 4-6  
# Frost (blues/cyans): 7-10
# Aurora (colors): 11-15

local user_color='%F{109}'     # Nord 9 - Bright blue
local at_color='%F{241}'       # Nord 3 - Muted gray
local host_color='%F{139}'     # Nord 15 - Purple
local dir_color='%F{109}'      # Nord 8 - Teal/cyan
local prompt_color='%F{167}'   # Nord 11 - Red for error

# Build the prompt
PROMPT='
$(ssh_info)${user_color}%n${at_color}@${host_color}%m%f ${dir_color}$(prompt_dir)%f${vcs_info_msg_0_}$(virtualenv_info)$(language_versions)
%(?.%F{150}.${prompt_color})❯%f '

alias claude="/Users/ngl/.claude/local/claude"
