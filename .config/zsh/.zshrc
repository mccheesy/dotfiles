# Performance-optimized zsh configuration
# Skip global compinit for speed boost
skip_global_compinit=1

# Core initialization (order matters for performance)
source "$ZDOTDIR/core/options.zsh"

# OS-specific environment loading
[[ -f "$ZDOTDIR/os/$ZSHCONFIG_OS.zsh" ]] && source "$ZDOTDIR/os/$ZSHCONFIG_OS.zsh"

# Completion setup (after OS-specific fpath configuration)
source "$ZDOTDIR/core/completion.zsh"

# Interactive shell setup (only when needed)
[[ $- == *i* ]] && source "$ZDOTDIR/core/interactive.zsh"
