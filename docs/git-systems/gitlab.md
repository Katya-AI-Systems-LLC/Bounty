# GitLab Configuration

## Overview

GitLab is a complete DevOps platform that provides Git repository management, CI/CD, and more.

## Setup

### 1. Create Project

1. Go to https://gitlab.com
2. Click "New project"
3. Fill in project details
4. Click "Create project"

### 2. Add Remote

```bash
git remote add gitlab https://gitlab.com/username/bugbounty-hunter.git
```

Or using SSH:
```bash
git remote add gitlab git@gitlab.com:username/bugbounty-hunter.git
```

### 3. Push to GitLab

```bash
git push gitlab main
```

## GitLab CI/CD

GitLab CI/CD configuration is in `.gitlab-ci.yml`:

```yaml
stages:
  - build
  - test
  - deploy

build:
  stage: build
  script:
    - flutter build apk
```

## Features

- **CI/CD**: Built-in CI/CD pipelines
- **Container Registry**: Docker image registry
- **Package Registry**: Package management
- **Wiki**: Documentation wiki
- **Issues**: Issue tracking
- **Merge Requests**: Code review
- **Snippets**: Code snippets
- **Pages**: Static site hosting

## Best Practices

1. Use merge request templates
2. Enable merge request approvals
3. Set up CI/CD pipelines
4. Use protected branches
5. Enable security scanning
6. Use GitLab Pages for documentation

## Authentication

### Personal Access Token

1. Go to Preferences > Access Tokens
2. Create new token
3. Use token in Git operations

### SSH Keys

1. Generate SSH key
2. Add to GitLab: Settings > SSH Keys
3. Use SSH URL for remotes

## Resources

- [GitLab Documentation](https://docs.gitlab.com)
- [GitLab CI/CD](https://docs.gitlab.com/ee/ci/)
- [GitLab API](https://docs.gitlab.com/ee/api/)

