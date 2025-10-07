# Enhanced git submodule plugin manager with performance focus

typeset -gA ZPLUGINS
# For bare git repo with work-tree at $HOME, plugins are stored in home directory
PLUGINS_DIR="$HOME/.config/zsh/plugins"

# Fast plugin loading function
load_plugin() {
    local plugin_name="$1"
    local lazy="${2:-false}"
    local plugin_dir="$PLUGINS_DIR/$plugin_name"

    # Early return if plugin doesn't exist
    [[ ! -d "$plugin_dir" ]] && return 1

    # Store plugin location
    ZPLUGINS[$plugin_name]="$plugin_dir"

    local load_func() {
        # Smart plugin file detection (performance optimized)
        local plugin_files=(
            "$plugin_dir/$plugin_name.plugin.zsh"
            "$plugin_dir/$plugin_name.zsh"
            "$plugin_dir/zsh-$plugin_name.zsh"
            "$plugin_dir"/*.plugin.zsh(N[1])
            "$plugin_dir"/*.zsh(N[1])
        )

        local plugin_file
        for plugin_file in $plugin_files; do
            [[ -f "$plugin_file" ]] && { source "$plugin_file"; break }
        done
    }

    if [[ "$lazy" == "true" ]]; then
        # Asynchronous loading for non-critical plugins
        load_func &!
    else
        # Immediate loading for critical plugins
        load_func
    fi
}

# Plugin installation via git submodules
install_plugin() {
    local repo="$1"
    local plugin_name="${2:-${repo##*/}}"

    if [[ ! -d "$PLUGINS_DIR/$plugin_name" ]]; then
        echo "Installing $plugin_name as submodule..."
        # For bare repo with work-tree at $HOME, use relative path from $HOME
        (cd "$HOME" && git --git-dir="$DOTFILES_DIR" --work-tree="$HOME" submodule add "https://github.com/$repo.git" ".config/zsh/plugins/$plugin_name")
        (cd "$HOME" && git --git-dir="$DOTFILES_DIR" --work-tree="$HOME" submodule update --init --recursive)
    fi
}

# Bulk update all plugins
update_plugins() {
    echo "Updating plugin submodules..."
    if [[ -d "$DOTFILES_DIR" ]]; then
        (cd "$HOME" && git --git-dir="$DOTFILES_DIR" --work-tree="$HOME" submodule update --remote --merge)
        echo "Plugins updated successfully!"
    else
        echo "Error: Dotfiles git directory not found ($DOTFILES_DIR)"
        return 1
    fi
}

# Clean plugin cache and rebuild completions
clean_plugins() {
    echo "Cleaning plugin cache..."
    rm -rf "$ZCACHEDIR"/{.zcompdump*,completion-cache}
    mkdir -p "$ZCACHEDIR"
    echo "Cache cleaned. Restart shell for changes to take effect."
}

# List installed plugins with status
list_plugins() {
    echo "Installed plugins:"
    if [[ -d "$PLUGINS_DIR" ]]; then
        for plugin_dir in "$PLUGINS_DIR"/*(/N); do
            local plugin_name="${plugin_dir:t}"
            local status="✓ loaded"
            [[ -z "${ZPLUGINS[$plugin_name]}" ]] && status="✗ not loaded"
            printf "  %-30s %s\n" "$plugin_name" "$status"
        done
    else
        echo "  No plugins directory found. Run 'install-zsh-plugins' first."
    fi
}