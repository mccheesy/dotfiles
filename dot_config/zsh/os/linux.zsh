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

# Route passphrase prompts through Gnome's GUI dialog so passphrases
# are offered for storage in the keyring. Without this, ssh-add prompts
# in the terminal and the keyring never sees the passphrase.
export SSH_ASKPASS="/usr/libexec/gcr4-ssh-askpass"
export SSH_ASKPASS_REQUIRE="prefer"

# Auto-load SSH private keys when the agent is reachable but empty.
# Runs once per session (exit code 1 = agent up, no keys loaded).
# Skips .pub, .ppk (PuTTY), .pem (typically AWS key pairs), and
# known_hosts/authorized_keys/config files.
if [[ -n "$SSH_AUTH_SOCK" ]] && [[ -S "$SSH_AUTH_SOCK" ]]; then
    ssh-add -l &>/dev/null
    if [[ $? -eq 1 ]]; then
        local _key
        for _key in ~/.ssh/*(N.); do
            case "${_key:t}" in
                *.pub|*.ppk|*.pem|known_hosts*|authorized_keys*|config*) continue ;;
                *) ssh-add "$_key" 2>/dev/null ;;
            esac
        done
        unset _key
    fi
fi

# Linux-specific environment
export BROWSER="${BROWSER:-firefox}"
