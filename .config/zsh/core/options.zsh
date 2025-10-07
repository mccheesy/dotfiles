# Zsh options optimized for performance and usability
setopt AUTO_CD                    # Auto change directory
setopt GLOB_DOTS                  # Include dotfiles in globs
setopt HIST_IGNORE_DUPS          # Ignore duplicate history entries
setopt HIST_IGNORE_SPACE         # Ignore commands starting with space
setopt SHARE_HISTORY             # Share history between sessions
setopt EXTENDED_HISTORY          # Save timestamps in history
setopt INC_APPEND_HISTORY        # Append to history incrementally
setopt HIST_EXPIRE_DUPS_FIRST    # Expire duplicate entries first
setopt HIST_FIND_NO_DUPS         # Don't show duplicates in search
setopt HIST_REDUCE_BLANKS        # Remove extra blanks from history
setopt CORRECT                   # Enable command correction
setopt NO_CASE_GLOB             # Case insensitive globbing
setopt NUMERIC_GLOB_SORT        # Sort globs numerically