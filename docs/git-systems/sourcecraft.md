# SourceCraft Configuration (Русский)

## Обзор

SourceCraft - российская платформа для разработки с открытым исходным кодом.

## Настройка

### 1. Создание репозитория

1. Перейдите на https://sourcecraft.ru
2. Нажмите "Создать репозиторий"
3. Заполните данные
4. Нажмите "Создать"

### 2. Добавление удаленного репозитория

```bash
git remote add sourcecraft https://sourcecraft.ru/username/bugbounty-hunter.git
```

Или используя SSH:
```bash
git remote add sourcecraft git@sourcecraft.ru:username/bugbounty-hunter.git
```

### 3. Отправка в SourceCraft

```bash
git push sourcecraft main
```

## Возможности

- **Репозитории**: Git репозитории
- **Issues**: Отслеживание задач
- **Pull Requests**: Код-ревью
- **Wiki**: Документация
- **CI/CD**: Автоматизация

## Лучшие практики

1. Используйте шаблоны
2. Настройте защиту веток
3. Включите CI/CD
4. Используйте Issues
5. Ведите документацию

## Аутентификация

### Токен доступа

1. Настройки > Токены
2. Создайте токен
3. Используйте в Git

### SSH ключи

1. Сгенерируйте SSH ключ
2. Добавьте в SourceCraft
3. Используйте SSH URL

## Ресурсы

- [Документация SourceCraft](https://sourcecraft.ru/docs)

