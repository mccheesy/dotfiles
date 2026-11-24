# .bash_profile

# Get the aliases and functions
if [ -f ~/.bashrc ]; then
    . ~/.bashrc
fi

# User specific environment and startup programs
export PATH="$XDG_DATA_DIR/dotnet:$PATH"
export DOTNET_ROOT="$XDG_DATA_DIR/dotnet"


# Added by Toolbox App
export PATH="$XDG_DATA_DIR/JetBrains/Toolbox/scripts:$PATH"



# Added by Antigravity CLI installer
export PATH="/home/mccheesy/.local/bin:$PATH"

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/a206730145/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

. "$HOME/.local/share/../bin/env"
