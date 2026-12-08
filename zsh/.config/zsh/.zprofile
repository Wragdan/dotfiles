#!/bin/sh
# profile file. Runs on login. Environmental variables are set here.

if [[ $(uname) == "Darwin" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
    typeset -U path
    path=(/opt/homebrew/bin /opt/homebrew/sbin $path)
fi

unsetopt PROMPT_SP

# Default programs:
export EDITOR="nvim"
export TERMINAL="ghostty"
export TERMINAL_PROG="ghostty"
export BROWSER="librewolf"

# ~/ Clean-up:
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export XINITRC="$XDG_CONFIG_HOME/x11/xinitrc"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export PASSWORD_STORE_DIR="$HOME/.password-store"
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export GOPATH="$XDG_DATA_HOME/go"
export GOMODCACHE="$XDG_CACHE_HOME/go/mod"
export SSH_AUTH_SOCK="$(gpgconf --list-dirs agent-ssh-socket)"
export MOZ_ENABLE_DBUS=1
export TZ=America/Tegucigalpa
export HARDWARECLOCK=localtime

if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ] || [ "$XDG_VTNR" = 2 ]; then
  export XDG_CURENT_DESKTOP=niri
  export XDG_SESSION_TYPE="wayland"
  exec dbus-launch --exit-with-session niri --session
  #dbus-run-session niri --session
  #gpgconf --kill gpg-agent
  #exit
fi
