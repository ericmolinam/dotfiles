export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# ========================
# ||  Oh My Zsh config  ||
# ========================

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="agnoster"
ZSH_THEME="eastwood"

zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# ENABLE_CORRECTION="true"

# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
plugins=(git aws zsh-autosuggestions)
source $ZSH/oh-my-zsh.sh

HISTSIZE=50000
SAVEHIST=50000

# ========================
# || User configuration ||
# ========================
# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
alias gp="git pull"
alias gs="git status -sb"
alias gl="git log --oneline -n 20"
alias lgit="lazygit"
alias l="ls -la"
alias ll="ls -lh"
alias k="kubectl"
alias kprod="kubectl --context production-shared"
alias kstg="kubectl --context staging-shared"
alias sofp="sofka --readonly --context production-shared"
alias sofs="sofka --readonly --context staging-shared"
alias awslogin="aws sso login"
alias awake="caffeinate -di"
alias h="helm"
alias tf="terraform"

export AWS_PROFILE=paysites
export EDITOR=nvim
export VISUAL=nvim

# /opt/homebrew/bin must come before /usr/local/bin, where Docker Desktop links its own kubectl.
typeset -U path
path=(
  /opt/homebrew/bin
  "$HOME/.local/bin"
  "$HOME/.magnitude/bin"
  $path
)

eval "$(mise activate zsh)"
eval "$(zoxide init zsh)"
source <(fzf --zsh)
