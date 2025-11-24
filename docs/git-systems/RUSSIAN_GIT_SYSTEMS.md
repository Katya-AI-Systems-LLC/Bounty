# Российские Git системы

Этот документ описывает российские Git хостинги и их особенности.

## Обзор

Российские Git системы предоставляют альтернативу международным платформам с поддержкой русского языка и соответствием российскому законодательству.

## GitVerse

### Описание
GitVerse - российская платформа для хостинга Git репозиториев с открытым исходным кодом.

### Особенности
- Полная поддержка русского языка
- Соответствие российскому законодательству
- Бесплатные приватные репозитории
- CI/CD интеграция
- Issues и Pull Requests
- Wiki для документации

### URL
- Веб-сайт: https://gitverse.ru
- Документация: https://gitverse.ru/docs

### Настройка

```bash
# Добавить remote
git remote add gitverse https://gitverse.ru/username/bugbounty-hunter.git

# Push
git push gitverse main
```

### CI/CD

Создайте файл `.gitverse-ci.yml`:

```yaml
stages:
  - build
  - test

build:
  stage: build
  script:
    - flutter build apk
```

## GitFlic

### Описание
GitFlic - российская платформа для разработки с открытым исходным кодом.

### Особенности
- Российская юрисдикция
- Поддержка русского языка
- Бесплатные проекты
- CI/CD пайплайны
- Система задач
- Merge Requests

### URL
- Веб-сайт: https://gitflic.ru
- Документация: https://gitflic.ru/docs

### Настройка

```bash
# Добавить remote
git remote add gitflic https://gitflic.ru/project/username/bugbounty-hunter.git

# Push
git push gitflic main
```

### CI/CD

Создайте файл `.gitflic-ci.yml`:

```yaml
stages:
  - build
  - test

build:
  stage: build
  script:
    - flutter build apk
```

## SourceCraft

### Описание
SourceCraft - российская платформа для разработки с открытым исходным кодом.

### Особенности
- Российская инфраструктура
- Русский интерфейс
- Бесплатные репозитории
- CI/CD поддержка
- Issues система
- Pull Requests

### URL
- Веб-сайт: https://sourcecraft.ru
- Документация: https://sourcecraft.ru/docs

### Настройка

```bash
# Добавить remote
git remote add sourcecraft https://sourcecraft.ru/username/bugbounty-hunter.git

# Push
git push sourcecraft main
```

### CI/CD

Создайте файл `.sourcecraft-ci.yml`:

```yaml
stages:
  - build
  - test

build:
  stage: build
  script:
    - flutter build apk
```

## Сравнение

| Особенность | GitVerse | GitFlic | SourceCraft |
|-------------|----------|---------|-------------|
| Русский язык | ✅ | ✅ | ✅ |
| Бесплатные репозитории | ✅ | ✅ | ✅ |
| CI/CD | ✅ | ✅ | ✅ |
| Issues | ✅ | ✅ | ✅ |
| Pull/Merge Requests | ✅ | ✅ | ✅ |
| Wiki | ✅ | ✅ | ✅ |
| API | ✅ | ✅ | ✅ |

## Рекомендации

### Для российских проектов
- **GitVerse**: Лучший выбор для открытых проектов
- **GitFlic**: Хорош для корпоративных проектов
- **SourceCraft**: Подходит для небольших проектов

### Для международных проектов
Используйте в дополнение к международным системам для:
- Резервного копирования
- Доступности в России
- Соответствия требованиям

## Миграция

### Из GitHub/GitLab в российские системы

1. Создайте репозиторий в российской системе
2. Добавьте remote:
   ```bash
   git remote add russian https://russian-git.ru/username/repo.git
   ```
3. Push:
   ```bash
   git push russian main
   ```

### Синхронизация

Используйте скрипты для синхронизации:

```bash
./scripts/sync_all_remotes.sh
```

## Законодательство

Российские Git системы соответствуют:
- Федеральному закону № 152-ФЗ "О персональных данных"
- Требованиям по локализации данных
- Российским стандартам безопасности

## Поддержка

Все российские системы предоставляют:
- Русскоязычную поддержку
- Документацию на русском языке
- Соответствие российским требованиям

## Дополнительные ресурсы

- [GitVerse Documentation](https://gitverse.ru/docs)
- [GitFlic Documentation](https://gitflic.ru/docs)
- [SourceCraft Documentation](https://sourcecraft.ru/docs)

