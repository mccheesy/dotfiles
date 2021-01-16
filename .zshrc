export PATH=$HOME/go/bin:$HOME/.local/bin:$HOME/.config/composer/vendor/bin:/usr/local/bin:/snap/bin:$PATH
export N_PREFIX="$HOME/.n"; [[ :$PATH: == *":$N_PREFIX/bin:"* ]] || PATH+=":$N_PREFIX/bin"
export ZPLUG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}/zplug"

# Init zplug
source ~/.config/zplug/init.zsh
zplug "junegunn/fzf", as:command, hook-build:"./install --bin", use:"bin/{fzf-tmux,fzf}"
zplug "romkatv/powerlevel10k", as:theme, depth:1
zplug "wfxr/forgit"
zplug "zsh-users/zsh-syntax-highlighting", defer:2

# Install plugins
if ! zplug check --verbose; then
    printf "Install? [y/N]: "
    if read -q; then
        echo; zplug install
    fi
fi

# Load zplug
zplug load # --verbose

source $ZPLUG_HOME/repos/junegunn/fzf/shell/key-bindings.zsh
source $ZPLUG_HOME/repos/junegunn/fzf/shell/completion.zsh

# User configuration
export LANG=en_US.UTF-8
export EDITOR="nvim"

source ~/.zaliases

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
