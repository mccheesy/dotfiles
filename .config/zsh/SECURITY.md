# Security Guidelines for Zsh Configuration

## 🚨 **CRITICAL: Before Pushing to GitHub**

This configuration has been audited and sanitized for public repositories. Follow these guidelines to maintain security:

### ✅ **Safe to Commit (Public Repository)**
- `.zshenv` - Generic environment setup (sanitized)
- `.zshrc` - Main configuration entry point
- `core/` - Core zsh configuration files
- `os/` - Platform-specific configurations
- `aliases.zsh` - Public aliases and shortcuts
- `functions.zsh` - Public utility functions
- `plugins/` - Third-party plugins (git submodules)
- `scripts/` - Installation and utility scripts
- `.gitignore` - Comprehensive ignore rules
- `*.template` files - Sanitized templates

### ❌ **NEVER Commit (Contains Personal/Work Data)**
- `local.zsh` - Device-specific configuration (auto-ignored)
- `.zsh_history` - Shell history (auto-ignored)
- `.zsh_sessions/` - Session data (auto-ignored)
- Any files matching patterns in `.gitignore`

### 🔒 **Sensitive Information Moved to `local.zsh`**
The following information has been moved to `local.zsh` (which is git-ignored):

1. **AWS Account Information**
   ```bash
   export CPL_ARN="arn:aws:iam::ACCOUNT-ID:role/ROLE-NAME"
   export CPL_DURATION=14400
   ```

2. **Employee/User IDs**
   ```bash
   if [[ "$(id -F)" -eq "YOUR-EMPLOYEE-ID" ]]; then
   ```

3. **Company-Specific References**
   - Internal system names
   - VPN endpoints
   - Server hostnames
   - Project identifiers

## 🛡️ **Security Best Practices**

### **For Work Environments:**
1. **Copy `local.zsh.template` to `local.zsh`**
2. **Customize with your actual work credentials**
3. **Never commit `local.zsh` to any repository**
4. **Use environment variables or secure credential storage**

### **For Personal Use:**
1. **Review all configurations before committing**
2. **Use the template system for sensitive data**
3. **Keep personal tokens in environment variables**
4. **Consider using `keychain` or similar tools for secrets**

### **Multi-Machine Setup:**
1. **Each machine has its own `local.zsh`**
2. **Use the template as a starting point**
3. **Customize per machine type (work/personal/server)**

## 🔍 **Regular Security Audits**

Run these commands periodically to check for leaks:

```bash
# Search for potential sensitive patterns
grep -r "arn:aws" ~/.config/zsh/ --exclude-dir=.git
grep -r "@.*\.com" ~/.config/zsh/ --exclude-dir=.git
grep -r "password\|secret\|key\|token" ~/.config/zsh/ --exclude-dir=.git

# Check what would be committed
git status --porcelain
git diff --cached
```

## 📋 **Checklist Before Push**

- [ ] No AWS ARNs or account IDs in tracked files
- [ ] No employee IDs or personal identifiers
- [ ] No company-specific hostnames or URLs
- [ ] No API keys or tokens
- [ ] `local.zsh` contains all sensitive data
- [ ] `.gitignore` is comprehensive and up-to-date
- [ ] Templates are sanitized and generic

## 🆘 **If You Accidentally Commit Secrets**

1. **Immediate action** - Revoke/rotate compromised credentials
2. **Remove from git history** using `git filter-branch` or BFG
3. **Force push** to overwrite remote history
4. **Review and update** security practices

Remember: **Once pushed to GitHub, consider any secrets compromised** even if later removed.