# Полная документация по Git системам

Этот документ содержит полную информацию о всех созданных файлах и конфигурациях для различных Git систем.

## 📁 Структура файлов

### Конфигурационные файлы Git

#### `.git/config.*` - Конфигурации для различных систем

- `.git/config.github` - GitHub
- `.git/config.gitlab` - GitLab
- `.git/config.bitbucket` - Bitbucket
- `.git/config.gitea` - Gitea
- `.git/config.codeberg` - Codeberg
- `.git/config.forgejo` - Forgejo
- `.git/config.sourcehut` - SourceHut
- `.git/config.notabug` - NotABug
- `.git/config.savannah` - Savannah
- `.git/config.gitverse` - GitVerse (Российский)
- `.git/config.gitflic` - GitFlic (Российский)
- `.git/config.sourcecraft` - SourceCraft (Российский)
- `.git/config.selfhosted` - Самостоятельно размещенный
- `.git/config.template` - Шаблон конфигурации

### Git Hooks

#### `.git/hooks/*` - Все доступные Git hooks

**Client-Side Hooks:**
- `pre-commit` - Проверки перед коммитом
- `pre-push` - Проверки перед push
- `commit-msg` - Валидация сообщений коммитов
- `post-merge` - Задачи после merge
- `post-checkout` - Задачи после checkout
- `post-rewrite` - Задачи после rebase/amend
- `prepare-commit-msg` - Подготовка сообщения коммита

**Server-Side Hooks:**
- `pre-receive` - Проверки перед принятием push
- `update` - Проверки при обновлении веток
- `post-receive` - Задачи после принятия push
- `update-server-info` - Обновление информации сервера
- `pre-auto-gc` - Проверки перед сборкой мусора
- `post-update` - Задачи после обновления
- `push-to-checkout` - Задачи при push в checked out ветку

**Дополнительные Hooks:**
- `applypatch-msg` - Валидация сообщений патчей
- `pre-applypatch` - Проверки перед применением патча
- `post-applypatch` - Задачи после применения патча
- `pre-rebase` - Проверки перед rebase
- `sendemail-validate` - Валидация email адресов
- `fsmonitor-watchman` - Мониторинг файловой системы
- `p4-*` - Hooks для Perforce интеграции
- `post-index-change` - Задачи после изменения индекса

### Git Attributes

- `.git/attributes` - Настройки атрибутов файлов (line endings, binary files, etc.)

### Скрипты

#### `scripts/*` - Утилиты для работы с Git

**Linux/macOS:**
- `setup_git_remotes.sh` - Настройка всех remotes
- `push_to_all.sh` - Push во все remotes
- `sync_all_remotes.sh` - Синхронизация всех remotes
- `install_git_hooks.sh` - Установка Git hooks

**Windows:**
- `setup_git_remotes.ps1` - Настройка всех remotes (PowerShell)
- `push_to_all.ps1` - Push во все remotes (PowerShell)
- `install_git_hooks.ps1` - Установка Git hooks (PowerShell)

### Шаблоны

#### GitHub
- `.github/ISSUE_TEMPLATE/bug_report.md` - Шаблон баг-репорта
- `.github/ISSUE_TEMPLATE/feature_request.md` - Шаблон запроса функции
- `.github/ISSUE_TEMPLATE/security_report.md` - Шаблон отчета о безопасности
- `.github/PULL_REQUEST_TEMPLATE.md` - Шаблон Pull Request

#### GitLab
- `.gitlab/merge_request_templates/default.md` - Шаблон Merge Request
- `.gitlab/issue_templates/bug.md` - Шаблон баг-репорта
- `.gitlab/issue_templates/feature.md` - Шаблон запроса функции

### Документация

#### `docs/git-systems/*` - Документация по Git системам

- `README.md` - Общий обзор
- `github.md` - Документация GitHub
- `gitlab.md` - Документация GitLab
- `gitverse.md` - Документация GitVerse (Русский)
- `gitflic.md` - Документация GitFlic (Русский)
- `sourcecraft.md` - Документация SourceCraft (Русский)
- `comparison.md` - Сравнение систем
- `GIT_SYSTEMS_SETUP.md` - Полное руководство по настройке
- `GIT_HOOKS_GUIDE.md` - Руководство по Git hooks
- `MULTI_REMOTE_GUIDE.md` - Руководство по множественным remotes
- `CI_CD_SETUP.md` - Настройка CI/CD

### Другие файлы

- `.gitignore` - Игнорируемые файлы
- `.gitmessage` - Шаблон сообщения коммита
- `CONTRIBUTING.md` - Руководство для контрибьюторов
- `CHANGELOG.md` - История изменений
- `LICENSE` - Лицензия проекта

## 🚀 Быстрый старт

### 1. Настройка remotes

**Linux/macOS:**
```bash
chmod +x scripts/setup_git_remotes.sh
./scripts/setup_git_remotes.sh
```

**Windows:**
```powershell
.\scripts\setup_git_remotes.ps1
```

### 2. Установка hooks

**Linux/macOS:**
```bash
chmod +x scripts/install_git_hooks.sh
./scripts/install_git_hooks.sh
```

**Windows:**
```powershell
.\scripts\install_git_hooks.ps1
```

### 3. Push во все remotes

**Linux/macOS:**
```bash
./scripts/push_to_all.sh
```

**Windows:**
```powershell
.\scripts\push_to_all.ps1
```

## 📊 Статистика

- **Конфигурационных файлов**: 13+
- **Git hooks**: 25+
- **Скриптов**: 8
- **Шаблонов**: 7
- **Документов**: 10+
- **Поддерживаемых систем**: 13+

## 🎯 Поддерживаемые системы

### Международные
1. GitHub
2. GitLab
3. Bitbucket
4. Gitea
5. Codeberg
6. Forgejo
7. SourceHut
8. NotABug
9. Savannah

### Российские
1. GitVerse
2. GitFlic
3. SourceCraft

### Самостоятельно размещенные
1. Custom Git servers

## 📚 Дополнительные ресурсы

- [Документация Git](https://git-scm.com/doc)
- [Git Hooks Documentation](https://git-scm.com/docs/githooks)
- [Git Remote Documentation](https://git-scm.com/docs/git-remote)

