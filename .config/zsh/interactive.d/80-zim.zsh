# Zim initialization (interactive only)

ZIM_HOME="${ZIM_HOME:-$XDG_DATA_HOME/zim}"

# Download zimfw plugin manager if missing.
if [[ ! -e ${ZIM_HOME}/zimfw.zsh ]]; then
  curl -fsSL --create-dirs -o ${ZIM_HOME}/zimfw.zsh \
      https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
fi

zstyle ':zim:completion' dumpfile $XDG_CACHE_HOME/zsh/zcompdump
zstyle ':completion::complete:*' cache-path $XDG_CACHE_HOME/zsh/zcompcache

# Initialize zimfw and generate init.zsh if needed
if [[ ! -e ${ZIM_HOME}/init.zsh ]]; then
  source ${ZIM_HOME}/zimfw.zsh init
fi


# Load zim modules
if [[ -r "${ZIM_HOME}/init.zsh" ]]; then
  source "${ZIM_HOME}/init.zsh"
  # Register compdef for dots after completion system is ready
  if type compdef &>/dev/null; then
    compdef _git config
  fi
fi

bindkey -M viins '^F' forward-word
bindkey -M viins '^B' backward-word
bindkey -M viins '^E' end-of-line

bindkey '^K' history-substring-search-up
bindkey '^J' history-substring-search-down
bindkey -M vicmd 'k' history-substring-search-up
bindkey -M vicmd 'j' history-substring-search-down
