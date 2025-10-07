# Linux-specific optimizations

# Linux-specific PATH additions
typeset -gU path
path=(
    ~/.local/bin(N-/)
    /snap/bin(N-/)
    $path
)

# Linux-specific aliases
alias open='xdg-open'
alias pbcopy='xclip -selection clipboard || wl-copy'
alias pbpaste='xclip -selection clipboard -o || wl-paste'
alias ll='ls -alF --color=auto'
alias la='ls -A --color=auto'
alias l='ls -CF --color=auto'

# Package manager aliases (detect available package manager)
if command -v apt >/dev/null; then
    alias update-system='sudo apt update && sudo apt upgrade'
    alias install-pkg='sudo apt install'
elif command -v dnf >/dev/null; then
    alias update-system='sudo dnf upgrade'
    alias install-pkg='sudo dnf install'
elif command -v pacman >/dev/null; then
    alias update-system='sudo pacman -Syu'
    alias install-pkg='sudo pacman -S'
fi

# Linux-specific environment
export BROWSER="${BROWSER:-firefox}"

# Linux Homebrew setup (if installed)
[[ -d "$HOMEBREW_PREFIX" ]] && eval "$($HOMEBREW_PREFIX/bin/brew shellenv)"