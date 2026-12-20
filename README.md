# Omarchy, omakase

My opinionated setup on top of [Omarchy](https://omarchy.org) (Arch + Hyprland). One chef's choice, the same
on every machine: no profiles to pick, no questions asked.

## What you get

| | |
|---|---|
| **Look** | Omarchy's Starship theme, Papercraft icons, JetBrainsMono Nerd Font, tight gaps, no animations |
| **Terminal** | kitty running fish, with the Starship prompt, zoxide, fzf, eza, bat and ripgrep |
| **Editor** | Neovim with the stock [LazyVim starter](https://github.com/LazyVim/starter); only its colors follow the Omarchy theme |
| **Multiplexer** | [Rex](https://www.superlogical.com/rex), with [Little Arms](https://github.com/ryanrhughes/little-arms) as the desktop app |
| **Browser** | Helium |
| **Bar** | Customized menu, workspaces and power widgets (`fahmi.*` plugins) |
| **Screenshots** | Lightshot-style: select, annotate, upload, paste the link |

## Install

You need a working Omarchy install first. This is not a standalone distro.

```bash
git clone https://github.com/fahmiauliarahman/omarchy.git ~/.dotfiles
cd ~/.dotfiles
./install.sh --packages
```

| Flag | Effect |
|---|---|
| `--packages` | Also install everything in `packages/common.txt` with yay |
| `--no-apply` | Only link files; skip theme, font, icons, default apps and the Neovim theme link |

**Before you run it:**

- Read `packages/common.txt` and delete what you don't want. It is my full app list, including personal picks
  such as Bitwarden, Docker and LocalSend.
- Without `--packages`, install at least `kitty fish starship zoxide fzf fd eza bat ripgrep satty` yourself.
- Files that are already there are renamed to `<file>.pre-dotfiles`. To undo one, delete the symlink and
  rename the backup back.
- Keep the clone where it is. Your config files become symlinks into it.

Rex is not in the Arch or Omarchy repos, so `install.sh` does not install it. Its own installer adds
Superlogical's package repo and signing key to pacman; read it before running it:

```bash
curl -fsSL https://pkgs.superlogical.com/rex/install.sh -o /tmp/rex-install.sh
sh /tmp/rex-install.sh --dry-run   # shows what it would do
sh /tmp/rex-install.sh
```

Little Arms comes with `--packages`. Skip Rex if you only connect to a server on another machine.

Then set your own git identity:

```bash
git config -f ~/.config/git/user.config user.name "Your Name"
git config -f ~/.config/git/user.config user.email "you@example.com"
```

## Screenshots

`Super+Shift+9` selects an area and opens it in [Satty](https://github.com/Satty-org/Satty). This replaces
Omarchy's "move window to workspace 9".

| Key | Action |
|---|---|
| `Ctrl+D` or `Enter` | Save to `~/Pictures/qa/`, upload, copy the link |
| `Ctrl+S` | Save as |
| `Ctrl+C` | Copy the image and close |
| `Esc` | Cancel |

Uploading is off until you create `~/.config/qa-shot/env`. Keep it private (`chmod 600`) and out of git:

```bash
UPLOAD_BACKEND=imgur
IMGUR_CLIENT_ID=your_client_id   # https://api.imgur.com/oauth2/addclient, "anonymous usage"
```

| Backend | Settings |
|---|---|
| `imgur` | `IMGUR_CLIENT_ID` |
| `jira` | `JIRA_URL`, `JIRA_USER`, `JIRA_TOKEN`; asks for the issue key with `wofi` (install it separately) |
| `http` | `UPLOAD_URL`, optional `UPLOAD_HEADER`, `UPLOAD_FIELD`, `UPLOAD_JQ` |

Anyone with an Imgur link can open it, so don't upload sensitive screenshots there.

## Layout

```
home/                 mirrors $HOME; every file is symlinked into place
packages/common.txt   packages installed by --packages
apply-omarchy.sh      theme, font, icons, default apps
install.sh            runs all of it
```

## Make it yours

Fork it, then edit files in `~/.config` as usual: they are symlinks, so changes show up in `git status`.
Change the theme, font, icons or default apps at the top of `apply-omarchy.sh`. After adding a new file under
`home/`, run `./install.sh` again to link it.

Not included: monitor layout, git identity, upload tokens, browser profiles and fish universal variables.

## Credits

Built on [Omarchy](https://omarchy.org); the `fahmi.*` bar plugins are modified copies of its own.
Neovim config from [LazyVim](https://github.com/LazyVim/starter) (Apache 2.0, see `home/.config/nvim/LICENSE`).
Everything else is [MIT](LICENSE).
