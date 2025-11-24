# 🚀 Быстрый старт

Руководство по быстрому началу работы с Bug Bounty Hunter.

## 📋 Предварительные требования

- Flutter SDK 3.0.0 или выше
- Dart SDK 3.0.0 или выше
- Android Studio / VS Code
- Git

## 🔧 Установка

### 1. Клонирование репозитория

```bash
git clone <repository-url>
cd bounty/apps/bugbounty
```

### 2. Установка зависимостей

```bash
flutter pub get
```

### 3. Генерация кода

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 4. Запуск приложения

```bash
flutter run
```

## ⚙️ Настройка

### API ключи

1. Откройте настройки приложения
2. Перейдите в раздел "Integrations"
3. Добавьте API ключи для:
   - HackerOne
   - Bugcrowd
   - Intigriti
   - Shodan
   - VirusTotal

### Первоначальная настройка

1. **Создайте профиль**
   - Заполните информацию о себе
   - Добавьте аватар

2. **Подключите интеграции**
   - Перейдите в "Integrations"
   - Подключите нужные платформы

3. **Настройте автоматизацию**
   - Создайте правила автоматизации
   - Настройте триггеры и действия

4. **Пригласите команду**
   - Создайте команду
   - Пригласите участников

## 📱 Основные функции

### Управление программами

```dart
// Получить список программ
final programs = await programRepository.getPrograms();

// Получить детали программы
final program = await programRepository.getProgram(programId);
```

### Создание отчетов

```dart
// Создать новый отчет
final report = await reportRepository.createReport(
  title: 'XSS Vulnerability',
  description: '...',
  severity: Severity.high,
);
```

### OSINT поиск

```dart
// Выполнить OSINT поиск
final results = await osintService.search('example.com');
```

### AI Assistant

```dart
// Получить помощь от AI
final response = await aiService.chat('Analyze this report...');
```

## 🎨 Использование виджетов

### Toast уведомления

```dart
Toast.success(context, 'Operation successful!');
Toast.error(context, 'An error occurred!');
```

### Pull to Refresh

```dart
PullToRefreshWidget(
  onRefresh: () async {
    await loadData();
  },
  child: ListView(...),
)
```

### Empty State

```dart
EmptyStateWidget(
  title: 'No items found',
  message: 'Try adding some items',
  icon: Icons.inbox_outlined,
)
```

## 🛠️ Утилиты

### Форматирование

```dart
// Размер файла
FormatHelper.formatFileSize(1024 * 1024); // "1.00 MB"

// Число
FormatHelper.formatNumber(1000000); // "1,000,000"

// Проценты
FormatHelper.formatPercentage(0.15); // "15.0%"
```

### Валидация

```dart
// Email
ValidationHelper.isValidEmail('test@example.com'); // true

// URL
ValidationHelper.isValidUrl('https://example.com'); // true

// Пароль
ValidationHelper.isValidPassword('Password123'); // true
```

### Работа с датами

```dart
// Форматирование
DateTimeHelper.formatDate(DateTime.now()); // "2024-01-15"

// Относительное время
DateTimeHelper.relativeTime(date); // "2 hours ago"
```

## 📚 Дополнительные ресурсы

- [USAGE_EXAMPLES.md](USAGE_EXAMPLES.md) - Подробные примеры
- [API_INTEGRATIONS.md](API_INTEGRATIONS.md) - API интеграции
- [COMPLETE_PROJECT_SUMMARY.md](COMPLETE_PROJECT_SUMMARY.md) - Полная сводка

## ❓ Часто задаваемые вопросы

### Как добавить новую интеграцию?

Перейдите в "Integrations" → "Add Integration" → Выберите платформу → Введите API ключи.

### Как создать резервную копию?

Перейдите в "Backup & Restore" → "Create Backup" → Введите пароль.

### Как использовать AI Assistant?

Откройте "AI Assistant" → Введите вопрос → Получите ответ.

## ✅ Готово!

Теперь вы готовы использовать Bug Bounty Hunter! 🎉

