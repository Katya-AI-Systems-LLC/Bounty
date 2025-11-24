# 🔗 Полная настройка всех Git систем

## Быстрая настройка всех remotes

### Скрипт для автоматической настройки

```bash
# Linux/macOS
./scripts/setup-all-remotes.sh

# Windows
.\scripts\setup-all-remotes.ps1
```

## Международные платформы

### GitHub
```bash
git remote add github https://github.com/username/bugbounty-hunter.git
```

### GitLab
```bash
git remote add gitlab https://gitlab.com/username/bugbounty-hunter.git
```

### Bitbucket
```bash
git remote add bitbucket https://bitbucket.org/username/bugbounty-hunter.git
```

## Российские платформы

### SourceCraft
```bash
git remote add sourcecraft https://sourcecraft.ru/username/bugbounty-hunter.git
```

### GitFlic
```bash
git remote add gitflic https://gitflic.ru/username/bugbounty-hunter.git
```

### GitVerse
```bash
git remote add gitverse https://gitverse.ru/username/bugbounty-hunter.git
```

## Международные (другие страны)

### Gitee (Китай)
```bash
git remote add gitee https://gitee.com/username/bugbounty-hunter.git
```

### Coding.net (Китай)
```bash
git remote add coding https://coding.net/username/bugbounty-hunter.git
```

### Codeberg Canada
```bash
git remote add codeberg-ca https://codeberg.ca/username/bugbounty-hunter.git
```

### GitLab Israel
```bash
git remote add gitlab-il https://gitlab.co.il/username/bugbounty-hunter.git
```

### GitLab UAE
```bash
git remote add gitlab-uae https://gitlab.ae/username/bugbounty-hunter.git
```

## Push во все remotes

### Автоматический push
```bash
# Linux/macOS
./scripts/push-all-remotes.sh

# Windows
.\scripts\push-all-remotes.ps1
```

### Ручной push
```bash
git push github main
git push gitlab main
git push bitbucket main
git push sourcecraft main
git push gitflic main
git push gitverse main
git push gitee main
git push coding main
git push codeberg-ca main
git push gitlab-il main
git push gitlab-uae main
```

## Проверка remotes

```bash
git remote -v
```

## Конфигурации

Все конфигурации находятся в `.git/config.*`:
- `.git/config.github`
- `.git/config.gitlab`
- `.git/config.bitbucket`
- `.git/config.sourcecraft`
- `.git/config.gitflic`
- `.git/config.gitverse`
- `.git/config.gitee`
- `.git/config.coding`
- `.git/config.codeberg-ca`
- `.git/config.gitlab-il`
- `.git/config.gitlab-uae`

## Использование конфигураций

```bash
# Применить конфигурацию
cat .git/config.github >> .git/config

# Или использовать скрипт
./scripts/apply-git-config.sh github
```

