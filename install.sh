#!/bin/sh
# Symlink the configs in this repo into $HOME. Existing files are moved to *.bak-<time>.
set -eu
repo=$(cd "$(dirname "$0")" && pwd -P)
stamp=$(date +%Y%m%d-%H%M%S)

link() {
  src="$repo/$1" dst="$HOME/$1"
  [ "$dst" -ef "$src" ] && return 0
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then mv "$dst" "$dst.bak-$stamp"; fi
  ln -s "$src" "$dst"
  echo "linked $dst"
}

link .zshrc
link .zsh_functions
link .config/aerospace
link .config/kitty
link .config/nvim
link .config/zed/settings.json
link .config/zed/keymap.json
link .config/zed/themes
link "Library/Application Support/VSCodium/User/settings.json"
link "Library/Application Support/VSCodium/User/keybindings.json"
