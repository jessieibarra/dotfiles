# ---- zsh completion system (required for compdef)
autoload -Uz compinit
compinit

HISTFILE=~/.zsh_history
HISTSIZE=200000
SAVEHIST=200000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS

# enable colors
alias ls='ls -G'

alias vim="nvim"
alias lr="ls -lrt"
alias ll="ls -l"
alias la="ls -lart"
alias ipaste='pngpaste'

eval "$(pyenv init --path)"
eval "$(pyenv init -)"

eval "$(uv generate-shell-completion zsh)"

# Zoxide
eval "$(zoxide init zsh)"
export PATH="$HOME/.local/bin:$PATH"

# Starship
eval "$(starship init zsh)"

# zsh-autosuggestion
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
# Accept suggestion with Ctrl+Space (keeps Tab clean)
bindkey '^@' autosuggest-accept



[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export PATH="$HOME/go/bin:$PATH"

# === LangSmith Claude Code gateway config (managed) ===
source "/Users/jeibar/.config/lc_internal/gateway_env"
# === end LangSmith managed block ===
