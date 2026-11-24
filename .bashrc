# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# XDG Base Directory Cleanups
#
# Claude Code & MCP
export CLAUDE_CONFIG_DIR="$HOME/.config/claude"
export MCP_AUTH_CONFIG_DIR="$HOME/.config/mcp-auth"
# Gemini & Antigravity IDE
export GEMINI_CONFIG_HOME="$HOME/.config/gemini"
export ANTIGRAVITY_DATA_DIR="$HOME/.local/share/antigravity"
# Crawl (Dungeon Crawl Stone Soup)
export CRAWL_DIR="$HOME/.config/crawl"
# VS Code / Codium / Cursor alternative setups
export VSCODE_PORTABLE="$HOME/.local/share/vscode-portable"

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc
. "$HOME/.config/godotenv/env" # Added by GodotEnv


# Added by Antigravity CLI installer
export PATH="/home/mccheesy/.local/bin:$PATH"

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/a206730145/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

. "$HOME/.local/share/../bin/env"
