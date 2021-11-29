# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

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

# User configuration
export LANG=en_US.UTF-8
export EDITOR="nvim"

# ===== Path
path=(
    "$PATH"
    $HOME/go/bin
    $HOME/.local/bin
    $HOME/.local/zplug/repos/junegunn/fzf/bin
    $HOME/.config/composer/vendor/bin
    /usr/local/bin
    /snap/bin
)
export N_PREFIX="${XDG_DATA_HOME:-$HOME/.local/share}/n"; [[ :$PATH: == *":$N_PREFIX/bin:"* ]] || PATH+=":$N_PREFIX/bin"  # Added by n-install (see http://git.io/n-install-repo).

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

