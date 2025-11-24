# VS Code Конфигурации

Полное описание всех конфигурационных файлов VS Code для проекта.

## 📁 Структура конфигураций

### Основные файлы

1. **settings.json** - Основные настройки редактора
   - Форматирование при сохранении
   - Настройки для различных языков
   - Исключения для поиска и файлов

2. **extensions.json** - Рекомендуемые расширения
   - Dart/Flutter расширения
   - Инструменты форматирования
   - Интеграции с Git, Docker, Kubernetes

3. **launch.json** - Конфигурации отладки
   - Flutter (Debug, Profile, Release, Test)
   - Dart
   - Node.js
   - Python

4. **tasks.json** - Задачи для автоматизации
   - Flutter команды (get, analyze, test, build, clean, format)
   - Git операции
   - Node.js и Python задачи

5. **workspace.code-workspace** - Рабочее пространство
   - Структура папок проекта
   - Общие настройки
   - Рекомендуемые расширения

### Дополнительные конфигурации

6. **remote.json** - Настройки удаленной разработки
   - SSH подключения
   - Расширения для удаленной работы

7. **keybindings.json** - Пользовательские горячие клавиши
   - Быстрые команды для Flutter
   - Горячие клавиши для задач

8. **notebook.json** - Настройки для Jupyter Notebooks
   - Форматирование
   - Настройки вывода

9. **arduino.json** - Настройки для Arduino
   - Плата
   - Порт
   - Скетч

10. **rest-client.env.json** - Переменные окружения для REST Client
    - Development окружение
    - Production окружение

11. **rest-client.http** - HTTP запросы для тестирования API
    - Примеры запросов к API
    - Переменные

12. **sftp.json** - Настройки SFTP
    - Подключение к серверу
    - Игнорируемые файлы

13. **ssh.json** - Настройки SSH
    - Удаленный хост
    - Путь к приватному ключу

### Инструменты и платформы

14. **docker.json** - Настройки Docker
    - Хост
    - Реестр

15. **kubernetes.json** - Настройки Kubernetes
    - Пути к инструментам
    - Helm, kubectl, minikube

16. **terraform.json** - Настройки Terraform
    - Путь к terraform
    - Форматирование

17. **jest.json** - Настройки Jest
    - Команда запуска
    - Автозапуск
    - Test Explorer

18. **gitlens.json** - Настройки GitLens
    - Code Lens
    - Hovers
    - Status Bar

19. **copilot.json** - Настройки GitHub Copilot
    - Автодополнения
    - Code Actions

20. **docker-compose.json** - Настройки Docker Compose
    - Файлы
    - Сервисы

### Языки программирования

21. **dart.json** - Настройки Dart
    - Длина строки
    - Форматирование
    - Hot Reload

22. **python.json** - Настройки Python
    - Интерпретатор
    - Форматирование (Black)
    - Линтинг (Pylint, Flake8)
    - Тестирование (pytest)

23. **go.json** - Настройки Go
    - Language Server
    - Форматирование (goimports)
    - Линтинг (golangci-lint)
    - Покрытие кода

24. **rust.json** - Настройки Rust
    - Проверка при сохранении
    - Clippy
    - Inlay Hints

25. **java.json** - Настройки Java
    - Обновление конфигурации сборки
    - Форматирование
    - Тестирование

26. **php.json** - Настройки PHP
    - Валидация
    - Подсказки

27. **cpp.json** - Настройки C/C++
    - Пути включения
    - Стандарты (C17, C++17)
    - IntelliSense

### Веб-технологии

28. **html.json** - Настройки HTML
    - Форматирование
    - Длина строки
    - Подсказки HTML5

29. **css.json** - Настройки CSS
    - Валидация
    - Линтинг
    - Форматирование

30. **scss.json** - Настройки SCSS
    - Валидация
    - Линтинг
    - Форматирование

31. **less.json** - Настройки Less
    - Валидация
    - Линтинг
    - Форматирование

32. **typescript.json** - Настройки TypeScript
    - Импорты
    - Форматирование
    - Стиль кавычек

33. **javascript.json** - Настройки JavaScript
    - Импорты
    - Форматирование
    - Стиль кавычек

### Конфигурационные файлы

34. **json.json** - Настройки JSON
    - Схемы
    - Форматирование
    - Валидация

35. **yaml.json** - Настройки YAML
    - Форматирование
    - Валидация
    - Схемы (GitHub Actions, GitLab CI)

36. **xml.json** - Настройки XML
    - Форматирование
    - Валидация
    - Схемы

### Специализированные

37. **sql.json** - Настройки SQL
    - Форматирование
    - Регистр ключевых слов

38. **shell.json** - Настройки Shell
    - Shellcheck
    - Исключения

39. **powershell.json** - Настройки PowerShell
    - Форматирование
    - Script Analysis

40. **psscriptanalyzer.json** - Настройки PSScriptAnalyzer
    - Правила
    - Серьезность

41. **markdown.json** - Настройки Markdown
    - Предпросмотр
    - TOC
    - Обновление при сохранении

## 🎯 Использование

### Установка расширений

VS Code автоматически предложит установить рекомендуемые расширения при открытии проекта.

Или вручную:
1. Откройте Command Palette (`Ctrl+Shift+P`)
2. Выберите "Extensions: Show Recommended Extensions"
3. Установите все рекомендуемые расширения

### Запуск задач

1. Откройте Command Palette (`Ctrl+Shift+P`)
2. Выберите "Tasks: Run Task"
3. Выберите нужную задачу

Или используйте горячие клавиши:
- `Ctrl+Shift+B` - Сборка APK
- `Ctrl+Shift+T` - Тесты
- `Ctrl+Shift+A` - Анализ
- `Ctrl+Shift+F` - Форматирование

### Отладка

1. Откройте панель отладки (`Ctrl+Shift+D`)
2. Выберите конфигурацию
3. Нажмите F5 для запуска

### REST Client

Используйте файл `.vscode/rest-client.http` для тестирования API:
1. Установите расширение "REST Client"
2. Откройте файл `.vscode/rest-client.http`
3. Нажмите "Send Request" над запросом

## 📚 Дополнительные ресурсы

- [VS Code Documentation](https://code.visualstudio.com/docs)
- [VS Code Settings](https://code.visualstudio.com/docs/getstarted/settings)
- [VS Code Tasks](https://code.visualstudio.com/docs/editor/tasks)
- [VS Code Debugging](https://code.visualstudio.com/docs/editor/debugging)

