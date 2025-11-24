# Настройка CI/CD для различных Git систем

Этот документ описывает настройку CI/CD для различных Git хостингов.

## GitHub Actions

### Конфигурация

Файлы находятся в `.github/workflows/`:

- `build.yml` - Сборка приложения
- `test.yml` - Запуск тестов
- `deploy.yml` - Развертывание

### Пример workflow

```yaml
name: Build and Test

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.16.0'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk
```

## GitLab CI

### Конфигурация

Файл `.gitlab-ci.yml` в корне проекта:

```yaml
stages:
  - build
  - test
  - deploy

build:
  stage: build
  script:
    - flutter pub get
    - flutter build apk
  artifacts:
    paths:
      - build/app/outputs/

test:
  stage: test
  script:
    - flutter pub get
    - flutter test
```

## Bitbucket Pipelines

### Конфигурация

Файл `bitbucket-pipelines.yml` в корне проекта:

```yaml
image: cirrusci/flutter:stable

pipelines:
  default:
    - step:
        script:
          - flutter pub get
          - flutter analyze
          - flutter test
          - flutter build apk
```

## GitVerse CI

### Конфигурация

Создайте файл `.gitverse-ci.yml`:

```yaml
stages:
  - build
  - test

build:
  stage: build
  script:
    - flutter pub get
    - flutter build apk
```

## GitFlic CI

### Конфигурация

Создайте файл `.gitflic-ci.yml`:

```yaml
build:
  script:
    - flutter pub get
    - flutter build apk
```

## SourceCraft CI

### Конфигурация

Создайте файл `.sourcecraft-ci.yml`:

```yaml
build:
  script:
    - flutter pub get
    - flutter build apk
```

## Общие настройки

### Переменные окружения

Настройте переменные окружения в каждой системе:

- `FLUTTER_VERSION` - Версия Flutter
- `ANDROID_SDK` - Путь к Android SDK
- `API_KEY` - API ключи (секреты)

### Кэширование

Используйте кэширование для ускорения сборок:

```yaml
cache:
  paths:
    - .pub-cache/
    - build/
```

## Дополнительные ресурсы

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [GitLab CI Documentation](https://docs.gitlab.com/ee/ci/)
- [Bitbucket Pipelines Documentation](https://support.atlassian.com/bitbucket-cloud/docs/get-started-with-bitbucket-pipelines/)

