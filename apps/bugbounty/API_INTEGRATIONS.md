# 🔗 Дополнительные интеграции с API

Этот документ описывает все дополнительные API клиенты, созданные для интеграции с различными платформами и сервисами.

## 📡 Новые API клиенты

### 1. Intigriti API Client 🛡️
**Интеграция с платформой Intigriti**

**Файл:** `lib/core/api/intigriti_api_client.dart`

**Возможности:**
- ✅ Получение информации о пользователе
- ✅ Список программ
- ✅ Детали программы
- ✅ Получение отчетов (submissions)
- ✅ Детали отчета
- ✅ Создание нового отчета
- ✅ Обновление отчета

**Методы:**
```dart
// Получить информацию о пользователе
Future<Result<Map<String, dynamic>>> getUser()

// Получить список программ
Future<Result<List<Map<String, dynamic>>>> getPrograms({
  int? page,
  int? limit,
})

// Получить детали программы
Future<Result<Map<String, dynamic>>> getProgram(String id)

// Получить отчеты
Future<Result<List<Map<String, dynamic>>>> getSubmissions({
  int? page,
  int? limit,
  String? status,
})

// Получить детали отчета
Future<Result<Map<String, dynamic>>> getSubmission(String id)

// Создать новый отчет
Future<Result<Map<String, dynamic>>> createSubmission(Map<String, dynamic> data)

// Обновить отчет
Future<Result<Map<String, dynamic>>> updateSubmission(String id, Map<String, dynamic> data)
```

**Использование:**
```dart
final intigritiService = ref.watch(intigritiServiceProvider);

// Получить программы
final programsResult = await intigritiService.getPrograms();
if (programsResult.isSuccess) {
  final programs = programsResult.dataOrNull;
  // Использовать программы
}

// Создать отчет
final submissionResult = await intigritiService.createSubmission({
  'title': 'XSS Vulnerability',
  'description': '...',
  'severity': 'high',
});
```

### 2. Shodan API Client 🔍
**Интеграция с Shodan для OSINT**

**Файл:** `lib/core/api/shodan_api_client.dart`

**Возможности:**
- ✅ Информация об аккаунте
- ✅ Поиск хостов
- ✅ Информация о хосте
- ✅ Подсчет хостов
- ✅ Список портов
- ✅ Протоколы

**Методы:**
```dart
// Получить информацию об аккаунте
Future<Result<Map<String, dynamic>>> getAccountInfo()

// Поиск хостов
Future<Result<Map<String, dynamic>>> searchHosts({
  required String query,
  int? page,
})

// Получить информацию о хосте
Future<Result<Map<String, dynamic>>> getHostInfo(String ip)

// Подсчет хостов
Future<Result<Map<String, dynamic>>> countHosts(String query)

// Получить список портов
Future<Result<List<int>>> getPorts()

// Получить протоколы
Future<Result<Map<String, dynamic>>> getProtocols()
```

**Использование:**
```dart
final shodanService = ref.watch(shodanServiceProvider);

// Поиск хостов
final searchResult = await shodanService.searchHosts(
  query: 'apache',
  page: 1,
);

// Получить информацию о хосте
final hostResult = await shodanService.getHostInfo('8.8.8.8');
```

### 3. VirusTotal API Client 🦠
**Интеграция с VirusTotal для анализа безопасности**

**Файл:** `lib/core/api/virustotal_api_client.dart`

**Возможности:**
- ✅ Сканирование URL
- ✅ Отчет о URL
- ✅ Сканирование файла
- ✅ Отчет о файле
- ✅ Отчет о домене
- ✅ Отчет об IP адресе
- ✅ Комментарии
- ✅ Добавление комментариев

**Методы:**
```dart
// Сканировать URL
Future<Result<Map<String, dynamic>>> scanUrl(String url)

// Получить отчет о URL
Future<Result<Map<String, dynamic>>> getUrlReport(String urlId)

// Сканировать файл
Future<Result<Map<String, dynamic>>> scanFile(String filePath)

// Получить отчет о файле
Future<Result<Map<String, dynamic>>> getFileReport(String fileId)

// Получить отчет о домене
Future<Result<Map<String, dynamic>>> getDomainReport(String domain)

// Получить отчет об IP адресе
Future<Result<Map<String, dynamic>>> getIpReport(String ip)

// Получить комментарии
Future<Result<Map<String, dynamic>>> getComments(String resourceId)

// Добавить комментарий
Future<Result<Map<String, dynamic>>> addComment(String resourceId, String comment)
```

**Использование:**
```dart
final virustotalService = ref.watch(virustotalServiceProvider);

// Сканировать URL
final scanResult = await virustotalService.scanUrl('https://example.com');

// Получить отчет о домене
final domainResult = await virustotalService.getDomainReport('example.com');

// Сканировать файл
final fileResult = await virustotalService.scanFile('/path/to/file.exe');
```

## 🔧 Интеграция в Dependency Injection

Все новые API клиенты интегрированы в систему dependency injection:

```dart
// Intigriti Service
final intigritiServiceProvider = Provider<IntigritiService>((ref) {
  final dio = ref.watch(dioProvider);
  return IntigritiService(dio: dio);
});

// Shodan Service
final shodanServiceProvider = Provider<ShodanService>((ref) {
  final dio = ref.watch(dioProvider);
  return ShodanService(dio: dio);
});

// VirusTotal Service
final virustotalServiceProvider = Provider<VirusTotalService>((ref) {
  final dio = ref.watch(dioProvider);
  return VirusTotalService(dio: dio);
});
```

## 📊 Статистика

- **Новых API клиентов**: 3
- **Методов**: 20+
- **Строк кода**: 500+
- **Файлов**: 3

## 🎯 Особенности

### Intigriti
- ✅ Полная интеграция с API
- ✅ Управление программами
- ✅ Управление отчетами
- ✅ Пагинация

### Shodan
- ✅ Поиск хостов
- ✅ Информация о хостах
- ✅ OSINT инструменты
- ✅ Подсчет результатов

### VirusTotal
- ✅ Сканирование URL
- ✅ Сканирование файлов
- ✅ Отчеты о доменах и IP
- ✅ Комментарии

## 🔐 Безопасность

Все API клиенты используют:
- ✅ Авторизацию через API ключи
- ✅ Безопасное хранение credentials
- ✅ Обработку ошибок
- ✅ Retry механизмы

## ✅ Заключение

Все дополнительные API клиенты готовы к использованию и полностью интегрированы в приложение. Они предоставляют расширенную функциональность для работы с различными платформами и сервисами.

