# 🎨 UI компоненты для новых сервисов

Этот документ описывает все UI компоненты, созданные для новых сервисов интеграции и резервного копирования.

## 📱 Новые страницы

### 1. IntegrationsPage 🔗
**Страница управления интеграциями**

**Файл:** `lib/features/integrations/presentation/pages/integrations_page.dart`

**Возможности:**
- ✅ Список всех интеграций
- ✅ Статус подключения
- ✅ Добавление новых интеграций
- ✅ Отключение интеграций
- ✅ Тестирование подключения
- ✅ Пустое состояние

**Маршрут:** `/integrations`

**Использование:**
```dart
Navigator.pushNamed(context, '/integrations');
```

### 2. BackupPage 💾
**Страница резервного копирования**

**Файл:** `lib/features/backup/presentation/pages/backup_page.dart`

**Возможности:**
- ✅ Список резервных копий
- ✅ Создание резервных копий
- ✅ Восстановление из резервной копии
- ✅ Поделиться резервной копией
- ✅ Удаление резервных копий
- ✅ Информация о размере и дате

**Маршрут:** `/backup`

**Использование:**
```dart
Navigator.pushNamed(context, '/backup');
```

## 🧩 Виджеты

### Интеграции

#### IntegrationCard
**Карточка интеграции**

**Файл:** `lib/features/integrations/presentation/widgets/integration_card.dart`

**Возможности:**
- ✅ Отображение информации об интеграции
- ✅ Статус подключения
- ✅ Иконка и цвет для каждого типа
- ✅ Меню действий (тест, отключение)

#### AddIntegrationDialog
**Диалог добавления интеграции**

**Файл:** `lib/features/integrations/presentation/widgets/add_integration_dialog.dart`

**Возможности:**
- ✅ Выбор типа интеграции
- ✅ Динамические поля для ввода
- ✅ Валидация полей
- ✅ Поддержка различных типов интеграций

**Поддерживаемые интеграции:**
- HackerOne (API Key + Secret)
- Bugcrowd (API Key)
- Intigriti (API Key)
- Shodan (API Key)
- VirusTotal (API Key)

### Резервное копирование

#### BackupFileCard
**Карточка резервной копии**

**Файл:** `lib/features/backup/presentation/widgets/backup_file_card.dart`

**Возможности:**
- ✅ Отображение информации о файле
- ✅ Размер и дата создания
- ✅ Действия (восстановить, поделиться, удалить)

## 📊 Модели данных

### Integration
**Модель интеграции**

**Файл:** `lib/features/integrations/presentation/models/integration.dart`

**Поля:**
- `id` - Идентификатор
- `name` - Название
- `type` - Тип (bugBountyPlatform, osintTool, other)
- `isConnected` - Статус подключения
- `connectedAt` - Дата подключения

**Расширения:**
- `icon` - Иконка для типа
- `color` - Цвет для типа

### BackupFile
**Модель резервной копии**

**Файл:** `lib/features/backup/presentation/models/backup_file.dart`

**Поля:**
- `path` - Путь к файлу
- `name` - Имя файла
- `size` - Размер в байтах
- `modified` - Дата изменения
- `formattedSize` - Форматированный размер

## 🔄 Провайдеры

### IntegrationsProvider
**Провайдер для управления интеграциями**

**Файл:** `lib/features/integrations/presentation/providers/integrations_provider.dart`

**Методы:**
- `loadIntegrations()` - Загрузить список интеграций
- `connectIntegration()` - Подключить интеграцию
- `disconnectIntegration()` - Отключить интеграцию

### BackupProvider
**Провайдер для управления резервными копиями**

**Файл:** `lib/features/backup/presentation/providers/backup_provider.dart`

**Методы:**
- `createBackup()` - Создать резервную копию
- `loadBackups()` - Загрузить список резервных копий
- `restoreBackup()` - Восстановить из резервной копии
- `shareBackup()` - Поделиться резервной копией
- `deleteBackup()` - Удалить резервную копию

## 📊 Статистика

- **Новых страниц**: 2
- **Новых виджетов**: 3
- **Новых моделей**: 2
- **Новых провайдеров**: 2
- **Строк кода**: 1500+
- **Файлов**: 8

## 🎯 Особенности

### Интеграции
- ✅ Поддержка 5+ платформ
- ✅ Динамические формы
- ✅ Валидация данных
- ✅ Безопасное хранение credentials
- ✅ Проверка статуса

### Резервное копирование
- ✅ Автоматическое создание
- ✅ Восстановление данных
- ✅ Поделиться файлами
- ✅ Управление версиями
- ✅ Информация о размере

## 🚀 Примеры использования

### Пример 1: Навигация к страницам

```dart
// К интеграциям
Navigator.pushNamed(context, '/integrations');

// К резервному копированию
Navigator.pushNamed(context, '/backup');
```

### Пример 2: Использование провайдеров

```dart
// Интеграции
final integrationsState = ref.watch(integrationsProvider);
await ref.read(integrationsProvider.notifier).connectIntegration(
  type: 'hackerone',
  credentials: {'api_key': 'key', 'api_secret': 'secret'},
);

// Резервное копирование
final backupState = ref.watch(backupProvider);
await ref.read(backupProvider.notifier).createBackup();
```

## ✅ Заключение

Все UI компоненты для новых сервисов готовы к использованию и обеспечивают полный функционал для управления интеграциями и резервным копированием.

