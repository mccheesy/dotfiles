(( $+commands[bat] )) && {
  PAGER=bat
  MANPAGER="sh -c 'col -bx | bat -l man -p'"
}

export LESS='-R -i -M'
