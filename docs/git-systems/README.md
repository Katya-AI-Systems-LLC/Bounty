# Git Systems Configuration

This directory contains documentation and configuration files for various Git hosting services.

## Supported Git Systems

### International
- **GitHub** - https://github.com
- **GitLab** - https://gitlab.com
- **Bitbucket** - https://bitbucket.org
- **Gitea** - https://gitea.com
- **Codeberg** - https://codeberg.org
- **Forgejo** - https://forgejo.org
- **SourceHut** - https://sourcehut.org
- **NotABug** - https://notabug.org
- **Savannah** - https://savannah.gnu.org

### Russian (Отечественные)
- **GitVerse** - https://gitverse.ru
- **GitFlic** - https://gitflic.ru
- **SourceCraft** - https://sourcecraft.ru

### Self-hosted
- Custom Git servers

## Configuration Files

All configuration files are located in `.git/config.*`:

- `.git/config.github` - GitHub configuration
- `.git/config.gitlab` - GitLab configuration
- `.git/config.bitbucket` - Bitbucket configuration
- `.git/config.gitea` - Gitea configuration
- `.git/config.codeberg` - Codeberg configuration
- `.git/config.forgejo` - Forgejo configuration
- `.git/config.sourcehut` - SourceHut configuration
- `.git/config.notabug` - NotABug configuration
- `.git/config.savannah` - Savannah configuration
- `.git/config.gitverse` - GitVerse configuration (Russian)
- `.git/config.gitflic` - GitFlic configuration (Russian)
- `.git/config.sourcecraft` - SourceCraft configuration (Russian)
- `.git/config.selfhosted` - Self-hosted configuration

## Setup

### Automatic Setup

Use the provided scripts to automatically setup all remotes:

**Linux/macOS:**
```bash
chmod +x scripts/setup_git_remotes.sh
./scripts/setup_git_remotes.sh
```

**Windows:**
```powershell
.\scripts\setup_git_remotes.ps1
```

### Manual Setup

1. Copy the appropriate config file to `.git/config`
2. Update the URLs with your username and project name
3. Add the remote:
   ```bash
   git remote add <name> <url>
   ```

## Usage

### Push to All Remotes

**Linux/macOS:**
```bash
chmod +x scripts/push_to_all.sh
./scripts/push_to_all.sh
```

**Windows:**
```powershell
.\scripts\push_to_all.ps1
```

### Push to Specific Remote

```bash
git push github main
git push gitlab main
git push gitverse main
git push gitflic main
git push sourcecraft main
```

### Sync All Remotes

**Linux/macOS:**
```bash
chmod +x scripts/sync_all_remotes.sh
./scripts/sync_all_remotes.sh
```

## Git Hooks

### Install Hooks

**Linux/macOS:**
```bash
chmod +x scripts/install_git_hooks.sh
./scripts/install_git_hooks.sh
```

**Windows:**
```powershell
.\scripts\install_git_hooks.ps1
```

### Available Hooks

- `pre-commit` - Run checks before commit
- `pre-push` - Run checks before push
- `commit-msg` - Validate commit messages
- `post-merge` - Run tasks after merge
- `post-checkout` - Run tasks after checkout
- `post-rewrite` - Run tasks after rebase/amend
- And many more...

## Git Attributes

The `.git/attributes` file contains configuration for:
- Line ending normalization
- Text file detection
- Binary file handling
- Language-specific settings

## Best Practices

1. **Use Conventional Commits**: Follow the conventional commits format
2. **Run Hooks**: Install and use Git hooks for quality checks
3. **Sync Regularly**: Keep all remotes in sync
4. **Backup**: Use multiple remotes for backup
5. **Documentation**: Keep documentation up to date

## Troubleshooting

### Remote Already Exists

If a remote already exists, update it:
```bash
git remote set-url <name> <new-url>
```

### Authentication Issues

For private repositories, use SSH or tokens:
```bash
# SSH
git remote set-url <name> git@github.com:username/repo.git

# Token
git remote set-url <name> https://token@github.com/username/repo.git
```

### Large Files

If you have large files, consider using Git LFS:
```bash
git lfs install
git lfs track "*.large"
```

## Additional Resources

- [Git Documentation](https://git-scm.com/doc)
- [GitHub Documentation](https://docs.github.com)
- [GitLab Documentation](https://docs.gitlab.com)
- [GitVerse Documentation](https://gitverse.ru/docs)
- [GitFlic Documentation](https://gitflic.ru/docs)
- [SourceCraft Documentation](https://sourcecraft.ru/docs)
