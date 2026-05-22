# XDG-aware tool defaults
export LESSHISTFILE="$XDG_STATE_HOME/less/history"

# Zsh session files (XDG-compliant)
export SHELL_SESSIONS_DIR="$XDG_CACHE_HOME/zsh/sessions"
[[ -d "$SHELL_SESSIONS_DIR" ]] || mkdir -p "$SHELL_SESSIONS_DIR"
