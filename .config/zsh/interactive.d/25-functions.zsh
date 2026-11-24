if (( $+commands[fzf] )); then
    fcd() {
        local dir
        dir=$(find ${1:-.} -type d 2>/dev/null | fzf +m) && cd "$dir"
    }

    # Puts the selected history entry into the edit buffer instead of running it.
    fh() {
        local cmd
        cmd=$(fc -ln 1 | fzf +m) && print -z "$cmd"
    }

    if (( $+commands[nvim] )); then
        vf() {
            local files
            files=$(fzf)
            [[ -n $files ]] && nvim -- $files
        }
    fi
fi

mkcd() {
    mkdir -p "$1" && cd "$1"
}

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
