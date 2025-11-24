# Инструкции по настройке Git систем

Пошаговые инструкции по настройке всех Git систем.

## Быстрая настройка

### 1. Автоматическая настройка всех remotes

**Linux/macOS:**
```bash
chmod +x scripts/setup_git_remotes.sh
./scripts/setup_git_remotes.sh
```

**Windows:**
```powershell
.\scripts\setup_git_remotes.ps1
```

### 2. Установка Git hooks

**Linux/macOS:**
```bash
chmod +x scripts/install_git_hooks.sh
./scripts/install_git_hooks.sh
```

**Windows:**
```powershell
.\scripts\install_git_hooks.ps1
```

## Детальная настройка

### GitHub

1. Создайте аккаунт на https://github.com
2. Создайте новый репозиторий
3. Настройте SSH ключи:
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   # Добавьте публичный ключ в GitHub: Settings > SSH and GPG keys
   ```
4. Добавьте remote:
   ```bash
   git remote add github git@github.com:username/bugbounty-hunter.git
   ```
5. Push:
   ```bash
   git push github main
   ```

### GitLab

1. Создайте аккаунт на https://gitlab.com
2. Создайте новый проект
3. Настройте SSH ключи
4. Добавьте remote:
   ```bash
   git remote add gitlab git@gitlab.com:username/bugbounty-hunter.git
   ```
5. Push:
   ```bash
   git push gitlab main
   ```

### GitVerse (Российский)

1. Создайте аккаунт на https://gitverse.ru
2. Создайте новый репозиторий
3. Настройте SSH ключи
4. Добавьте remote:
   ```bash
   git remote add gitverse https://gitverse.ru/username/bugbounty-hunter.git
   ```
5. Push:
   ```bash
   git push gitverse main
   ```

### GitFlic (Российский)

1. Создайте аккаунт на https://gitflic.ru
2. Создайте новый проект
3. Настройте SSH ключи
4. Добавьте remote:
   ```bash
   git remote add gitflic https://gitflic.ru/project/username/bugbounty-hunter.git
   ```
5. Push:
   ```bash
   git push gitflic main
   ```

### SourceCraft (Российский)

1. Создайте аккаунт на https://sourcecraft.ru
2. Создайте новый репозиторий
3. Настройте SSH ключи
4. Добавьте remote:
   ```bash
   git remote add sourcecraft https://sourcecraft.ru/username/bugbounty-hunter.git
   ```
5. Push:
   ```bash
   git push sourcecraft main
   ```

## Настройка аутентификации

### SSH ключи (рекомендуется)

1. Генерируйте SSH ключ:
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   ```

2. Добавьте публичный ключ в каждую систему:
   - GitHub: Settings > SSH and GPG keys
   - GitLab: Settings > SSH Keys
   - GitVerse: Настройки > SSH ключи
   - GitFlic: Настройки > SSH ключи
   - SourceCraft: Настройки > SSH ключи

3. Используйте SSH URL для remotes:
   ```bash
   git remote set-url github git@github.com:username/repo.git
   ```

### Personal Access Tokens

1. Создайте токен в каждой системе
2. Используйте токен в URL:
   ```bash
   git remote set-url github https://token@github.com/username/repo.git
   ```

## Настройка CI/CD

### GitHub Actions

Файлы уже созданы в `.github/workflows/`:
- `build.yml` - Сборка
- `test.yml` - Тестирование
- `deploy.yml` - Развертывание

### GitLab CI

Файл `.gitlab-ci.yml` уже создан в корне проекта.

### Bitbucket Pipelines

Файл `bitbucket-pipelines.yml` уже создан в корне проекта.

### Российские системы

Созданы файлы:
- `.gitverse-ci.yml`
- `.gitflic-ci.yml`
- `.sourcecraft-ci.yml`

## Проверка настройки

### Просмотр всех remotes

```bash
git remote -v
```

### Тест push

```bash
git push github main
git push gitlab main
git push gitverse main
```

### Тест hooks

```bash
# Создайте тестовый коммит
git commit --allow-empty -m "test: test commit"

# Должны выполниться pre-commit и commit-msg hooks
```

## Решение проблем

### Проблемы с аутентификацией

**SSH:**
```bash
# Проверьте SSH соединение
ssh -T git@github.com
ssh -T git@gitlab.com
ssh -T git@gitverse.ru
```

**HTTPS:**
```bash
# Используйте токены доступа
git remote set-url <name> https://token@host/username/repo.git
```

### Проблемы с hooks

Убедитесь, что hooks исполняемые:
```bash
chmod +x .git/hooks/*
```

### Проблемы с большими файлами

Используйте Git LFS:
```bash
git lfs install
git lfs track "*.large"
```

## Дополнительные ресурсы

- [Git Documentation](https://git-scm.com/doc)
- [Git Hooks Guide](docs/git-systems/GIT_HOOKS_GUIDE.md)
- [Multi-Remote Guide](docs/git-systems/MULTI_REMOTE_GUIDE.md)

