# Полное руководство по настройке Git систем

Этот документ содержит полное руководство по настройке всех поддерживаемых Git систем.

## Содержание

1. [Международные системы](#международные-системы)
2. [Российские системы](#российские-системы)
3. [Самостоятельно размещенные](#самостоятельно-размещенные)
4. [Настройка множественных репозиториев](#настройка-множественных-репозиториев)
5. [Git Hooks](#git-hooks)
6. [CI/CD конфигурации](#cicd-конфигурации)

## Международные системы

### GitHub

1. Создайте аккаунт на https://github.com
2. Создайте новый репозиторий
3. Настройте SSH ключи или используйте Personal Access Token
4. Добавьте remote:
   ```bash
   git remote add github https://github.com/username/bugbounty-hunter.git
   ```

### GitLab

1. Создайте аккаунт на https://gitlab.com
2. Создайте новый проект
3. Настройте SSH ключи
4. Добавьте remote:
   ```bash
   git remote add gitlab https://gitlab.com/username/bugbounty-hunter.git
   ```

### Bitbucket

1. Создайте аккаунт на https://bitbucket.org
2. Создайте новый репозиторий
3. Настройте App Passwords
4. Добавьте remote:
   ```bash
   git remote add bitbucket https://bitbucket.org/username/bugbounty-hunter.git
   ```

## Российские системы

### GitVerse

1. Создайте аккаунт на https://gitverse.ru
2. Создайте новый репозиторий
3. Настройте SSH ключи
4. Добавьте remote:
   ```bash
   git remote add gitverse https://gitverse.ru/username/bugbounty-hunter.git
   ```

### GitFlic

1. Создайте аккаунт на https://gitflic.ru
2. Создайте новый проект
3. Настройте SSH ключи
4. Добавьте remote:
   ```bash
   git remote add gitflic https://gitflic.ru/project/username/bugbounty-hunter.git
   ```

### SourceCraft

1. Создайте аккаунт на https://sourcecraft.ru
2. Создайте новый репозиторий
3. Настройте SSH ключи
4. Добавьте remote:
   ```bash
   git remote add sourcecraft https://sourcecraft.ru/username/bugbounty-hunter.git
   ```

## Самостоятельно размещенные

Для самостоятельно размещенных Git серверов:

1. Получите URL вашего Git сервера
2. Настройте аутентификацию
3. Добавьте remote:
   ```bash
   git remote add selfhosted https://git.yourdomain.com/username/bugbounty-hunter.git
   ```

## Настройка множественных репозиториев

### Автоматическая настройка

Используйте скрипты для автоматической настройки:

**Linux/macOS:**
```bash
chmod +x scripts/setup_git_remotes.sh
./scripts/setup_git_remotes.sh
```

**Windows:**
```powershell
.\scripts\setup_git_remotes.ps1
```

### Ручная настройка

1. Скопируйте соответствующий файл конфигурации из `.git/config.*`
2. Обновите URL с вашим именем пользователя и именем проекта
3. Добавьте remote:
   ```bash
   git remote add <name> <url>
   ```

## Git Hooks

### Установка hooks

**Linux/macOS:**
```bash
chmod +x scripts/install_git_hooks.sh
./scripts/install_git_hooks.sh
```

**Windows:**
```powershell
.\scripts\install_git_hooks.ps1
```

### Доступные hooks

- `pre-commit` - Проверки перед коммитом
- `pre-push` - Проверки перед push
- `commit-msg` - Валидация сообщений коммитов
- `post-merge` - Задачи после merge
- И многие другие...

## CI/CD конфигурации

### GitHub Actions

Файлы находятся в `.github/workflows/`:
- `build.yml` - Сборка
- `test.yml` - Тестирование
- `deploy.yml` - Развертывание

### GitLab CI

Файл `.gitlab-ci.yml` в корне проекта.

### Другие системы

Каждая система имеет свою конфигурацию CI/CD. См. документацию конкретной системы.

## Полезные команды

### Просмотр всех remotes

```bash
git remote -v
```

### Push во все remotes

**Linux/macOS:**
```bash
./scripts/push_to_all.sh
```

**Windows:**
```powershell
.\scripts\push_to_all.ps1
```

### Синхронизация всех remotes

**Linux/macOS:**
```bash
./scripts/sync_all_remotes.sh
```

### Push в конкретный remote

```bash
git push github main
git push gitlab main
git push gitverse main
```

## Решение проблем

### Проблемы с аутентификацией

Используйте SSH или токены доступа:
```bash
# SSH
git remote set-url <name> git@host:username/repo.git

# Token
git remote set-url <name> https://token@host/username/repo.git
```

### Большие файлы

Используйте Git LFS:
```bash
git lfs install
git lfs track "*.large"
```

## Дополнительные ресурсы

- [Git Documentation](https://git-scm.com/doc)
- [GitHub Documentation](https://docs.github.com)
- [GitLab Documentation](https://docs.gitlab.com)
- [GitVerse Documentation](https://gitverse.ru/docs)
- [GitFlic Documentation](https://gitflic.ru/docs)
- [SourceCraft Documentation](https://sourcecraft.ru/docs)

