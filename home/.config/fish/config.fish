set -g fish_greeting

if status is-interactive
    # Prompt, smarter cd
    starship init fish | source
    zoxide init fish --cmd cd | source   # `cd foo` now jumps by frecency; `cdi` for interactive
    alias z __zoxide_z                   # keep `z` / `zi` working alongside `cd` / `cdi`
    alias zi __zoxide_zi
    fzf --fish | source                  # Ctrl+R history, Ctrl+T files, Alt+C dirs

    # fzf: use fd, preview with bat/eza
    set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
    set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
    set -gx FZF_ALT_C_COMMAND 'fd --type d --hidden --follow --exclude .git'
    set -gx FZF_DEFAULT_OPTS '--height 40% --layout=reverse --border'
    set -gx FZF_CTRL_T_OPTS "--preview 'bat -n --color=always --line-range :200 {}'"
    set -gx FZF_ALT_C_OPTS "--preview 'eza --tree --level=2 --color=always {}'"

    # Pager / editor
    set -gx EDITOR nvim
    set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"

    # Modern replacements
    alias ls 'eza --icons --group-directories-first'
    alias ll 'eza -l --icons --git --group-directories-first'
    alias la 'eza -la --icons --git --group-directories-first'
    alias lt 'eza --tree --level=2 --icons'
    alias cat 'bat --paging=never'
    alias grep 'rg'

    # Navigation
    abbr -a .. 'cd ..'
    abbr -a ... 'cd ../..'
    abbr -a .... 'cd ../../..'

    # Git
    abbr -a g git
    abbr -a gs 'git status -sb'
    abbr -a ga 'git add'
    abbr -a gc 'git commit'
    abbr -a gp 'git push'
    abbr -a gl 'git pull'
    abbr -a gd 'git diff'
    abbr -a gco 'git checkout'
    abbr -a lg lazygit

    # Safety
    abbr -a cp 'cp -i'
    abbr -a mv 'mv -i'

    # Handy
    abbr -a v nvim
    abbr -a top btop
end

# Extend PATH (only if the dir exists)
fish_add_path -m ~/.local/bin ~/.cargo/bin ~/go/bin
