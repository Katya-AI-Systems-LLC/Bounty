# Инструменты и конфигурации

Этот документ описывает все инструменты и конфигурационные файлы, используемые в проекте.

## Конфигурационные файлы

### Editor и форматирование

- **.editorconfig** - Настройки редактора для всех файлов
- **.prettierrc** - Конфигурация Prettier
- **.prettierignore** - Игнорируемые файлы для Prettier

### Линтеры

- **.eslintrc.json** - Конфигурация ESLint
- **.eslintignore** - Игнорируемые файлы для ESLint

### Языки программирования

- **tsconfig.json** - Конфигурация TypeScript
- **.babelrc** - Конфигурация Babel
- **pyproject.toml** - Конфигурация Python (Poetry, Black, isort, mypy)
- **requirements.txt** - Python зависимости
- **Cargo.toml** - Конфигурация Rust
- **go.mod** - Go модуль
- **composer.json** - PHP зависимости (Composer)
- **Gemfile** - Ruby зависимости
- **Rakefile** - Ruby Rake задачи
- **package.json** - Node.js зависимости
- **.npmrc** - Конфигурация NPM
- **.yarnrc** - Конфигурация Yarn

### CI/CD и автоматизация

- **renovate.json** - Конфигурация Renovate (автообновление зависимостей)
- **dependabot.yml** - Конфигурация Dependabot
- **.github/dependabot.yml** - Dependabot для GitHub
- **.codecov.yml** - Конфигурация Codecov
- **.codeclimate.yml** - Конфигурация Code Climate
- **.sonarcloud.properties** - Конфигурация SonarCloud

### CI/CD платформы

- **.circleci/config.yml** - CircleCI
- **.travis.yml** - Travis CI
- **appveyor.yml** - AppVeyor
- **.jenkinsfile** - Jenkins
- **azure-pipelines.yml** - Azure Pipelines

### GitHub конфигурации

- **.github/CODEOWNERS** - Владельцы кода
- **.github/SECURITY.md** - Политика безопасности
- **.github/FUNDING.yml** - Спонсорство
- **.github/stale.yml** - Конфигурация для stale issues
- **.github/labels.json** - Метки для issues и PR

## Скрипты

### Управление релизами

- **scripts/create_release.sh** / **.ps1** - Создание нового релиза
- **scripts/generate_changelog.sh** / **.ps1** - Генерация changelog

### Проверка качества

- **scripts/check_code_quality.sh** / **.ps1** - Проверка качества кода
- **scripts/setup_labels.sh** / **.ps1** - Настройка меток GitHub

## Использование

### EditorConfig

Настройки применяются автоматически в поддерживающих редакторах.

### Prettier

```bash
# Форматировать все файлы
npx prettier --write .

# Проверить форматирование
npx prettier --check .
```

### ESLint

```bash
# Проверить код
npx eslint .

# Исправить проблемы
npx eslint --fix .
```

### Renovate

Renovate автоматически создает PR для обновления зависимостей.

### Dependabot

Dependabot автоматически проверяет и обновляет зависимости.

### Code Quality Tools

```bash
# Codecov
bash <(curl -s https://codecov.io/bash)

# Code Climate
codeclimate analyze

# SonarCloud
sonar-scanner
```

## Настройка

### VS Code

Установите расширения:
- EditorConfig
- Prettier
- ESLint

### IntelliJ IDEA

Включите поддержку:
- EditorConfig
- Prettier
- ESLint

## Дополнительные ресурсы

- [EditorConfig](https://editorconfig.org/)
- [Prettier](https://prettier.io/)
- [ESLint](https://eslint.org/)
- [Renovate](https://docs.renovatebot.com/)
- [Dependabot](https://docs.github.com/en/code-security/dependabot)
- [Codecov](https://docs.codecov.com/)
- [Code Climate](https://docs.codeclimate.com/)
- [SonarCloud](https://docs.sonarcloud.io/)

