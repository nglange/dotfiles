## shortcuts
alias ll='ls --color -l -h'
alias la='ls --color -a -h'
alias grep="grep -n --color"

alias claude="/Users/ngl/.claude/local/claude"
# alias pidgin='/Users/ngl/code/pidgin/pidgin-wrapper.sh'

eval "$(starship init zsh)"

fpath+=~/.zfunc
autoload -Uz compinit && compinit


# Created by `pipx` on 2025-05-21 19:49:01
export PATH="$PATH:/Users/ngl/.local/bin"

export OPENAI_API_KEY=$(security find-generic-password -a "$(whoami)" -s "openai-api-key" -w 2>/dev/null)
export ANTHROPIC_API_KEY=$(security find-generic-password -a "$(whoami)" -s "anthropic-api-key" -w 2>/dev/null)
export GOOGLE_API_KEY=$(security find-generic-password -a "$(whoami)" -s "google-api-key" -w 2>/dev/null)
export XAI_API_KEY=$(security find-generic-password -a "$(whoami)" -s "xai-api-key" -w 2>/dev/null)