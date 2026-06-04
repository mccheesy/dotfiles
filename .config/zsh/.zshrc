for f in $ZDOTDIR/interactive.d/*.zsh; do
  [ -r "$f" ] && . "$f"
done
