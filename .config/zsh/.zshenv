export LANG="en_US.UTF-8"

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_CACHE_DIR="${XDG_CACHE_DIR:-$HOME/.cache}"

# OS Detection for cross-platform support
export ZSHCONFIG_OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
case "$ZSHCONFIG_OS" in
    darwin) export ZSHCONFIG_OS="macos" ;;
    linux*) export ZSHCONFIG_OS="linux" ;;
esac

# Dotfiles bare git repository location (work-tree is $HOME)
export DOTFILES_DIR="${DOTFILES_DIR:-$HOME/.config/dotfiles}"

ZDOTDIR="${ZDOTDIR:-$XDG_CONFIG_HOME/zsh}"
export ZCACHEDIR="$XDG_CACHE_DIR/zsh"
[[ -d "$ZCACHEDIR" ]] || mkdir -p "$ZCACHEDIR"

# Optimized Homebrew detection (cross-platform)
if [[ -z "$HOMEBREW_PREFIX" ]]; then
    case "$ZSHCONFIG_OS" in
        macos)
            for prefix in /opt/homebrew /usr/local; do
                [[ -x "$prefix/bin/brew" ]] && HOMEBREW_PREFIX="$prefix" && break
            done
            ;;
        linux)
            for prefix in /home/linuxbrew/.linuxbrew /usr/local; do
                [[ -x "$prefix/bin/brew" ]] && HOMEBREW_PREFIX="$prefix" && break
            done
            ;;
    esac
fi
export HOMEBREW_PREFIX

# Performance-optimized PATH construction
typeset -gU path fpath
path=(
    ${HOME}/.local/bin(N-/)
    ${HOMEBREW_PREFIX}/bin(N-/)
    ${HOMEBREW_PREFIX}/sbin(N-/)
    /usr/local/bin(N-/)
    $path
)

# History configuration
export HISTSIZE=10000
export SAVEHIST=9000
export HISTFILE="$ZCACHEDIR/zsh_history"

# AWS Configuration
export AWS_CONFIG_FILE="$XDG_CONFIG_HOME/aws/config"
export AWS_CREDENTIALS_FILE="$XDG_CONFIG_HOME/aws/credentials"
export AWS_PROFILE="${AWS_PROFILE:-default}"
export AWS_REGION="${AWS_REGION:-us-east-1}"
# Note: Set CPL_DURATION and CPL_ARN in local.zsh for work-specific environments

# Node.js (n) configuration
[[ -d "$XDG_DATA_HOME/n" ]] && export N_PREFIX="$XDG_DATA_HOME/n"

# Editor and pager setup
command -v nvim >/dev/null && export EDITOR="nvim" || export EDITOR="${EDITOR:-vim}"
command -v bat >/dev/null && export MANPAGER="sh -c 'col -bx | bat -l man -p'" || export PAGER="${PAGER:-less}"

# Rust/Cargo environment
[[ -d "$HOME/.cargo" ]] && . "$HOME/.cargo/env"

# Clean up old zplug references (no longer needed)
unset ZPLUG_HOME ZPLUG_REPOS ZPLUG_BIN
