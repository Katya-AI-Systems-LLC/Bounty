# Руководство по скриптам

Полное описание всех скриптов проекта и их использования.

## 📋 Категории скриптов

### Инициализация проекта

#### `init_project.sh/.ps1`
Полная инициализация проекта:
- Проверка зависимостей
- Настройка Git remotes
- Установка Git hooks
- Установка зависимостей
- Настройка меток GitHub

**Использование:**
```bash
./scripts/init_project.sh
```

#### `setup_development_environment.sh/.ps1`
Настройка окружения разработки:
- Проверка Flutter
- Установка зависимостей
- Настройка VS Code расширений
- Настройка Git hooks
- Создание .env файла

**Использование:**
```bash
./scripts/setup_development_environment.sh
```

### Git операции

#### `setup_git_remotes.sh/.ps1`
Настройка всех Git remotes для различных систем.

#### `push_to_all.sh/.ps1`
Push во все настроенные remotes.

#### `sync_all_remotes.sh`
Синхронизация всех remotes (fetch и pull).

#### `sync_branches.sh/.ps1`
Синхронизация веток между всеми remotes.

#### `migrate_git.sh/.ps1`
Миграция репозитория на новую Git систему.

#### `cleanup_old_branches.sh/.ps1`
Очистка старых объединенных веток.

### Управление версиями

#### `update_version.sh/.ps1`
Обновление версии во всех файлах проекта.

**Использование:**
```bash
./scripts/update_version.sh
# Введите новую версию
```

#### `create_release.sh/.ps1`
Создание нового релиза с тегом.

#### `generate_changelog.sh/.ps1`
Генерация changelog из git commits.

#### `prepare_release.sh/.ps1`
Полная подготовка релиза:
- Обновление версии
- Запуск тестов
- Проверка качества кода
- Проверка безопасности
- Генерация changelog
- Сборка для всех платформ
- Создание git тега

### Тестирование и сборка

#### `run_all_tests.sh/.ps1`
Запуск всех тестов (Flutter, Node.js, Python).

#### `build_all_platforms.sh/.ps1`
Сборка для всех платформ (Android, iOS, Web, Windows, Linux, macOS).

### Проверка качества

#### `check_code_quality.sh/.ps1`
Проверка качества кода:
- Flutter analyze
- Поиск TODO/FIXME
- Поиск debug statements

#### `check_security.sh/.ps1`
Проверка безопасности:
- Поиск захардкоженных секретов
- Проверка .env файлов
- Поиск API ключей
- Проверка на SQL injection
- Проверка на XSS
- Поиск debug statements

#### `find_todos.sh/.ps1`
Поиск комментариев TODO, FIXME, HACK, XXX в коде.

#### `health_check.sh/.ps1`
Проверка здоровья проекта:
- Проверка установленных инструментов
- Проверка зависимостей
- Проверка Git remotes и hooks
- Проверка дискового пространства

### Утилиты

#### `generate_docs.sh/.ps1`
Генерация документации проекта.

#### `check_dependencies.sh/.ps1`
Проверка установленных зависимостей.

#### `clean_all.sh/.ps1`
Очистка всех артефактов сборки и временных файлов.

#### `validate_project.sh/.ps1`
Валидация структуры проекта.

#### `backup_project.sh/.ps1`
Создание резервной копии проекта.

#### `update_dependencies.sh/.ps1`
Обновление всех зависимостей.

#### `generate_license.sh/.ps1`
Генерация LICENSE файла с различными типами лицензий.

### CI/CD

#### `setup_ci.sh/.ps1`
Настройка CI/CD для различных платформ.

### Git Hooks

#### `install_git_hooks.sh/.ps1`
Установка Git hooks.

#### `setup_labels.sh/.ps1`
Настройка меток GitHub.

## 🚀 Быстрый старт

### Первая настройка

```bash
# 1. Инициализация проекта
./scripts/init_project.sh

# 2. Настройка окружения разработки
./scripts/setup_development_environment.sh

# 3. Проверка здоровья проекта
./scripts/health_check.sh
```

### Ежедневная работа

```bash
# Проверка качества кода
./scripts/check_code_quality.sh

# Запуск тестов
./scripts/run_all_tests.sh

# Проверка безопасности
./scripts/check_security.sh
```

### Подготовка релиза

```bash
# Полная подготовка релиза
./scripts/prepare_release.sh
```

## 📚 Дополнительные ресурсы

- [Development Setup](DEVELOPMENT_SETUP.md)
- [Quick Start](QUICK_START.md)
- [Tools and Configurations](TOOLS_AND_CONFIGURATIONS.md)

