export PATH=$HOME/.local/bin:$HOME/.config/composer/vendor/bin:/usr/local/bin:/snap/bin:$PATH
export ZSH=$HOME/.oh-my-zsh

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

ZSH_THEME='avit'
source $ZSH/oh-my-zsh.sh

# User configuration

export LANG=en_US.UTF-8
export SSH_KEY_PATH="~/.ssh/rsa_id"
export EDITOR="nvim"

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

source ~/.zaliases
