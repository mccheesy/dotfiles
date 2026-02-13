# Linux-specific optimizations

# Linux-specific PATH additions
typeset -gU path
path=(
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

# Package manager aliases
# Prefer brew for user packages on Bazzite/immutable Fedora variants;
# fall back to distro package managers on traditional Linux installs
if command -v brew >/dev/null; then
    alias update-system='brew update && brew upgrade'
    alias install-pkg='brew install'
elif command -v apt >/dev/null; then
    alias update-system='sudo apt update && sudo apt upgrade'
    alias install-pkg='sudo apt install'
elif command -v dnf >/dev/null; then
    alias update-system='sudo dnf upgrade'
    alias install-pkg='sudo dnf install'
elif command -v pacman >/dev/null; then
    alias update-system='sudo pacman -Syu'
    alias install-pkg='sudo pacman -S'
fi

# SSH agent: ensure SSH_AUTH_SOCK points to Gnome Keyring's SSH socket.
# Gnome sets this during graphical login but it often doesn't propagate
# into terminal emulators or non-login shells on Bazzite/Fedora.
if [[ -z "$SSH_AUTH_SOCK" ]] && [[ -n "$XDG_RUNTIME_DIR" ]]; then
    local _gcr_sock="$XDG_RUNTIME_DIR/gcr/ssh"
    [[ -S "$_gcr_sock" ]] && export SSH_AUTH_SOCK="$_gcr_sock"
    unset _gcr_sock
fi

# Linux-specific environment
export BROWSER="${BROWSER:-firefox}"
