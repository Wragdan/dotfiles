export ZSH=$HOME/.config/zsh

export GPG_TTY=$(tty)
export HISTFILE=~/.cache/zsh/history
export HISTSIZE=10000
export SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS

export EDITOR="nvim"
export VERSION_ID="rolling"

# Aliases
[ -f "${ZDOTDIR:-$HOME/.config/zsh}/.aliasrc" ] && source "${ZDOTDIR:-$HOME/.config/zsh}/.aliasrc"
#[ -f "${XDG_CONFIG_HOME:-$HOME/.config}/shell/secrets" ] && source ${XDG_CONFIG_HOME:-$HOME/.config}/shell/secrets

export PATH="$PATH:$HOME/.cargo/bin"
export PATH="$PATH:$HOME/.local/share/cargo/bin"
export PATH="$PATH:$HOME/.local/share/go/bin"
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$HOME/go/bin"
#export PATH="$PATH:/opt/homebrew/bin"
#export PATH="$PATH:/opt/homebrew/share/google-cloud-sdk/bin"

eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
eval "$(fnm env --use-on-cd)"
eval "$(wt config shell init zsh)"
eval "$(atuin init zsh --disable-up-arrow)"
#eval "$(mise activate zsh)"

#vi mode
bindkey -v
export KEYTIMEOUT=1

autoload edit-command-line; zle -N edit-command-line
bindkey '^e' edit-command-line

# PATH="/opt/homebrew/opt/gnu-sed/libexec/gnubin:$PATH"

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/opt/homebrew/share/google-cloud-sdk/path.zsh.inc' ]; then . '/opt/homebrew/share/google-cloud-sdk/path.zsh.inc'; fi
# The next line enables shell command completion for gcloud.
if [ -f '/opt/homebrew/share/google-cloud-sdk/completion.zsh.inc' ]; then . '/opt/homebrew/share/google-cloud-sdk/completion.zsh.inc'; fi

if [[ $(uname) == "Darwin" ]]; then
  source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

if [[ $(uname) == "Linux" ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi
