# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

ZPLUG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}/zplug"

source ~/.local/zplug/init.zsh

zplug "junegunn/fzf", as:command, hook-build:"./install --bin", use:"bin/{fzf-tmux,fzf}"
zplug "romkatv/powerlevel10k", as:theme, depth:1
zplug "wfxr/forgit"
zplug "zplug/zplug", hook-build:"zplug --self-manage"
zplug "zsh-users/zsh-history-substring-search"
zplug "zsh-users/zsh-syntax-highlighting", defer:2
 
zplug load

autoload -Uz compinit
# check completion cache only once per day
if [[ -n ${ZDOTDIR:-$HOME/.config/zsh}/.zcompdump(#qN.mh+24) ]]; then
	compinit;
else
	compinit -C;
fi

# fzf
source $ZPLUG_HOME/repos/junegunn/fzf/shell/key-bindings.zsh
source $ZPLUG_HOME/repos/junegunn/fzf/shell/completion.zsh
[ -f ~/.config/zsh/.fzf.zsh ] && source ~/.config/zsh/.fzf.zsh

# User configuration
export LANG=en_US.UTF-8
export EDITOR="nvim"

# Keybinds
bindkey "[A" history-substring-search-up
bindkey "[B" history-substring-search-down
bindkey "[1;5D" backward-word
bindkey "[1;5C" forward-word
bindkey -M vicmd "k" history-substring-search-up
bindkey -M vicmd "j" history-substring-search-down

path=(
    "$PATH"
    $HOME/go/bin
    $HOME/.local/bin
    $HOME/.config/composer/vendor/bin
    /usr/local/bin:/snap/bin
)
export N_PREFIX="$HOME/.local/n"; [[ :$PATH: == *":$N_PREFIX/bin:"* ]] || PATH+=":$N_PREFIX/bin"  # Added by n-install (see http://git.io/n-install-repo).

source ~/.config/zsh/zaliases

# To customize prompt, run `p10k configure` or edit ~/.config/zsh/.p10k.zsh.
[[ ! -f ~/.config/zsh/.p10k.zsh ]] || source ~/.config/zsh/.p10k.zsh

