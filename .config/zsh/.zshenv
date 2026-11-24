# Ensure XDG base directories
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
[[ -d "$ZDOTDIR" ]] || mkdir -p "$ZDOTDIR"
export LESSHISTFILE="$XDG_STATE_HOME/less/history"
[[ -d "$XDG_STATE_HOME/less" ]] || mkdir -p "$XDG_STATE_HOME/less"
export SHELL_SESSIONS_DIR="$XDG_CACHE_HOME/zsh/sessions"
[[ -d "$SHELL_SESSIONS_DIR" ]] || mkdir -p "$SHELL_SESSIONS_DIR"
export HISTFILE="$XDG_CACHE_HOME/zsh/history"
[[ -d "$XDG_CACHE_HOME/zsh" ]] || mkdir -p "$XDG_CACHE_HOME/zsh"

export HISTSIZE=10000
export SAVEHIST=9000

# Minimal defaults for all shells
export EDITOR="${EDITOR:-vim}"
export VISUAL="${VISUAL:-$EDITOR}"
export PAGER="${PAGER:-less}"
export MANPAGER="${MANPAGER:-less}"

export PI_CODING_AGENT_DIR="$XDG_CONFIG_HOME/pi/agent"
export AWS_CLI_HISTORY_FILE="$XDG_STATE_HOME/aws/history"
export AWS_CONFIG_FILE="$XDG_CONFIG_HOME/aws/config"
export AWS_DATA_PATH="$XDG_STATE_HOME/aws/models"
export AWS_SHARED_CREDENTIALS_FILE="$XDG_CONFIG_HOME/aws/credentials"

typeset -gU path
path=(
  $HOME/.local/bin(N-/)
  $HOME/.rd/bin(N-/)
  $HOME/.dotnet/tools(N-/)
  $path
)

# --- Homebrew / Linuxbrew (guarded, cross-platform) ---
# Skip entirely in subshells where the parent already ran shellenv.
if [[ -z "$HOMEBREW_PREFIX" ]]; then
  if (( $+commands[brew] )); then
    eval "$(brew shellenv)"
  else
    for _hb in /opt/homebrew /usr/local "$HOME/.linuxbrew" /home/linuxbrew/.linuxbrew; do
      if [[ -x "$_hb/bin/brew" ]]; then
        eval "$("$_hb/bin/brew" shellenv)"
        break
      fi
    done
    unset _hb
  fi
fi

# dotnet: derive root from brew prefix so DOTNET_ROOT is always correct
# regardless of whether this is macOS Homebrew or Linuxbrew.
if [[ -n "$HOMEBREW_PREFIX" && -d "$HOMEBREW_PREFIX/opt/dotnet/libexec" ]]; then
  export DOTNET_ROOT="$HOMEBREW_PREFIX/opt/dotnet/libexec"
fi

# --- System paths (lowest priority) ---
path+=(
  /usr/local/bin(N-/)
  /usr/bin(N-/)
  /bin(N-/)
  /usr/sbin(N-/)
  /sbin(N-/)
)

export PATH
