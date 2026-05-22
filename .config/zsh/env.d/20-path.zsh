typeset -gU path

export DOTNET_ROOT="$HOME/.dotnet"
export JENV_ROOT="$HOME/.jenv"
export N_PREFIX=${N_PREFIX:-$XDG_DATA_HOME/n}
export PYENV_ROOT="$HOME/.pyenv"

path=(
  $HOME/.local/bin(N-/)
  $N_PREFIX/bin(N-/)
  $JENV_ROOT/bin(N-/)
  $PYENV_ROOT/bin(N-/)
  $DOTNET_ROOT(N-/)
  $DOTNET_ROOT/tools(N-/)
  $HOME/.rd/bin(N-/)
  $path
)

if (( $+commands[pyenv] )); then
  eval "$(pyenv init -)"
fi

if (( $+commands[jenv] )); then
  eval "$(jenv init -)"
fi

# --- Homebrew / Linuxbrew (guarded, cross-platform) ---
# Works for:
# - macOS Homebrew (/opt/homebrew, /usr/local)
# - Linuxbrew (~/.linuxbrew, /home/linuxbrew/.linuxbrew)

# Prefer explicitly set HOMEBREW_PREFIX if present
if [[ -n "$HOMEBREW_PREFIX" ]]; then
  path+=("$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin")
else
  # Probe common Homebrew/Linuxbrew prefixes and add to path
  for hb in \
    /opt/homebrew \
    /usr/local \
    "$HOME/.linuxbrew" \
    /home/linuxbrew/.linuxbrew
  do
    [[ -d "$hb/bin" ]] && path+=("$hb/bin")
    [[ -d "$hb/sbin" ]] && path+=("$hb/sbin")
  done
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
