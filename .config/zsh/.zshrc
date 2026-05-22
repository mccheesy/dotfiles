export HISTSIZE=10000
export SAVEHIST=9000

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

for f in $ZDOTDIR/interactive.d/*.zsh; do
  [ -r "$f" ] && . "$f"
done

# VSCode shell integration (MUST load after Zim init to avoid duplicate compinit)
# Only load in VS Code terminal
if [[ "$TERM_PROGRAM" == "vscode" ]]; then
    # Load VS Code shell integration
    local vscode_integration="/Applications/Visual Studio Code.app/Contents/Resources/app/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-rc.zsh"
    if [[ -r "$vscode_integration" ]]; then
        . "$vscode_integration" 2>/dev/null || true
    fi
fi

export HISTFILE="$XDG_CACHE_HOME/zsh/history"