# GitHub Configuration

## Overview

GitHub is the world's largest code hosting platform for version control and collaboration.

## Setup

### 1. Create Repository

1. Go to https://github.com
2. Click "New repository"
3. Fill in repository details
4. Click "Create repository"

### 2. Add Remote

```bash
git remote add github https://github.com/username/bugbounty-hunter.git
```

Or using SSH:
```bash
git remote add github git@github.com:username/bugbounty-hunter.git
```

### 3. Push to GitHub

```bash
git push github main
```

## GitHub Actions

GitHub Actions workflow files are located in `.github/workflows/`:

- `.github/workflows/build.yml` - Build workflow
- `.github/workflows/test.yml` - Test workflow
- `.github/workflows/deploy.yml` - Deploy workflow

## Features

- **Issues**: Track bugs and feature requests
- **Pull Requests**: Code review and collaboration
- **Actions**: CI/CD automation
- **Packages**: Package registry
- **Pages**: Static site hosting
- **Discussions**: Community discussions
- **Wiki**: Documentation wiki
- **Projects**: Project management

## Best Practices

1. Use branch protection rules
2. Enable required status checks
3. Use pull request templates
4. Set up GitHub Actions for CI/CD
5. Use issue and PR templates
6. Enable Dependabot for security updates

## Authentication

### Personal Access Token

1. Go to Settings > Developer settings > Personal access tokens
2. Generate new token
3. Use token in Git operations:
   ```bash
   git remote set-url github https://token@github.com/username/repo.git
   ```

### SSH Keys

1. Generate SSH key:
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   ```
2. Add to GitHub: Settings > SSH and GPG keys
3. Use SSH URL for remotes

## Resources

- [GitHub Documentation](https://docs.github.com)
- [GitHub Actions](https://docs.github.com/en/actions)
- [GitHub API](https://docs.github.com/en/rest)

