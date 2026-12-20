#!/usr/bin/env bash
# Omarchy state that is not a file in ~/.config. Edit the values here when you change them.
set -uo pipefail
THEME=starship
FONT="JetBrainsMono Nerd Font"
ICONS=Papercraft
BROWSER=helium     # installed via packages/common.txt; mimeapps.list already points at it
TERMINAL=kitty
EDITOR_APP=nvim

omarchy theme set "$THEME"
omarchy font set "$FONT"
omarchy icons set "$ICONS" 2>/dev/null || true
omarchy default terminal "$TERMINAL"
omarchy default editor "$EDITOR_APP"
xdg-settings set default-web-browser helium.desktop 2>/dev/null || true
omarchy restart shell

# Neovim follows the Omarchy theme: `omarchy theme set` writes this file, LazyVim loads it as a plugin spec.
mkdir -p "$HOME/.config/nvim/lua/plugins"
ln -sfn "$HOME/.local/state/omarchy/current/theme/neovim.lua" "$HOME/.config/nvim/lua/plugins/theme.lua"
