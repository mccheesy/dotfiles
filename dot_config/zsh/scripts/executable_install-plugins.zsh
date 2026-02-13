#!/usr/bin/env zsh
# Automated plugin installation script for bare git repository setup

cd "$HOME" || { echo "Error: Cannot access home directory"; exit 1; }

# Verify bare git repository setup
if [[ ! -d "$DOTFILES_DIR" ]]; then
    echo "Error: Dotfiles git directory not found: $DOTFILES_DIR"
    exit 1
fi

echo "Installing zsh plugins as git submodules (bare repo setup)..."

# Essential plugins (performance-critical)
plugins=(
    "zsh-users/zsh-syntax-highlighting"
    "zsh-users/zsh-autosuggestions"
    "zsh-users/zsh-completions"
    "zsh-users/zsh-history-substring-search"
)

# Your additional plugins from previous config
plugins+=(
    "wfxr/forgit"                    # Git utilities with fzf
    "mafredri/zsh-async"            # Async dependency for pure theme
    "sindresorhus/pure"             # Pure theme
)

# Optional modern alternatives (uncomment to enable)
# plugins+=(
#     "Aloxaf/fzf-tab"                # Enhanced tab completion with fzf
#     "zdharma-continuum/fast-syntax-highlighting"  # Faster alternative
# )

# Create plugins directory if it doesn't exist
mkdir -p ".config/zsh/plugins"

for plugin in $plugins; do
    local name="${plugin##*/}"
    echo "Installing $name..."
    git --git-dir="$DOTFILES_DIR" --work-tree="$HOME" submodule add "https://github.com/$plugin.git" ".config/zsh/plugins/$name" 2>/dev/null || \
        echo "  $name already exists (skipping)"
done

# Initialize and update submodules
echo "Initializing submodules..."
git --git-dir="$DOTFILES_DIR" --work-tree="$HOME" submodule update --init --recursive

echo ""
echo "✓ Installation complete!"
echo "📋 Next steps:"
echo "  1. Commit changes: git --git-dir=\"$DOTFILES_DIR\" --work-tree=\"$HOME\" add .config/zsh/plugins"
echo "  2. Commit: git --git-dir=\"$DOTFILES_DIR\" --work-tree=\"$HOME\" commit -m 'Add zsh plugins as submodules'"
echo "  3. Install fzf separately: brew install fzf"
echo "  4. Restart your shell to load plugins"