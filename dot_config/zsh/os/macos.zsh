# macOS-specific optimizations

# macOS PATH additions (already handled in .zshenv, but add extras here)
typeset -gU path
path=(
    /System/Cryptexes/App/usr/bin(N-/)
    /Applications/Docker.app/Contents/Resources/bin(N-/)
    $path
)

# macOS-specific aliases
alias flush-dns='sudo dscacheutil -flushcache && sudo killall -HUP mDNSResponder'
alias show-hidden='defaults write com.apple.finder AppleShowAllFiles YES && killall Finder'
alias hide-hidden='defaults write com.apple.finder AppleShowAllFiles NO && killall Finder'
alias brewup='brew update && brew upgrade && brew cleanup'

# macOS-specific environment
export BROWSER="open"

# macOS Homebrew completions (clean fpath and add correct path)
# Clean up incorrect paths that might be added by system or old configs
typeset -gU fpath  # Make fpath unique
fpath=(${fpath:#/usr/local/share/zsh/site-functions})
fpath=(${fpath:#/usr/local/share/zsh/functions}) 
fpath=(${fpath:#/usr/local/share/zsh/5.*/functions})

# Add correct Homebrew completion path if it exists
[[ -d "$HOMEBREW_PREFIX/share/zsh/site-functions" ]] && \
    fpath=("$HOMEBREW_PREFIX/share/zsh/site-functions" $fpath)

# Terminal.app session management
export SHELL_SESSIONS_DIR="$ZCACHEDIR/sessions"
[[ -d "$SHELL_SESSIONS_DIR" ]] || mkdir -p "$SHELL_SESSIONS_DIR"