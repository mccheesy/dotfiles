# Interactive shell setup with performance focus

# Ensure environment is properly set (handles login vs interactive shell differences)
# This is idempotent and safe to run multiple times
if [[ -z "$ZDOTDIR" || -z "$ZSHCONFIG_OS" || -z "$HOMEBREW_PREFIX" ]]; then
    source "${XDG_CONFIG_HOME:-$HOME/.config}/zsh/.zshenv"
fi

# Load plugin manager
source "$ZDOTDIR/plugins/manager.zsh"

# Pure prompt setup (async dependency + configuration)
load_plugin "zsh-async" false
load_plugin "pure" false

# Pure prompt configuration
export PURE_GIT_PULL=1               # Show git pull indicators
export PURE_GIT_UNTRACKED_DIRTY=1    # Count untracked files as dirty
export PURE_CMD_MAX_EXEC_TIME=2      # Show exec time after 2s

# Load plugins in performance order (critical first, others lazy)
load_plugin "zsh-syntax-highlighting" false      # Critical: load immediately
load_plugin "zsh-autosuggestions" false          # Critical: load immediately
load_plugin "zsh-history-substring-search" false # Critical: needed for keybindings
load_plugin "zsh-completions" true               # Non-critical: lazy load# Load personal configuration
source "$ZDOTDIR/aliases.zsh"
source "$ZDOTDIR/functions.zsh"

# Load local/device-specific configurations (not tracked in dotfiles)
[[ -f "$ZDOTDIR/local.zsh" ]] && source "$ZDOTDIR/local.zsh"

# Tool-specific setup
# Python aliases (conditional based on environment)
if [[ -z "$VIRTUAL_ENV" ]]; then
    if [[ -x "$HOMEBREW_PREFIX/bin/python3" ]]; then
        alias python="$HOMEBREW_PREFIX/bin/python3"
        alias pip="$HOMEBREW_PREFIX/bin/pip3"
    else
        alias python="python3"
        alias pip="pip3"
    fi
fi

# VSCode shell integration
if [[ "$TERM_PROGRAM" == "vscode" ]]; then
    . "$(code --locate-shell-integration-path zsh)" 2>/dev/null
fi

# Neovim keybinding (Ctrl-V for fuzzy file open)
if command -v nvim >/dev/null && command -v fzf >/dev/null; then
    zle -N vf
    bindkey '^V' vf
fi

# OS-specific interactive setup
[[ -f "$ZDOTDIR/os/$ZSHCONFIG_OS-interactive.zsh" ]] && \
    source "$ZDOTDIR/os/$ZSHCONFIG_OS-interactive.zsh"

# Configure keybindings (after all plugins are loaded)
# Autosuggestions keybinding (Ctrl+E to accept entire suggestion)
if (( ${+functions[_zsh_autosuggest_widget_accept]} )); then
    bindkey '^E' autosuggest-accept
fi

# History substring search keybindings (Vim-style with Ctrl-K/Ctrl-J)
if (( ${+widgets[history-substring-search-up]} )); then
    bindkey '^K' history-substring-search-up      # Ctrl-K for up (like Vim k)
    bindkey '^J' history-substring-search-down    # Ctrl-J for down (like Vim j)
fi
