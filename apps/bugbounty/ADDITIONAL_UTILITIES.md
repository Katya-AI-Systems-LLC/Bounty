# 🛠️ Дополнительные утилиты и виджеты

Этот документ описывает все дополнительные утилиты и виджеты, созданные для улучшения функциональности приложения.

## 🎨 Новые виджеты

### 1. ErrorBoundaryWidget 🛡️
**Виджет для обработки ошибок**

**Файл:** `lib/core/widgets/error_boundary_widget.dart`

**Возможности:**
- ✅ Автоматическая обработка ошибок
- ✅ Предотвращение крашей приложения
- ✅ Кастомный error builder
- ✅ Кнопка повтора

**Использование:**
```dart
ErrorBoundaryWidget(
  child: YourWidget(),
  errorBuilder: (context, error, stackTrace) {
    return CustomErrorWidget(error: error);
  },
)
```

### 2. NetworkStatusWidget 📡
**Виджет для отображения статуса сети**

**Файл:** `lib/core/widgets/network_status_widget.dart`

**Возможности:**
- ✅ Автоматическое определение статуса сети
- ✅ Баннер при отсутствии соединения
- ✅ Интеграция с Connectivity

**Использование:**
```dart
NetworkStatusWidget(
  showBanner: true,
  child: YourContent(),
)
```

### 3. OfflineIndicatorWidget 📴
**Индикатор офлайн режима**

**Файл:** `lib/core/widgets/offline_indicator_widget.dart`

**Возможности:**
- ✅ Отображение статуса офлайн
- ✅ Автоматическое обновление
- ✅ Компактный дизайн

**Использование:**
```dart
OfflineIndicatorWidget()
```

### 4. RetryWidget 🔄
**Виджет для повторной попытки**

**Файл:** `lib/core/widgets/retry_widget.dart`

**Возможности:**
- ✅ Отображение сообщения об ошибке
- ✅ Кнопка повтора
- ✅ Кастомная иконка

**Использование:**
```dart
RetryWidget(
  message: 'Failed to load data',
  onRetry: () {
    loadData();
  },
  icon: Icons.refresh,
)
```

## 🛠️ Новые утилиты

### 1. NetworkUtils 🌐
**Утилиты для работы с сетью**

**Файл:** `lib/core/utils/network_utils.dart`

**Методы:**
- `isHostReachable()` - Проверка доступности хоста
- `isUrlReachable()` - Проверка доступности URL
- `extractDomain()` - Извлечение домена
- `extractProtocol()` - Извлечение протокола
- `isValidIp()` - Проверка IP адреса
- `isValidIpv6()` - Проверка IPv6 адреса
- `domainToIp()` - Преобразование домена в IP
- `getAllIps()` - Получение всех IP адресов
- `isSecureUrl()` - Проверка HTTPS
- `normalizeUrl()` - Нормализация URL
- `extractQueryParams()` - Извлечение параметров
- `buildUrl()` - Построение URL

**Использование:**
```dart
// Проверка доступности хоста
final isReachable = await NetworkUtils.isHostReachable('example.com');

// Извлечение домена
final domain = NetworkUtils.extractDomain('https://example.com/path');

// Преобразование домена в IP
final ip = await NetworkUtils.domainToIp('example.com');
```

### 2. FileUtils 📁
**Утилиты для работы с файлами**

**Файл:** `lib/core/utils/file_utils.dart`

**Методы:**
- `getFileExtension()` - Получить расширение
- `getFileNameWithoutExtension()` - Имя без расширения
- `getFileName()` - Имя файла
- `getFileDirectory()` - Директория файла
- `fileExists()` - Проверка существования
- `getFileSize()` - Размер файла
- `createDirectoryIfNotExists()` - Создать директорию
- `deleteFile()` - Удалить файл
- `deleteDirectory()` - Удалить директорию
- `copyFile()` - Копировать файл
- `moveFile()` - Переместить файл
- `readFileAsString()` - Читать файл
- `writeStringToFile()` - Записать в файл
- `listFiles()` - Список файлов
- `listOnlyFiles()` - Только файлы
- `listOnlyDirectories()` - Только директории
- `isFile()` - Проверка файла
- `isDirectory()` - Проверка директории

**Использование:**
```dart
// Получить расширение
final ext = FileUtils.getFileExtension('/path/to/file.txt'); // "txt"

// Проверка существования
final exists = await FileUtils.fileExists('/path/to/file.txt');

// Читать файл
final content = await FileUtils.readFileAsString('/path/to/file.txt');

// Записать в файл
await FileUtils.writeStringToFile('/path/to/file.txt', 'content');
```

### 3. StringUtilsAdvanced 📝
**Расширенные утилиты для строк**

**Файл:** `lib/core/utils/string_utils_advanced.dart`

**Методы:**
- `removeAllSpaces()` - Удалить пробелы
- `removeAllNewlines()` - Удалить переносы
- `removeSpecialCharacters()` - Удалить спецсимволы
- `keepOnlyAlphanumeric()` - Только буквы и цифры
- `keepOnlyDigits()` - Только цифры
- `keepOnlyLetters()` - Только буквы
- `toCamelCase()` - camelCase
- `toSnakeCase()` - snake_case
- `toKebabCase()` - kebab-case
- `toPascalCase()` - PascalCase
- `toTitleCase()` - Title Case
- `extractEmails()` - Извлечь email
- `extractUrls()` - Извлечь URL
- `extractIps()` - Извлечь IP
- `extractHashes()` - Извлечь хеши
- `countWords()` - Подсчет слов
- `countCharactersWithoutSpaces()` - Символов без пробелов
- `countLines()` - Подсчет строк
- `reverse()` - Обратить строку
- `isPalindrome()` - Палиндром
- `generateRandomString()` - Случайная строка
- `maskString()` - Маскирование
- `removeDuplicates()` - Удалить дубликаты
- `join()` - Объединить
- `split()` - Разделить

**Использование:**
```dart
// Преобразование в camelCase
StringUtilsAdvanced.toCamelCase('hello world'); // "helloWorld"

// Извлечение email
final emails = StringUtilsAdvanced.extractEmails('Contact: user@example.com');

// Маскирование
StringUtilsAdvanced.maskString('1234567890'); // "123****890"

// Генерация случайной строки
final random = StringUtilsAdvanced.generateRandomString(10);
```

## 📊 Статистика

- **Новых виджетов**: 4
- **Новых утилит**: 3
- **Методов**: 50+
- **Строк кода**: 800+

## ✅ Заключение

Все дополнительные утилиты и виджеты готовы к использованию и значительно расширяют функциональность приложения.

