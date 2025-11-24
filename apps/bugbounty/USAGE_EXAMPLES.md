# 📚 Примеры использования всех компонентов

Этот документ содержит примеры использования всех основных компонентов приложения Bug Bounty Hunter.

## 🎨 UI Виджеты

### Toast уведомления
```dart
// Простые toast
Toast.success(context, 'Operation successful!');
Toast.error(context, 'An error occurred!');
Toast.warning(context, 'Warning message!');
Toast.info(context, 'Information message!');

// С настройками
Toast.show(
  context,
  message: 'Custom message',
  type: ToastType.success,
  duration: Duration(seconds: 5),
);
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
  actionLabel: 'Add Item',
  onAction: () {
    // Add item
  },
)
```

### Search Bar
```dart
SearchBarWidget(
  hintText: 'Search...',
  onChanged: (query) {
    filterItems(query);
  },
  onSubmitted: (query) {
    performSearch(query);
  },
)
```

### Bottom Sheet
```dart
BottomSheetWidget.show(
  context: context,
  title: 'Options',
  child: ListView(...),
  actions: [
    IconButton(...),
  ],
)
```

### Loading Overlay
```dart
LoadingOverlayWidget(
  isLoading: isLoading,
  message: 'Loading...',
  child: YourContent(),
)

// Глобальный overlay
GlobalLoadingOverlay.show(context, message: 'Loading...');
GlobalLoadingOverlay.hide();
```

### Skeleton Loader
```dart
// Простой скелетон
SkeletonLoaderWidget(
  width: 100,
  height: 20,
)

// Скелетон списка
ListSkeletonLoader(
  itemCount: 5,
  itemHeight: 80,
)

// Скелетон карточки
CardSkeletonLoader()
```

## 🛠️ Утилиты

### DateTime Helper
```dart
// Форматирование
DateTimeHelper.formatDate(DateTime.now()); // "2024-01-15"
DateTimeHelper.formatTime(DateTime.now()); // "14:30"
DateTimeHelper.formatDateTime(DateTime.now()); // "2024-01-15 14:30"

// Относительное время
DateTimeHelper.relativeTime(date); // "2 hours ago"

// Проверки
DateTimeHelper.isToday(date);
DateTimeHelper.isYesterday(date);
DateTimeHelper.isTomorrow(date);

// Периоды
DateTimeHelper.startOfDay(date);
DateTimeHelper.endOfDay(date);
DateTimeHelper.startOfWeek(date);
DateTimeHelper.endOfWeek(date);
DateTimeHelper.startOfMonth(date);
DateTimeHelper.endOfMonth(date);

// Разница
DateTimeHelper.daysDifference(date1, date2);
DateTimeHelper.hoursDifference(date1, date2);
```

### Format Helper
```dart
// Размер файла
FormatHelper.formatFileSize(1024 * 1024); // "1.00 MB"

// Число с разделителями
FormatHelper.formatNumber(1000000); // "1,000,000"

// Проценты
FormatHelper.formatPercentage(0.15); // "15.0%"

// Валюта
FormatHelper.formatCurrency(99.99); // "$99.99"

// Длительность
FormatHelper.formatDuration(Duration(hours: 2, minutes: 30)); // "2h 30m"

// Телефон
FormatHelper.formatPhone('1234567890'); // "(123) 456-7890"

// Email (скрытие)
FormatHelper.formatEmail('user@example.com'); // "use***@example.com"

// Обрезка текста
FormatHelper.truncate('Long text...', maxLength: 10); // "Long text..."
```

### Validation Helper
```dart
// Email
ValidationHelper.isValidEmail('test@example.com'); // true

// URL
ValidationHelper.isValidUrl('https://example.com'); // true

// IP адрес
ValidationHelper.isValidIpAddress('192.168.1.1'); // true

// Телефон
ValidationHelper.isValidPhone('1234567890'); // true

// Пароль
ValidationHelper.isValidPassword('Password123'); // true
ValidationHelper.isStrongPassword('Password123!'); // true

// Домен
ValidationHelper.isValidDomain('example.com'); // true

// Порт
ValidationHelper.isValidPort(8080); // true

// UUID
ValidationHelper.isValidUuid('550e8400-e29b-41d4-a716-446655440000'); // true

// Хеш
ValidationHelper.isValidHash('5d41402abc4b2a76b9719d911017c592'); // true
```

## 🔗 Сервисы

### Integration Service
```dart
final integrationService = ref.watch(integrationServiceProvider);

// Интеграция с HackerOne
await integrationService.integrateHackerOne(
  apiKey: 'your-api-key',
  apiSecret: 'your-api-secret',
);

// Интеграция с Bugcrowd
await integrationService.integrateBugcrowd(
  apiKey: 'your-api-key',
);

// Получить список интегрированных сервисов
final services = await integrationService.getIntegratedServices();
```

### Backup Service
```dart
final backupService = ref.watch(backupServiceProvider);

// Создать резервную копию
await backupService.createBackup();

// Получить список резервных копий
final backups = await backupService.getBackupFiles();

// Восстановить из резервной копии
await backupService.restoreBackup(filePath);

// Поделиться резервной копией
await backupService.shareBackup(filePath);
```

### Shodan Service
```dart
final shodanService = ref.watch(shodanServiceProvider);

// Поиск хостов
final result = await shodanService.searchHosts(
  query: 'apache',
  page: 1,
);

// Получить информацию о хосте
final hostInfo = await shodanService.getHostInfo('8.8.8.8');

// Подсчет хостов
final count = await shodanService.countHosts('apache');
```

### VirusTotal Service
```dart
final virustotalService = ref.watch(virustotalServiceProvider);

// Сканировать URL
await virustotalService.scanUrl('https://example.com');

// Получить отчет о домене
await virustotalService.getDomainReport('example.com');

// Получить отчет об IP
await virustotalService.getIpReport('8.8.8.8');

// Сканировать файл
await virustotalService.scanFile('/path/to/file.exe');
```

## 📱 Полные примеры

Все полные примеры находятся в файле:
`lib/core/examples/comprehensive_examples.dart`

Этот файл содержит готовые виджеты-примеры для всех компонентов:
- ToastExamples
- PullToRefreshExample
- EmptyStateExample
- SearchBarExample
- BottomSheetExample
- LoadingOverlayExample
- SkeletonLoaderExample
- DateTimeHelperExample
- FormatHelperExample
- ValidationHelperExample
- IntegrationServiceExample
- BackupServiceExample
- ShodanServiceExample
- VirusTotalServiceExample

## 🚀 Быстрый старт

1. Импортируйте нужные компоненты
2. Используйте примеры из этого документа
3. Адаптируйте под свои нужды
4. Проверьте полные примеры в `comprehensive_examples.dart`

## ✅ Заключение

Все компоненты имеют подробные примеры использования. Используйте этот документ как справочник при разработке.

