# Modularized aliases from legacy aliases.zsh
# Cross-platform aliases (OS-specific ones are in platform files)

# Navigation shortcuts
alias ..='cd ..'
alias ~='cd ~'

# Listing files
alias tree='tree -a -I .git'

# Git shortcuts
alias gs='git status -s'
alias ga='git add'
alias gc='git checkout'
alias gp='git push'
alias gl='git log --oneline'
alias gd='git diff'
alias gb='git checkout -b'
alias gco='git checkout'
alias gpf='git push --force-with-lease'
alias glo='git log --oneline --decorate --graph --all'
alias gt='git tag'
alias nah='git reset --hard; git clean -df'

# Dotfiles management (bare repository)
dots() {
	/usr/bin/git --git-dir="$HOME/.config/dotfiles" --work-tree="$HOME" "$@"
}
alias ds='dots status -s'

# Modern tool replacements (if available)
command -v nvim >/dev/null && alias vi='nvim'
command -v bat >/dev/null && alias cat='bat --paging=never'

# Docker shortcuts
command -v podman >/dev/null && alias docker=podman
command -v podman-compose >/dev/null && alias docker-compose=podman-compose
