# Специфичные функции для баг-баунти

Этот документ описывает специальные сервисы и виджеты, созданные специально для баг-баунти и OSINT.

## Содержание

- [OSINT Service](#osint-service)
- [Vulnerability Scanner Service](#vulnerability-scanner-service)
- [Report Generator Service](#report-generator-service)
- [Bug Bounty Widgets](#bug-bounty-widgets)

## OSINT Service

Продвинутый сервис для Open Source Intelligence (OSINT) исследований.

### Возможности

- **Поиск поддоменов**: Найти все поддомены домена
- **DNS записи**: Получить DNS записи домена
- **Открытые порты**: Сканирование открытых портов
- **Утечки данных**: Проверка email на утечки
- **Информация о домене**: Полная информация о домене
- **SSL сертификаты**: Информация о SSL сертификатах
- **Социальные сети**: Поиск в социальных сетях
- **Анализ технологий**: Определение используемых технологий

### Примеры использования

```dart
final osintService = OSINTService(
  dio: dio,
  cacheManager: cacheManager,
  networkInfo: networkInfo,
);

// Поиск поддоменов
final subdomains = await osintService.findSubdomains(
  domain: 'example.com',
);

// DNS записи
final dnsRecords = await osintService.findDnsRecords(
  domain: 'example.com',
  recordTypes: ['A', 'AAAA', 'MX', 'TXT'],
);

// Открытые порты
final openPorts = await osintService.findOpenPorts(
  host: 'example.com',
  ports: [80, 443, 8080],
);

// Утечки данных
final breaches = await osintService.findDataBreaches(
  email: 'user@example.com',
);

// Информация о домене
final domainInfo = await osintService.getDomainInfo(
  domain: 'example.com',
);

// SSL информация
final sslInfo = await osintService.getSslInfo(
  domain: 'example.com',
);

// Поиск в социальных сетях
final socialResults = await osintService.searchSocialMedia(
  query: 'username',
  platforms: ['twitter', 'github', 'linkedin'],
);

// Анализ технологий
final technologies = await osintService.analyzeTechnologies(
  url: 'https://example.com',
);
```

## Vulnerability Scanner Service

Сервис для сканирования уязвимостей.

### Возможности

- **SQL Injection**: Сканирование на SQL инъекции
- **XSS**: Сканирование на XSS уязвимости
- **CSRF**: Проверка защиты от CSRF
- **Security Headers**: Анализ заголовков безопасности
- **Полное сканирование**: Комплексное сканирование
- **Открытые директории**: Поиск открытых директорий
- **Утечки информации**: Поиск утечек информации

### Примеры использования

```dart
final scannerService = VulnerabilityScannerService(
  dio: dio,
  cacheManager: cacheManager,
  networkInfo: networkInfo,
);

// Сканирование SQL Injection
final sqlVulns = await scannerService.scanSqlInjection(
  url: 'https://example.com/search',
  parameters: ['q', 'id'],
);

// Сканирование XSS
final xssVulns = await scannerService.scanXss(
  url: 'https://example.com/search',
  parameters: ['q'],
);

// Проверка CSRF
final csrfResult = await scannerService.scanCsrf(
  url: 'https://example.com',
);

// Анализ заголовков безопасности
final headers = await scannerService.scanSecurityHeaders(
  url: 'https://example.com',
);

// Полное сканирование
final fullScan = await scannerService.fullScan(
  url: 'https://example.com',
  scanTypes: ['sql', 'xss', 'csrf', 'headers'],
);

// Поиск открытых директорий
final directories = await scannerService.scanOpenDirectories(
  url: 'https://example.com',
  paths: ['/admin', '/backup', '/config'],
);

// Поиск утечек информации
final leaks = await scannerService.scanInformationLeaks(
  url: 'https://example.com',
);
```

## Report Generator Service

Сервис для генерации отчетов о багах в различных форматах.

### Возможности

- **Markdown**: Генерация отчета в Markdown
- **HTML**: Генерация отчета в HTML
- **JSON**: Генерация отчета в JSON
- **Стилизация**: Красивое оформление отчетов

### Примеры использования

```dart
final reportGenerator = ReportGeneratorService(
  cacheManager: cacheManager,
);

// Данные отчета
final reportData = {
  'title': 'SQL Injection Vulnerability',
  'severity': 'High',
  'status': 'Open',
  'reporter': 'Security Researcher',
  'date': DateTime.now().toIso8601String(),
  'description': 'SQL injection found in search parameter',
  'steps': [
    'Navigate to /search',
    'Enter SQL payload in search field',
    'Observe database error',
  ],
  'expected': 'Input should be sanitized',
  'actual': 'SQL query executed directly',
  'proof': "SELECT * FROM users WHERE name = '' OR '1'='1'",
  'impact': 'Potential data breach',
  'recommendations': [
    'Use parameterized queries',
    'Implement input validation',
    'Use prepared statements',
  ],
};

// Генерация Markdown
final markdown = await reportGenerator.generateMarkdownReport(
  reportData: reportData,
);

// Генерация HTML
final html = await reportGenerator.generateHtmlReport(
  reportData: reportData,
);

// Генерация JSON
final json = await reportGenerator.generateJsonReport(
  reportData: reportData,
);
```

## Bug Bounty Widgets

Специальные виджеты для отображения данных баг-баунти.

### VulnerabilityCard

Виджет для отображения карточки уязвимости.

```dart
VulnerabilityCard(
  title: 'SQL Injection',
  severity: 'High',
  description: 'SQL injection found in search parameter',
  onTap: () {
    // Обработка нажатия
  },
  actions: [
    IconButton(
      icon: Icon(Icons.edit),
      onPressed: () {},
    ),
    IconButton(
      icon: Icon(Icons.delete),
      onPressed: () {},
    ),
  ],
)
```

### OSINTResultCard

Виджет для отображения результата OSINT исследования.

```dart
OSINTResultCard(
  title: 'subdomain.example.com',
  type: 'subdomain',
  data: {
    'ip': '192.168.1.1',
    'status': 'active',
  },
  onTap: () {
    // Обработка нажатия
  },
  trailing: Icon(Icons.open_in_new),
)
```

## Интеграция

Все сервисы интегрированы через dependency injection:

```dart
final osintServiceProvider = Provider<OSINTService>((ref) {
  return OSINTService(
    dio: ref.read(dioProvider),
    cacheManager: ref.read(cacheManagerProvider),
    networkInfo: ref.read(networkInfoProvider),
  );
});

final vulnerabilityScannerProvider = Provider<VulnerabilityScannerService>((ref) {
  return VulnerabilityScannerService(
    dio: ref.read(dioProvider),
    cacheManager: ref.read(cacheManagerProvider),
    networkInfo: ref.read(networkInfoProvider),
  );
});

final reportGeneratorProvider = Provider<ReportGeneratorService>((ref) {
  return ReportGeneratorService(
    cacheManager: ref.read(cacheManagerProvider),
  );
});
```

## Использование виджетов

```dart
import 'package:bugbounty/core/widgets/bugbounty/bugbounty_widgets.dart';

// Использование VulnerabilityCard
VulnerabilityCard(...)

// Использование OSINTResultCard
OSINTResultCard(...)
```

## Преимущества

1. **Специализация**: Специально для баг-баунти и OSINT
2. **Кэширование**: Автоматическое кэширование результатов
3. **Форматирование**: Красивое оформление отчетов
4. **Гибкость**: Поддержка различных форматов
5. **UI компоненты**: Готовые виджеты для отображения

## Дополнительные ресурсы

- [Исходный код сервисов](lib/core/services/)
- [Исходный код виджетов](lib/core/widgets/bugbounty/)

