# Performance-optimized user functions

# Plugin management functions
install-zsh-plugins() {
    "$ZDOTDIR/scripts/install-plugins.zsh"
}

update-plugins() {
    update_plugins
}

list-plugins() {
    list_plugins
}

clean-zsh() {
    clean_plugins
}

# System information
sysinfo() {
    echo "OS: $ZSHCONFIG_OS"
    echo "Homebrew: ${HOMEBREW_PREFIX:-not found}"
    echo "Dotfiles: $DOTFILES_DIR"
    echo "Zsh config: $ZDOTDIR"
    echo "Shell: $SHELL ($ZSH_VERSION)"
    command -v brew >/dev/null && echo "Brew: $(brew --version | head -1)"
}

# Fast directory navigation with fzf (if available)
if command -v fzf >/dev/null; then
    fcd() {
        local dir
        dir=$(find ${1:-.} -type d 2>/dev/null | fzf +m) && cd "$dir"
    }

    # Enhanced history search
    fh() {
        local cmd
        cmd=$(fc -ln 1 | fzf +m) && eval "$cmd"
    }
fi

# Quick edit zsh config files
edit-zsh() {
    local file="${1:-.zshrc}"
    case "$file" in
        env|environment) file=".zshenv" ;;
        main|rc|zshrc) file=".zshrc" ;;
        interactive|int) file="core/interactive.zsh" ;;
        aliases|alias) file="aliases.zsh" ;;
        functions|func) file="functions.zsh" ;;
        local|device)
            if [[ ! -f "$ZDOTDIR/local.zsh" ]]; then
                echo "local.zsh doesn't exist. Run 'setup-local-config' to create it from template."
                return 1
            fi
            file="local.zsh" ;;
        template) file="local.zsh.template" ;;
        plugins|plugin) file="plugins/manager.zsh" ;;
        options|opt) file="core/options.zsh" ;;
        completion|comp) file="core/completion.zsh" ;;
        macos|mac) file="os/macos.zsh" ;;
        linux) file="os/linux.zsh" ;;
        *) ;;
    esac
    ${EDITOR:-vim} "$ZDOTDIR/$file"
}

# Benchmark zsh startup time
zsh-bench() {
    local iterations=${1:-5}
    echo "Benchmarking zsh startup time ($iterations iterations):"
    for i in {1..$iterations}; do
        time zsh -i -c exit 2>&1 | grep "zsh -i -c exit"
    done
}

# Quick backup of current zsh config
backup-zsh() {
    local backup_dir="$HOME/zsh_backup_$(date +%Y%m%d_%H%M%S)"
    echo "Backing up zsh config to $backup_dir"
    cp -r "$ZDOTDIR" "$backup_dir"
    echo "Backup complete: $backup_dir"
}

# Cleanup old completion dumps and cache
refresh-zsh() {
    echo "Refreshing zsh completions and cache..."
    rm -rf "$ZCACHEDIR"/.zcompdump* "$ZCACHEDIR"/completion-cache
    echo "Cache cleared. Restart shell or run 'rehash' to rebuild."
}

# Find and source a file if it exists
source_if_exists() {
    [[ -r "$1" ]] && source "$1"
}

# Create directory and cd into it
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Local configuration management
setup-local-config() {
    local config_file="$ZDOTDIR/local.zsh"
    local template_file="$ZDOTDIR/local.zsh.template"

    if [[ ! -f "$config_file" ]]; then
        if [[ -f "$template_file" ]]; then
            echo "Creating local.zsh from template..."
            cp "$template_file" "$config_file"
            echo "✓ Created: $config_file"
            echo "  Edit this file to customize for your environment"
        else
            echo "❌ Template not found: $template_file"
            return 1
        fi
    else
        echo "✓ Local config already exists: $config_file"
    fi
}

# Extract various archive formats
extract() {
    if [[ -f "$1" ]]; then
        case "$1" in
            *.tar.bz2) tar xjf "$1" ;;
            *.tar.gz) tar xzf "$1" ;;
            *.bz2) bunzip2 "$1" ;;
            *.rar) unrar x "$1" ;;
            *.gz) gunzip "$1" ;;
            *.tar) tar xf "$1" ;;
            *.tbz2) tar xjf "$1" ;;
            *.tgz) tar xzf "$1" ;;
            *.zip) unzip "$1" ;;
            *.Z) uncompress "$1" ;;
            *.7z) 7z x "$1" ;;
            *) echo "'$1' cannot be extracted via extract()" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}

# Git functions (from old config)
git_cleanup() {
    if [[ "$#" -ne 1 ]]; then
        echo "You must provide the name of the branch to compare against"
        return 1
    fi
    git branch --merged ${1-develop} | grep -v "(^\*|master|develop)" | xargs -r git branch -d
}

gh_purge_failed_runs() {
    # Try to extract the GitHub org and repo from the git remote URL
    local remote_url
    remote_url=$(git remote get-url origin 2>/dev/null)

    if [[ -z $remote_url ]]; then
        echo "❌ Unable to get remote URL. Are you in a GitHub repo?"
        return 1
    fi

    # Extract org and repo using Zsh parameter substitution and regex
    local account repo
    if [[ "$remote_url" =~ github\.com[:/]([^/]+)/([^/]+)(\.git)?$ ]]; then
        account=${match[1]}
        repo=${match[2]%.git}
    else
        echo "❌ Could not parse GitHub remote URL: $remote_url"
        return 1
    fi

    echo "📦 Repository detected: $account/$repo"
    echo "🔍 Fetching failed workflow runs..."

    gh api "repos/$account/$repo/actions/runs" --paginate \
        | jq -r '.workflow_runs[] | select(.conclusion == "failure") | .id' \
        | while read -r run_id; do
            echo "🗑️ Deleting failed run ID: $run_id"
            gh run delete "$run_id" -R "$account/$repo"
        done
}

# Neovim fuzzy finder function (from old config)
vf() {
    command -v fzf >/dev/null || echo "fzf not installed; try \`brew install fzf\`" && return
    local files
    files=$(fzf)
    if [[ -n $files ]]; then
        nvim -- $files
        print -l $files[1]
    fi
}
