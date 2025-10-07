# Zsh Configuration Architecture Guide

> **Performance-optimized, cross-platform zsh configuration with modular design**

## 🏗️ Architecture Overview

This configuration uses a **modular, performance-first** approach designed for maintainability and cross-platform compatibility. The architecture separates concerns into logical components and uses smart loading strategies to optimize shell startup time.

### **Core Design Principles:**
- 🚀 **Performance**: Lazy loading, caching, and minimal initialization
- 🌐 **Cross-platform**: Automatic OS detection and platform-specific configs
- 🔧 **Maintainability**: Clear separation of concerns and modular structure
- 📦 **Modern tooling**: Git submodules for plugin management, XDG compliance

## 📁 Directory Structure & Organization

```
~/.config/zsh/
├── .zshenv                   # Environment setup & cross-platform detection
├── .zshrc                    # Main initialization and entry point
├── aliases.zsh               # Personal aliases and shortcuts
├── functions.zsh             # Personal functions and utilities
├── local.zsh.template        # Template for device-specific config
├── local.zsh                 # Device-specific config (created from template, NOT TRACKED)
├── core/
│   ├── options.zsh           # Zsh behavior and performance settings
│   ├── completion.zsh        # Fast completion with intelligent caching
│   └── interactive.zsh       # Plugin loading and interactive features
├── os/
│   ├── macos.zsh             # macOS-specific configurations
│   └── linux.zsh             # Linux-specific configurations
├── plugins/
│   ├── manager.zsh           # Git submodule plugin management system
│   ├── pure/                 # Pure prompt (git submodule)
│   ├── zsh-autosuggestions/  # Auto-suggestions (git submodule)
│   └── [other plugins]/      # Additional plugins as git submodules
└── scripts/
    └── install-plugins.zsh   # Automated plugin installation
```

## 🔄 Loading Sequence & Flow

### **1. Environment Setup (`.zshenv`)**
- **Always loaded first** by zsh (login + interactive shells)
- Sets up XDG directories, OS detection, and base environment
- Configures PATH, Homebrew detection, and core variables
- **Safe to source multiple times** (idempotent operations)

### **2. Core Initialization (`.zshrc`)**
- Entry point that orchestrates the loading sequence
- Loads core configurations in performance-optimized order
- Conditionally loads interactive features only when needed

### **3. Interactive Features (`core/interactive.zsh`)**
- **Only loads for interactive shells** (performance optimization)
- Sources environment if missing (handles login vs interactive differences)
- Loads plugins in priority order (critical → non-critical)

## 🎛️ How to Customize & Extend

### **Adding Personal Aliases**
```bash
# Edit aliases.zsh - organized by category
edit ~/.config/zsh/aliases.zsh

# Example categories:
# - Git shortcuts
# - Directory navigation
# - Modern tool replacements (eza, bat, fd)
# - Docker shortcuts
# - Work-specific commands
```

### **Adding Personal Functions**
```bash
# Edit functions.zsh - complex operations and utilities
edit ~/.config/zsh/functions.zsh

# Examples:
# - Git workflow automation
# - Development environment setup
# - System maintenance tasks
```

### **Device-Specific Configuration**
```bash
# Create local.zsh from template for machine-specific settings
setup-local-config

# Add work vs personal differentiation:
export WORK_MACHINE=true
alias work-vpn="connect-to-work-vpn"
```

### **Adding New Plugins**
```bash
# Use the plugin manager functions:
install_plugin "user/repo-name" "plugin-name"
# OR manually add as git submodule:
cd ~ && git --git-dir="~/.config/dotfiles" --work-tree="~" \
  submodule add https://github.com/user/repo.git .config/zsh/plugins/repo-name

# Then load in core/interactive.zsh:
load_plugin "repo-name" false  # false = immediate load
load_plugin "repo-name" true   # true = lazy load
```

### **OS-Specific Customization**
```bash
# Add to os/macos.zsh or os/linux.zsh
# Examples:
# - Platform-specific aliases
# - Package manager shortcuts
# - Desktop environment integration
# - Hardware-specific settings
```

## ⚡ Performance Features

### **Smart Loading Strategy**
- **Critical plugins** (syntax highlighting, autosuggestions): Load immediately
- **Non-critical plugins** (completions, utilities): Lazy load asynchronously
- **OS configs**: Load only for current platform
- **Interactive features**: Skip entirely for non-interactive shells

### **Intelligent Caching**
- **Completion cache**: 24-hour refresh cycle at `~/.cache/zsh/completion-cache`
- **PATH optimization**: `typeset -gU` prevents duplicates
- **Homebrew detection**: Cached per OS, only runs once per session

### **Minimal Initialization**
- **Skip global compinit**: Faster startup via `skip_global_compinit=1`
- **Conditional sourcing**: Only load what's needed for current context
- **Environment failsafe**: Auto-source `.zshenv` if variables missing

## 🔌 Plugin Management System

### **Git Submodule Approach**
- **Version controlled**: Plugins tracked as specific commits
- **No external dependencies**: No zplug, oh-my-zsh, or other frameworks
- **Bare repository integration**: Works with dotfiles bare repo setup
- **Easy updates**: `update-plugins` updates all at once

### **Plugin Management Functions**
```bash
# Use the install script (recommended for beginners)
scripts/install-plugins.zsh

# Or use individual functions (for advanced users)
install_plugin "repo" "name"  # Install new plugin as submodule
update_plugins               # Update all plugins to latest
list_plugins                # Show installed plugins with status
clean_plugins               # Clear caches and rebuild completions
```

## 🎨 Prompt Configuration

### **Pure Prompt Setup**
- **Lambda symbol** (λ) instead of default $
- **Git status colors**: Green (clean) / Red (dirty)
- **Remote sync indicators**: ↑↓ arrows for ahead/behind status
- **Execution time**: Shows for commands longer than 2 seconds
- **Asynchronous**: Non-blocking git status updates

### **Prompt Customization**
```bash
# In core/interactive.zsh:
export PURE_PROMPT_SYMBOL="λ"        # Change prompt symbol
export PURE_GIT_PULL=1               # Show remote indicators
export PURE_CMD_MAX_EXEC_TIME=2      # Execution time threshold
```

## 🛠️ Maintenance & Troubleshooting

### **Common Tasks**
```bash
# Rebuild completions after changes
rm -rf ~/.cache/zsh/.zcompdump* && exec zsh

# Update all plugins
update-plugins

# Check plugin status
list-plugins

# Performance testing
time (exec zsh -i -c exit)  # Test startup time
```

### **Debugging Issues**
```bash
# Verbose loading (shows each step)
zsh -x -i -c exit

# Check environment variables
env | grep -E "(ZDOTDIR|ZSHCONFIG_OS|HOMEBREW_PREFIX)"

# Test individual components
source ~/.config/zsh/core/interactive.zsh
```

## 📦 Dependencies & Requirements

### **Required**
- **Zsh 5.0+**: Modern zsh features and performance
- **Git**: For plugin management via submodules

### **Optional (Enhanced Experience)**
- **Modern CLI tools**: eza, bat, fd, rg (aliases with fallbacks)
- **fzf**: Fuzzy finding and enhanced navigation
- **Homebrew**: Package management (auto-detected)

### **Supported Platforms**
- **macOS**: Full support with Homebrew integration
- **Linux**: Full support with distribution detection
- **Terminal compatibility**: WezTerm, iTerm2, Terminal.app, VSCode, SSH

---

## 🚀 Quick Start

1. **Source configuration**: Open new terminal (auto-loads)
2. **Install plugins**: `scripts/install-plugins.zsh`
3. **Customize**: Edit `aliases.zsh`, `functions.zsh`, or `local.zsh`
4. **Platform-specific**: Add to appropriate `os/` file

The architecture is designed to be intuitive, performant, and easily extensible for your workflow needs.

## 🔧 Key Features

### **Cross-Platform Support**
- Automatic OS detection (`$ZSHCONFIG_OS`)
- Platform-specific Homebrew paths
- OS-appropriate aliases and tools

### **Git Submodule Plugin Management**
- No external dependencies (no zplug, oh-my-zsh)
- Version-controlled plugins via git submodules
- Plugins stored in `~/.config/zsh/plugins/`
- Simple update mechanism

### **Modern Tool Integration**
- Aliases for modern CLI tools (eza, bat, fd, rg)
- Fallbacks to standard tools if unavailable
- Enhanced file listing and navigation

## � Available Functions

### **Plugin Management**
```bash
install-zsh-plugins      # Install essential plugins as submodules
update-plugins          # Update all plugin submodules
list-plugins           # Show installed plugins with status
clean-zsh             # Clear completion cache
```

### **Configuration Management**
```bash
edit-zsh [section]     # Quick edit config sections (aliases, functions, etc.)
setup-local-config    # Create local.zsh from template
sysinfo               # Display system configuration
zsh-bench [n]         # Benchmark startup time
backup-zsh            # Create timestamped backup
refresh-zsh           # Rebuild completions
```

### **Navigation (if fzf installed)**
```bash
fcd                   # Fuzzy directory navigation
fh                    # Fuzzy history search
vf                    # Fuzzy file finder with neovim
```