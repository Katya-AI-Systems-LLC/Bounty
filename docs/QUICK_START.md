# Quick Start Guide

Быстрое руководство по началу работы с проектом.

## 🚀 Быстрый старт

### 1. Клонирование репозитория

```bash
git clone https://github.com/username/bugbounty-hunter.git
cd bugbounty-hunter
```

### 2. Инициализация проекта

**Linux/macOS:**
```bash
chmod +x scripts/init_project.sh
./scripts/init_project.sh
```

**Windows:**
```powershell
.\scripts\init_project.ps1
```

### 3. Настройка окружения разработки

**Linux/macOS:**
```bash
chmod +x scripts/setup_development_environment.sh
./scripts/setup_development_environment.sh
```

**Windows:**
```powershell
.\scripts\setup_development_environment.ps1
```

### 4. Запуск приложения

```bash
cd apps/bugbounty
flutter run
```

## 📋 Основные команды

### Разработка

```bash
# Запуск приложения
flutter run

# Запуск в режиме отладки
flutter run --debug

# Запуск в режиме профилирования
flutter run --profile

# Запуск в режиме релиза
flutter run --release
```

### Тестирование

```bash
# Запуск всех тестов
./scripts/run_all_tests.sh

# Запуск Flutter тестов
cd apps/bugbounty
flutter test

# Запуск тестов с покрытием
flutter test --coverage
```

### Сборка

```bash
# Сборка для всех платформ
./scripts/build_all_platforms.sh

# Сборка Android APK
flutter build apk --release

# Сборка Android App Bundle
flutter build appbundle --release

# Сборка iOS
flutter build ios --release

# Сборка Web
flutter build web --release

# Сборка Windows
flutter build windows --release

# Сборка Linux
flutter build linux --release

# Сборка macOS
flutter build macos --release
```

### Анализ кода

```bash
# Анализ Flutter кода
flutter analyze

# Форматирование кода
flutter format .

# Проверка качества кода
./scripts/check_code_quality.sh
```

### Git операции

```bash
# Настройка remotes
./scripts/setup_git_remotes.sh

# Push во все remotes
./scripts/push_to_all.sh

# Синхронизация remotes
./scripts/sync_all_remotes.sh
```

### Управление зависимостями

```bash
# Обновление зависимостей
./scripts/update_dependencies.sh

# Проверка зависимостей
./scripts/check_dependencies.sh
```

### Очистка

```bash
# Очистка проекта
./scripts/clean_all.sh

# Очистка Flutter
flutter clean
```

## 🛠️ Использование Makefile

Если у вас установлен Make:

```bash
make help          # Показать все команды
make install       # Установить зависимости
make build         # Собрать приложение
make test          # Запустить тесты
make analyze       # Анализировать код
make clean         # Очистить проект
make run           # Запустить приложение
```

## 🐳 Использование Docker

```bash
# Сборка образа
docker build -t bugbounty-hunter .

# Запуск контейнера
docker run -it --rm bugbounty-hunter

# Использование Docker Compose
docker-compose up
```

## 📚 Дополнительная документация

- [Development Setup](DEVELOPMENT_SETUP.md) - Подробная настройка окружения
- [Tools and Configurations](TOOLS_AND_CONFIGURATIONS.md) - Инструменты и конфигурации
- [Git Systems](git-systems/README.md) - Работа с Git системами
- [Architecture](ARCHITECTURE.md) - Архитектура проекта

## ❓ Решение проблем

### Проблемы с Flutter

```bash
# Проверка установки
flutter doctor

# Обновление Flutter
flutter upgrade

# Очистка и переустановка зависимостей
flutter clean
flutter pub get
```

### Проблемы с зависимостями

```bash
# Очистка кэша
flutter pub cache repair

# Переустановка зависимостей
rm -rf .dart_tool
flutter pub get
```

### Проблемы с Git

```bash
# Проверка конфигурации
git config --list

# Проверка remotes
git remote -v
```

## 🆘 Получение помощи

- Создайте issue на GitHub
- Проверьте документацию в папке `docs/`
- Обратитесь к команде разработки

