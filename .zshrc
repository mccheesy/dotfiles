export PATH=$HOME/go/bin:$HOME/.local/bin:$HOME/.config/composer/vendor/bin:/usr/local/bin:/snap/bin:$PATH
export ZSH=$HOME/.oh-my-zsh

plugins=(
    git
    docker
    docker-compose
)

#ZSH_THEME='terminalparty'
ZSH_THEME='typewritten'
#TYPEWRITTEN_CURSOR="block"
#TYPEWRITTEN_MULTILINE=true
#ZSH_THEME='spaceship'
source $ZSH/oh-my-zsh.sh

# User configuration

export LANG=en_US.UTF-8
export EDITOR="nvim"

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

source ~/.zaliases
