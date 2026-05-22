# Modularized functions from legacy functions.zsh

# Fast directory navigation with fzf (if available)
if command -v fzf >/dev/null; then
    fcd() {
        local dir
        dir=$(find ${1:-.} -type d 2>/dev/null | fzf +m) && cd "$dir"
    }

    # Enhanced history search
    fh() {
        local cmd
        cmd=$(fc -ln 1 | fzf +m) && eval "$cmd"
    }

    # Neovim fuzzy finder function (from old config)
    if command -v nvim >/dev/null; then
        vf() {
            command -v fzf >/dev/null || echo "fzf not installed; try \`brew install fzf\`" && return
            local files
            files=$(fzf)
            if [[ -n $files ]]; then
                nvim -- $files
                print -l $files[1]
            fi
        }
    fi
fi

# Find and source a file if it exists
source_if_exists() {
    [[ -r "$1" ]] && source "$1"
}

# Create directory and cd into it
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Extract various archive formats
extract() {
    if [[ -f "$1" ]]; then
        case "$1" in
            *.tar.bz2)   tar xjf "$1"   ;;
            *.tar.gz)    tar xzf "$1"   ;;
            *.bz2)       bunzip2 "$1"   ;;
            *.rar)       unrar x "$1"   ;;
            *.gz)        gunzip "$1"    ;;
            *.tar)       tar xf "$1"    ;;
            *.tbz2)      tar xjf "$1"   ;;
            *.tgz)       tar xzf "$1"   ;;
            *.zip)       unzip "$1"     ;;
            *.Z)         uncompress "$1";;
            *.7z)        7z x "$1"      ;;
            *)           echo "don't know how to extract '$1'..." ;;
        esac
    else
        echo "$1 is not a valid file"
    fi
}
