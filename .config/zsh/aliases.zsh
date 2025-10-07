# Cross-platform aliases (OS-specific ones are in os/ files)

# Navigation shortcuts
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'

# Listing files (enhanced with modern tools if available)
alias l='ls -1A'
alias la='ls -la'
alias ls='ls -h -1 --color=auto'
alias tree='tree -a -I .git'

# Safety aliases
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# Git shortcuts
alias gs='git status -s'           # Enhanced: short status
alias ga='git add'
alias gaa='git add -a'
alias gc='git checkout'            # Enhanced: checkout (commit is separate)
alias gp='git push'
alias gl='git log --oneline'
alias gd='git diff'
alias gb='git checkout -b'         # Enhanced: create and checkout branch
alias gco='git checkout'
alias gpf='git push --force-with-lease'
alias glo='git log --oneline --decorate --graph --all'
alias gt='git tag'
alias nah='git reset --hard; git clean -df'

# Dotfiles management (bare repository)
alias dots='git --git-dir=$HOME/.config/dotfiles/ --work-tree=$HOME'
alias ds='dots status -s'

# Modern tool replacements (if available)
command -v nvim >/dev/null && alias vi='nvim'
command -v bat >/dev/null && alias cat='bat --paging=never'

# Provide convenient alternatives without overriding system commands
command -v eza >/dev/null && alias ll='eza -la --group-directories-first'
command -v eza >/dev/null && alias tree='eza --tree'

# Lazygit shortcuts (conditional on installation)
if command -v lazygit >/dev/null; then
    alias lg='lazygit'
    alias dlg='lazygit --git-dir=$HOME/.config/dotfiles --work-tree=$HOME'
fi

# Directory shortcuts
alias dl='cd ~/Downloads'
alias dt='cd ~/Desktop'
alias docs='cd ~/Documents'
alias repos='cd ~/Code'

# System utilities
alias reload='exec zsh'
alias path='echo $PATH | tr ":" "\n"'
alias fpath='echo $FPATH | tr ":" "\n"'
alias h='history'
alias j='jobs'

# Docker shortcuts
alias dcb='docker-compose up -d --build'
alias dcd='docker-compose down'
alias dce='docker-compose exec'
alias dcl='docker-compose logs'
alias dcp='docker-compose ps'
alias dcr='docker-compose run'
alias dcu='docker-compose up -d'

# Device-specific configurations are loaded separately (see interactive.zsh)