if (( $+commands[nvim] )); then
  EDITOR=nvim
  VISUAL=nvim
fi
(( $+commands[neovide] )) && VISUAL="$HOME/.local/bin/neovide.sh"
