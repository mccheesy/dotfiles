# Navigation shortcuts
alias ..="cd .."

# Listing files
alias ls="ls --group-directories-first --color=auto -1"
alias tree="tree -a -I .git"

# Git shortcuts
if (( $+commands[git] )); then
	alias gs="git status -s"
	alias ga="git add"
	alias gco="git checkout"
	alias gp="git push"
	alias gl="git log --oneline"
	alias gd="git diff"
	alias gb="git checkout -b"
	alias gpf="git push --force-with-lease"
	alias glo="git log --oneline --decorate --graph --all"
	alias gt="git tag"
	alias nah="git reset --hard; git clean -df"

	# Dotfiles management (bare repository)
	config() {
		/usr/bin/env git --git-dir="$HOME/.config/dotfiles" --work-tree="$HOME" "$@"
	}
fi

# Modern tool replacements (if available)
(( $+commands[nvim] )) && alias vi="nvim"
(( $+commands[bat] )) && alias cat="bat --paging=never"

# Container shortcuts
(( $+commands[podman] )) && alias docker="podman"
(( $+commands[podman-compose] )) && alias docker-compose="podman-compose"

# Tool-specific env (interactive only)
(( $+commands[notmuch] )) && export NOTMUCH_CONFIG="$XDG_CONFIG_HOME/notmuch/config"
