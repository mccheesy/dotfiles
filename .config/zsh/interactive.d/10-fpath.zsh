# fpath augmentation for interactive shells only.
# Completion functions are only needed in interactive contexts,
# so this is sourced from .zshrc (interactive.d/) not .zshenv (env.d/).
# Must run before 80-zim.zsh, which triggers compinit via the completion module.

# Homebrew site-functions: packages installed via Homebrew (e.g. git, gh, kubectl)
# deposit their zsh completion scripts here.
# No-op on systems without Homebrew or where the directory doesn't exist.
if [[ -n "$HOMEBREW_PREFIX" && -d "$HOMEBREW_PREFIX/share/zsh/site-functions" ]]; then
  fpath=("$HOMEBREW_PREFIX/share/zsh/site-functions" $fpath)
fi
