# omakase — an opinionated Omarchy setup

One chef's choice, same on every machine: Hyprland on [Omarchy](https://omarchy.org) with kitty, fish +
Starship, nvim, tmux, the Starship theme, custom shell plugins (menu, workspaces, power) and a Lightshot-style
QA screenshot flow. No options to pick, no questions asked.

## Install
```
git clone <repo> ~/.dotfiles && cd ~/.dotfiles
./install.sh --packages
```
Existing files are moved to `*.pre-dotfiles` first, so nothing is lost. Drop `--packages` to skip app installs,
`--no-apply` to skip theme/font/default-app changes.

## Layout
```
home/                  linked into $HOME (fish, starship, kitty, nvim, tmux, git, hypr/*.lua, satty,
                       omarchy shell.json + fahmi.* plugins, .local/bin/qa-shot, ...)
packages/common.txt    apps for every machine
apply-omarchy.sh       state outside ~/.config: theme, font, icons, default apps
install.sh             all of the above
```
Nothing is machine-specific: monitors are set from Omarchy's monitor panel (`monitors.lua` is not synced).

## QA screenshots (Lightshot-style)
`Super+Shift+9` selects an area and opens [Satty](https://github.com/Satty-org/Satty):
`Ctrl+D` uploads and copies the URL, `Ctrl+S` saves as, `Ctrl+C` copies and closes, `Esc` cancels.
Upload is configured in `~/.config/qa-shot/env` (not in this repo, it holds your tokens):
```
UPLOAD_BACKEND=imgur     # or jira / http
IMGUR_CLIENT_ID=...      # https://api.imgur.com/oauth2/addclient (anonymous)
```
Imgur links are public to anyone with the URL; use `jira` for anything sensitive.
Note it takes over `Super+Shift+9` (Omarchy's "move window to workspace 9").

## Day to day
Files in `~/.config` are symlinks into this repo: edit normally, then commit and push; `git pull` elsewhere.
When you change theme/font/icons/default apps, update `apply-omarchy.sh`.

## Not synced
Monitor layout, browser profiles and passwords, fish universal variables, git identity (put it in
`~/.config/git/user.config`), upload tokens, generated theme files, `~/.local/state/omarchy`.
