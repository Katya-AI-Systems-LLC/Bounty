# 🔐 Дополнительные сервисы и безопасность

Этот документ описывает все дополнительные сервисы и функции безопасности, добавленные в приложение.

## 🔌 Новые сервисы

### 1. IntegrationService 🔗
**Сервис для интеграции с различными платформами**

**Файл:** `lib/core/services/integration_service.dart`

**Возможности:**
- ✅ Интеграция с HackerOne
- ✅ Интеграция с Bugcrowd
- ✅ Интеграция с Intigriti
- ✅ Интеграция с Shodan
- ✅ Интеграция с VirusTotal
- ✅ Управление интеграциями
- ✅ Проверка статуса интеграций

**Использование:**
```dart
final integrationService = ref.watch(integrationServiceProvider);

// Интегрировать с HackerOne
final result = await integrationService.integrateHackerOne(
  apiKey: 'your_key',
  apiSecret: 'your_secret',
);

// Проверить статус
final status = await integrationService.checkIntegrationStatus('hackerone');

// Получить список интегрированных сервисов
final services = await integrationService.getIntegratedServices();
```

### 2. BackupService 💾
**Сервис для резервного копирования данных**

**Файл:** `lib/core/services/backup_service.dart`

**Возможности:**
- ✅ Создание резервных копий
- ✅ Восстановление из резервной копии
- ✅ Поделиться резервной копией
- ✅ Управление резервными копиями
- ✅ Экспорт всех данных (отчеты, программы, настройки, автоматизация, команда)

**Использование:**
```dart
final backupService = ref.watch(backupServiceProvider);

// Создать резервную копию
final result = await backupService.createBackup();
if (result.isSuccess) {
  final filePath = result.value;
  // Поделиться
  await backupService.shareBackup(filePath);
}

// Восстановить из резервной копии
await backupService.restoreBackup(filePath);

// Получить список резервных копий
final backups = await backupService.getBackupFiles();
```

### 3. SyncServiceAdvanced 🔄
**Продвинутый сервис синхронизации**

**Файл:** `lib/core/services/sync_service_advanced.dart`

**Возможности:**
- ✅ Автоматическая синхронизация
- ✅ Синхронизация всех типов данных
- ✅ Разрешение конфликтов
- ✅ Очередь синхронизации
- ✅ Стратегии разрешения конфликтов

**Стратегии конфликтов:**
- `localWins` - Локальные данные побеждают
- `remoteWins` - Удаленные данные побеждают
- `merge` - Объединение данных
- `askUser` - Спросить пользователя

**Использование:**
```dart
final syncService = ref.watch(syncServiceAdvancedProvider);

// Начать автоматическую синхронизацию
syncService.startAutoSync(interval: Duration(minutes: 5));

// Синхронизировать все
await syncService.syncAll();

// Синхронизировать конкретный тип
await syncService.syncReports();

// Разрешить конфликт
final resolution = syncService.resolveConflict(
  local: localData,
  remote: remoteData,
  strategy: ConflictStrategy.merge,
);
```

## 🔒 Функции безопасности

### 1. BiometricAuthService 👆
**Сервис биометрической аутентификации**

**Файл:** `lib/core/security/biometric_auth_service.dart`

**Возможности:**
- ✅ Проверка доступности биометрии
- ✅ Получение списка доступных типов
- ✅ Аутентификация с биометрией
- ✅ Настройка опций аутентификации

**Использование:**
```dart
final biometricAuth = ref.watch(biometricAuthServiceProvider);

// Проверить доступность
final available = await biometricAuth.checkBiometricsAvailable();

// Получить доступные типы
final types = await biometricAuth.getAvailableBiometrics();

// Аутентификация
final authenticated = await biometricAuth.authenticate(
  reason: 'Please authenticate to access reports',
);

// Аутентификация с опциями
final authenticated = await biometricAuth.authenticateWithOptions(
  reason: 'Please authenticate',
  biometricOnly: true,
);
```

### 2. DataEncryptionService 🔐
**Сервис шифрования данных**

**Файл:** `lib/core/security/data_encryption_service.dart`

**Возможности:**
- ✅ Шифрование данных (AES)
- ✅ Расшифровка данных
- ✅ Хеширование данных (SHA-256)
- ✅ Хеширование с солью
- ✅ Генерация соли
- ✅ Проверка целостности данных
- ✅ Безопасное хранение ключей

**Использование:**
```dart
final encryptionService = ref.watch(dataEncryptionServiceProvider);

// Зашифровать данные
final encrypted = await encryptionService.encryptData('sensitive data');

// Расшифровать данные
final decrypted = await encryptionService.decryptData(encrypted.value!);

// Хешировать данные
final hash = encryptionService.hashData('data to hash');

// Хешировать с солью
final salt = encryptionService.generateSalt();
final hashWithSalt = encryptionService.hashDataWithSalt('data', salt);

// Проверить целостность
final isValid = await encryptionService.verifyIntegrity(
  data: 'data',
  hash: hash.value!,
);
```

## 📊 Статистика

- **Новых сервисов**: 3
- **Сервисов безопасности**: 2
- **Методов**: 50+
- **Строк кода**: 2000+
- **Файлов**: 5

## 🎯 Преимущества

### Интеграции
- ✅ Единая точка интеграции с платформами
- ✅ Простое управление API ключами
- ✅ Проверка статуса интеграций
- ✅ Легкое добавление новых интеграций

### Резервное копирование
- ✅ Автоматическое создание резервных копий
- ✅ Восстановление данных
- ✅ Поделиться резервными копиями
- ✅ Управление версиями

### Синхронизация
- ✅ Автоматическая синхронизация
- ✅ Разрешение конфликтов
- ✅ Офлайн поддержка
- ✅ Очередь синхронизации

### Безопасность
- ✅ Биометрическая аутентификация
- ✅ Шифрование данных
- ✅ Хеширование паролей
- ✅ Проверка целостности

## 🚀 Примеры использования

### Пример 1: Интеграция с платформами

```dart
class IntegrationsPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final integrationService = ref.watch(integrationServiceProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Integrations')),
      body: ListView(
        children: [
          ListTile(
            title: Text('HackerOne'),
            trailing: Switch(
              value: false,
              onChanged: (value) async {
                if (value) {
                  await integrationService.integrateHackerOne(
                    apiKey: 'key',
                    apiSecret: 'secret',
                  );
                } else {
                  await integrationService.disconnectService('hackerone');
                }
              },
            ),
          ),
          // Другие интеграции...
        ],
      ),
    );
  }
}
```

### Пример 2: Резервное копирование

```dart
class BackupPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backupService = ref.watch(backupServiceProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Backup')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () async {
              final result = await backupService.createBackup();
              if (result.isSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Backup created')),
                );
              }
            },
            child: Text('Create Backup'),
          ),
          // Список резервных копий...
        ],
      ),
    );
  }
}
```

### Пример 3: Биометрическая аутентификация

```dart
class SecurePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final biometricAuth = ref.watch(biometricAuthServiceProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Secure Content')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final result = await biometricAuth.authenticate(
              reason: 'Please authenticate to view reports',
            );
            if (result.isSuccess && result.value == true) {
              // Показать защищенный контент
            }
          },
          child: Text('Authenticate'),
        ),
      ),
    );
  }
}
```

## ✅ Заключение

Все новые сервисы и функции безопасности готовы к использованию и значительно улучшают функциональность и безопасность приложения.

