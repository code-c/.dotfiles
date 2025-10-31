# Enable Powerlevel10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
# Homebrew integration 
if [[ -f "/opt/homebrew/bin/brew" ]] then
  # If you're using macOS, you'll want this enabled
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

##---------------------------------------------------------------------##
#         Zinit SETUP               
##---------------------------------------------------------------------##

# Set the directory to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

##---------------------------------------------------------------------##
#                   PLUGINS               
##---------------------------------------------------------------------##
# Define plugin variables
export NVM_COMPLETION=true # enable completions
export NVM_LAZY_LOAD=true # lazy load nvm
export NVM_LAZY_LOAD_EXTRA_COMMANDS=('vim', 'nvim') # allow nvim plugins to load in NVM if needed

# Add in zsh plugins 
zinit ice depth=1; zinit light romkatv/powerlevel10k
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab
zinit light mattberther/zsh-pyenv
#zinit light mattberther/zsh-rbenv
zinit light lukechilds/zsh-nvm


##---------------------------------------------------------------------##
#               SNIPPETS
##---------------------------------------------------------------------##
# Define snippit variables
export ZSH_COLORIZE_CHROMA_FORMATTER=terminal256

# Add in snippets
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found
zinit snippet OMZP::colorize

##---------------------------------------------------------------------##
#            OTHER SETUP
##---------------------------------------------------------------------##
# Load completions
autoload -Uz compinit && compinit

zinit cdreplay -q

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Keybindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region

# History 
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Aliases
alias ls='ls --color'
alias vim='nvim'
alias cl='clear && ls'
alias get_idf='. $HOME/esp/esp-idf/export.sh'
alias start_dictation='nerd-dictation begin'
alias stop_dictation='nerd-dictation end'
alias cat='ccat' #colorize cat
alias less='cless' #colorize less
alias update='sudo apt update && sudo apt full-upgrade -y'

# Shell integrations
eval "$(zoxide init --cmd cd zsh)"

## add GO to PATH
export PATH="$PATH:/usr/local/go/bin"

## add tmuxifier to PATH && start 
export PATH="$PATH:$HOME/.config/tmux/plugins/tmuxifier/bin"
eval "$(tmuxifier init -)"

## add nerd-dictation to PATH
export PATH="$PATH:/usr/local/nerd-dictation"

## add nvim to PATH
export PATH="$PATH:/opt/nvim/"
