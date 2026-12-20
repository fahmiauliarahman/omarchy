#!/usr/bin/env bash
# Usage: ./install.sh [--packages] [--no-apply]
#   1. symlinks home/ into $HOME (existing files are moved to *.pre-dotfiles first)
#   2. --packages: installs packages/common.txt
#   3. applies Omarchy state that lives outside ~/.config (theme, font, default apps)
# No questions asked, same result on every machine.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
PACKAGES=0; APPLY=1
while (( $# )); do case $1 in
  --packages) PACKAGES=1;; --no-apply) APPLY=0;;
esac; shift; done

link_tree() {
  [[ -d $1 ]] || return 0
  while IFS= read -r -d '' src; do
    dst="$HOME/${src#$1/}"
    mkdir -p "$(dirname "$dst")"
    if [[ -L $dst && $(readlink -f "$dst") == $(readlink -f "$src") ]]; then continue; fi
    [[ -e $dst || -L $dst ]] && mv -v "$dst" "$dst.pre-dotfiles"
    ln -sv "$(readlink -f "$src")" "$dst"
  done < <(find "$1" -type f -print0)
}
link_tree home

if (( PACKAGES )); then
  rm -f /tmp/dotfiles-failed-packages
  for list in packages/common.txt; do
    [[ -f $list ]] || continue
    # one at a time so a package missing for this architecture doesn't abort the rest
    while read -r pkg; do
      [[ -z $pkg || $pkg == \#* ]] && continue
      pacman -Qq "$pkg" &>/dev/null && continue
      yay -S --needed --noconfirm "$pkg" || echo "$pkg" >> /tmp/dotfiles-failed-packages
    done < "$list"
  done
  [[ -f /tmp/dotfiles-failed-packages ]] && { echo "Failed packages:"; cat /tmp/dotfiles-failed-packages; }
fi

if (( APPLY )); then ./apply-omarchy.sh; fi
