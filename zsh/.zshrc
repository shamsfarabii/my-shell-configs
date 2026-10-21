# (Removed) Powerlevel10k instant prompt block

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Oh My Zsh theme — leave empty so no theme is loaded (Starship provides the prompt)
ZSH_THEME=""

# Set list of themes to pick from when loading at random
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# HYPHEN_INSENSITIVE="true"

# OMZ update options...
# zstyle ':omz:update' mode disabled
# zstyle ':omz:update' mode auto
# zstyle ':omz:update' mode reminder
# zstyle ':omz:update' frequency 13

# Behavior toggles...
# DISABLE_MAGIC_FUNCTIONS="true"
# DISABLE_LS_COLORS="true"
# DISABLE_AUTO_TITLE="true"
# ENABLE_CORRECTION="true"
# COMPLETION_WAITING_DOTS="true"
# DISABLE_UNTRACKED_FILES_DIRTY="true"
# HIST_STAMPS="mm/dd/yyyy"

# ZSH_CUSTOM=/path/to/new-custom-folder

# Plugins (order is fine; highlighting comes after autosuggestions via OMZ)
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# User configuration
# export MANPATH="/usr/local/man:$MANPATH"
# export LANG=en_US.UTF-8
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi
# export ARCHFLAGS="-arch $(uname -m)"

# (Removed) p10k config sourcing
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export ZSH_HIGHLIGHT_HIGHLIGHTERS_DIR=/opt/homebrew/share/zsh-syntax-highlighting/highlighters

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Starship
export STARSHIP_CONFIG="$HOME/.config/starship.toml"
eval "$(starship init zsh)"
export PATH="$HOME/.local/bin:$PATH"

export PATH="$PATH:/Volumes/External/flutter/flutter/bin"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

export PATH="$PATH:$HOME/worldbanc/private/bin"

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=($HOME/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions 

# Welcome screen function
if [[ -o interactive ]] &&
   [[ "${TERM_PROGRAM:-}" == "iTerm.app" ]] &&
   [[ -z "${SSH_CONNECTION:-}" ]] &&
   [[ -z "${FASTFETCH_WELCOME_SHOWN:-}" ]] &&
   (( $+commands[fastfetch] )); then
  export FASTFETCH_WELCOME_SHOWN=1
  clear
  fastfetch
fi


alias gpbase='git pull origin feature-custom-canvas'

alias reload='source ~/.zshrc'

# Android / Java toolchain (openjdk@17 is keg-only, so it must be set explicitly)
export JAVA_HOME=/opt/homebrew/opt/openjdk@17
export ANDROID_HOME="$HOME/Library/Android/sdk"
export PATH="$JAVA_HOME/bin:$ANDROID_HOME/platform-tools:$PATH"

alias fedora='ssh shamsfarabi@192.168.0.112'
alias setjamattime="ssh -t -L 3847:127.0.0.1:3847 shamsfarabi@192.168.0.112 'cd ~/Downloads/salah/salat-time-api && npm run jamaat-ui'"

# opencode
export PATH=$HOME/.opencode/bin:$PATH
