# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="agnoster"
# hide user@host from the prompt when in an ssh session
DEFAULT_USER="$USER"

export ZVM_VI_ESCAPE_BINDKEY=jj
export ZVM_INIT_MODE=sourcing

# speed
DISABLE_AUTO_UPDATE="true"
DISABLE_MAGIC_FUNCTIONS="true"
DISABLE_COMPFIX="true"
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE="20"
ZSH_AUTOSUGGEST_USE_ASYNC=1

plugins=(
  git
  autojump
  zsh-autosuggestions
  zsh-syntax-highlighting
  zsh-vi-mode
  zsh-fzf-history-search
)

[ -r "$ZSH/oh-my-zsh.sh" ] && source "$ZSH/oh-my-zsh.sh"

export EDITOR='nvim'

# Plugins / completions
[ -f /opt/homebrew/etc/profile.d/autojump.sh ] && . /opt/homebrew/etc/profile.d/autojump.sh

# Created by `pipx` on 2024-05-13 14:45:20
export PATH="$PATH:$HOME/.local/bin"

export PATH=/opt/homebrew/bin:$PATH

# https://github.com/wbolster/plyvel/issues/100
export LIBRARY_PATH="$LIBRARY_PATH:$(brew --prefix)/lib"
export CPATH="$CPATH:$(brew --prefix)/include"

command -v direnv >/dev/null && eval "$(direnv hook zsh)"

## ALIASES
alias lzd='lazydocker'
alias adhoc='jira issue create -tTask -C 'vendor-data-platform' -a$(jira me)  -P VDATA-7125'
alias ticket='jira issue create -tTask -C 'vendor-data-platform' -a$(jira me)'

if type lsd &> /dev/null; then
  alias ls=lsd
fi
alias lls='ls -lh --sort=size --reverse'
alias llt='ls -lrt'

export VAULT_ADDR='https://vault.deliveryhero.io'
command -v fzf >/dev/null && source <(fzf --zsh)

##########
# HISTORY
##########

HISTFILE=$HOME/.zsh_history
HISTSIZE=500000
SAVEHIST=500000
setopt appendhistory
setopt INC_APPEND_HISTORY     # Immediately append to history file.
setopt EXTENDED_HISTORY       # Record timestamp in history.
setopt HIST_EXPIRE_DUPS_FIRST # Expire duplicate entries first when trimming history.
setopt HIST_IGNORE_DUPS       # Dont record an entry that was just recorded again.
setopt HIST_IGNORE_ALL_DUPS   # Delete old recorded entry if new entry is a duplicate.
setopt HIST_FIND_NO_DUPS      # Do not display a line previously found.
setopt HIST_IGNORE_SPACE      # Dont record an entry starting with a space.
setopt HIST_SAVE_NO_DUPS      # Dont write duplicate entries in the history file.
setopt SHARE_HISTORY          # Share history between all sessions.
unsetopt HIST_VERIFY          # Execute commands using history (e.g.: using !$) immediately

alias lkubectl-prod-dwh="kubectl --kubeconfig=$HOME/.kube/config_aws --context=eu01-prd01"

# The next line updates PATH for the Google Cloud SDK.
if [ -f "$HOME/google-cloud-sdk/path.zsh.inc" ]; then . "$HOME/google-cloud-sdk/path.zsh.inc"; fi

# The next line enables shell command completion for gcloud.
if [ -f "$HOME/google-cloud-sdk/completion.zsh.inc" ]; then . "$HOME/google-cloud-sdk/completion.zsh.inc"; fi
command -v uv >/dev/null && eval "$(uv generate-shell-completion zsh)"

export PATH="$PATH:$HOME/bin"
[ -r "$HOME/.gemini/.env" ] && source "$HOME/.gemini/.env"
export BIGQUERY_PROJECT=dhh-ncr-stg

# dbt
alias dbtf="$HOME/.local/bin/dbt"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
bindkey -v
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Added by git-ai installer on Tue Apr 28 10:19:44 CEST 2026
export PATH="/Users/j.vos/.git-ai/bin:$PATH"

export KUBECONFIG=~/.kube/config:~/.kube/config_aws

# Secrets that shouldn't live in a tracked dotfiles repo (JIRA_API_TOKEN, DRONE_TOKEN, ...)
[ -f ~/.zshrc.secrets ] && source ~/.zshrc.secrets

# base16-tmux needs this to actually render its themed status bar
export TINTED_TMUX_OPTION_STATUSBAR=1

# Auto-attach to tmux on every new interactive shell, but never inside an IDE's
# integrated terminal (Zed / JetBrains) — both spawn a login shell that isn't
# expecting to be replaced by `exec`, and hijacking it breaks their terminal UX.
if [[ $- == *i* ]] && command -v tmux &>/dev/null && [[ -z "$TMUX" ]]; then
  case "$TERM_PROGRAM" in
    zed) ;; # Zed's integrated terminal: don't hijack it
    *)
      if [[ "$TERMINAL_EMULATOR" != "JetBrains-JediTerm" && -z "$INTELLIJ_ENVIRONMENT_READER" ]]; then
        exec tmux new-session -A -s main
      fi
      ;;
  esac
fi
