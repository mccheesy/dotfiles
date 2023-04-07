# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# eval "$(dircolors -b ${XDG_CONFIG_HOME:-$HOME/.config}/.dircolors)"

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export ZSH_HOME="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

ZPLUG_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zplug"
source $ZPLUG_HOME/init.zsh

zplug "junegunn/fzf", as:command, hook-build:"./install --bin --xdg --no-bash --no-fish", use:"bin/{fzf-tmux,fzf}"
zplug "romkatv/powerlevel10k", as:theme, depth:1
zplug "wfxr/forgit"
zplug "zplug/zplug", hook-build:"zplug --self-manage"
zplug "zsh-users/zsh-syntax-highlighting", defer:2
zplug "zsh-users/zsh-history-substring-search"
zplug load

# fzf
[ -f "${ZSH_HOME}/.fzf.zsh" ] && source "${ZSH_HOME}/.fzf.zsh"

export GOPATH="$HOME/.local/go"

# Path
PATH+=":/snap/bin"
PATH+=":/usr/local/bin"
PATH+=":/usr/local/go/bin"
PATH+=":$HOME/.local/bin"
PATH+=":$HOME/.local/go/bin"
PATH+=":$ZPLUG_REPOS/junegunn/fzf/bin"
PATH+=":$ZPLUG_REPOS/wfxr/forgit/bin"
PATH+=":$HOME/.config/composer/vendor/bin"

export N_PREFIX="${XDG_DATA_HOME:-$HOME/.local/share}"
[[ :$PATH: == *":$N_PREFIX/bin:"* ]] || PATH+=":$N_PREFIX/bin" # Added by n-install (see http://git.io/n-install-repo).

# User configuration
export LANG=en_US.UTF-8
export EDITOR="nvim"
export MANPAGER="sh -c 'col -bx | batcat -l man -p'"
export NVIM_COLORSCHEME="tokyonight"
export NVIM_COLORSCHEME_BG="dark"

HISTSIZE=10000
SAVEHIST=9000
HISTFILE=$ZSH_HOME/zsh_history

source "$ZSH_HOME/zcompletion"
source "$ZSH_HOME/cursor_mode"
source "$ZSH_HOME/zhistory"
source "$ZSH_HOME/zkeybinds"
source "$ZSH_HOME/zaliases"

# To customize prompt, run `p10k configure` or edit ~/.config/zsh/.p10k.zsh.
[[ ! -f $ZSH_HOME/.p10k.zsh ]] || source $ZSH_HOME/.p10k.zsh

function gitChanged {
    if [[ $# -eq 3 ]]; then
        git diff --name-only $1..$2 -- | grep "^$3" >/dev/null 2>&1
    elif [[ $# -eq 4 ]]; then
        git diff $1..$2 -- $3 | grep $4 >/dev/null 2>&1
    fi
}
