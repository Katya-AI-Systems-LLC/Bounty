# 🛠️ Расширенные утилиты и виджеты

Этот документ описывает все новые расширенные утилиты и виджеты, добавленные в приложение.

## 📦 Новые виджеты

### 1. DateRangePickerWidget 📅
**Продвинутый виджет для выбора диапазона дат**

**Файл:** `lib/core/widgets/date_range_picker_widget.dart`

**Возможности:**
- ✅ Выбор диапазона дат с календарем
- ✅ Быстрый выбор предустановленных диапазонов (Today, Last 7 days, Last 30 days, etc.)
- ✅ Кастомный диапазон
- ✅ Красивый UI с иконками

**Использование:**
```dart
DateRangePickerWidget(
  selectedRange: selectedRange,
  onRangeSelected: (range) {
    setState(() {
      selectedRange = range;
    });
  },
  showPresets: true,
)
```

### 2. SearchBarAdvanced 🔍
**Продвинутая поисковая строка**

**Файл:** `lib/core/widgets/search_bar_advanced.dart`

**Возможности:**
- ✅ Поиск в реальном времени
- ✅ Подсказки (suggestions)
- ✅ Кнопка очистки
- ✅ Кнопка фильтров
- ✅ Ограничение длины ввода
- ✅ Автофокус

**Использование:**
```dart
SearchBarAdvanced(
  hintText: 'Search reports...',
  onSearch: (query) {
    // Handle search
  },
  suggestions: ['Recent search 1', 'Recent search 2'],
  showSuggestions: true,
)
```

### 3. FilterChipGroupAdvanced 🏷️
**Продвинутая группа фильтров**

**Файл:** `lib/core/widgets/filter_chip_group_advanced.dart`

**Возможности:**
- ✅ Множественный выбор
- ✅ Одиночный выбор
- ✅ Иконки для опций
- ✅ Кнопка очистки
- ✅ Заголовок и метка

**Использование:**
```dart
FilterChipGroupAdvanced<String>(
  label: 'Severity',
  options: [
    FilterChipOption(
      value: 'critical',
      label: 'Critical',
      icon: Icons.warning,
    ),
    // ...
  ],
  selectedValues: selectedSeverities,
  onSelectionChanged: (values) {
    setState(() {
      selectedSeverities = values;
    });
  },
  multiSelect: true,
)
```

### 4. EmptyStateAdvanced 📭
**Продвинутое пустое состояние**

**Файл:** `lib/core/widgets/empty_state_advanced.dart`

**Возможности:**
- ✅ Кастомная иконка
- ✅ Заголовок и описание
- ✅ Одно или несколько действий
- ✅ Приоритет действий

**Использование:**
```dart
EmptyStateAdvanced(
  title: 'No Reports',
  message: 'You haven\'t created any reports yet',
  icon: Icons.bug_report,
  actions: [
    EmptyStateAction(
      button: ElevatedButton(
        onPressed: () {},
        child: Text('Create Report'),
      ),
    ),
  ],
)
```

### 5. LoadingOverlayAdvanced ⏳
**Продвинутый overlay загрузки**

**Файл:** `lib/core/widgets/loading_overlay_advanced.dart`

**Возможности:**
- ✅ Overlay поверх контента
- ✅ Кастомное сообщение
- ✅ Кастомный loader
- ✅ Настраиваемый фон

**Использование:**
```dart
LoadingOverlayAdvanced(
  isLoading: isLoading,
  message: 'Loading data...',
  child: YourContent(),
)
```

### 6. ConfirmationDialogAdvanced ✅
**Продвинутый диалог подтверждения**

**Файл:** `lib/core/widgets/confirmation_dialog_advanced.dart`

**Возможности:**
- ✅ Кастомные тексты кнопок
- ✅ Иконка
- ✅ Цвета для деструктивных действий
- ✅ Статический метод show()

**Использование:**
```dart
final confirmed = await ConfirmationDialogAdvanced.show(
  context,
  title: 'Delete Report',
  message: 'Are you sure you want to delete this report?',
  confirmText: 'Delete',
  cancelText: 'Cancel',
  isDestructive: true,
  icon: Icons.delete,
);
```

## 🔧 Новые утилиты

### 1. DateRangePickerHelper 📅
**Хелпер для работы с диапазонами дат**

**Файл:** `lib/core/utils/date_range_picker_helper.dart`

**Методы:**
- `showDateRangePickerDialog()` - Показать диалог выбора дат
- `getPresets()` - Получить предустановленные диапазоны
- `formatDateRange()` - Форматировать диапазон дат

**Использование:**
```dart
final range = await DateRangePickerHelper.showDateRangePickerDialog(
  context,
  initialDateRange: currentRange,
);
```

### 2. ExportHelper 📤
**Хелпер для экспорта данных**

**Файл:** `lib/core/utils/export_helper.dart`

**Методы:**
- `exportToJson()` - Экспорт в JSON
- `exportToCsv()` - Экспорт в CSV
- `exportToMarkdownTable()` - Экспорт в Markdown таблицу
- `shareFile()` - Поделиться файлом
- `copyToClipboard()` - Копировать в буфер обмена
- `exportReport()` - Экспорт отчета в различных форматах

**Использование:**
```dart
// Export to JSON
final json = await ExportHelper.exportToJson(data);

// Export report
await ExportHelper.exportReport(
  report: reportData,
  format: 'markdown',
);

// Copy to clipboard
await ExportHelper.copyToClipboard(text);
```

### 3. ValidationHelperAdvanced ✅
**Продвинутая валидация**

**Файл:** `lib/core/utils/validation_helper_advanced.dart`

**Методы валидации:**
- `validateUrl()` - Валидация URL
- `validateEmail()` - Валидация email
- `validateDomain()` - Валидация домена
- `validateIpAddress()` - Валидация IP адреса
- `validatePort()` - Валидация порта
- `validateSeverity()` - Валидация severity
- `validateCve()` - Валидация CVE
- `validateCvssScore()` - Валидация CVSS score
- `validateMultiple()` - Комбинированная валидация

**Использование:**
```dart
final urlValidator = ValidationHelperAdvanced.validateUrl;
final emailValidator = ValidationHelperAdvanced.validateEmail;

// In TextFormField
TextFormField(
  validator: urlValidator,
  // ...
)

// Multiple validators
final error = ValidationHelperAdvanced.validateMultiple(
  value,
  [
    ValidationHelperAdvanced.validateUrl,
    (v) => v?.isEmpty ?? true ? 'Required' : null,
  ],
);
```

### 4. ColorHelperAdvanced 🎨
**Продвинутая работа с цветами**

**Файл:** `lib/core/utils/color_helper_advanced.dart`

**Методы:**
- `getSeverityColor()` - Цвет для severity
- `getStatusColor()` - Цвет для статуса
- `createGradient()` - Создать градиент
- `getContrastColor()` - Получить контрастный цвет
- `createPalette()` - Создать палитру
- `blendColors()` - Смешать цвета
- `fromHex()` - Из hex строки
- `toHex()` - В hex строку
- `createMaterialColor()` - Создать Material Color

**Использование:**
```dart
// Get severity color
final color = ColorHelperAdvanced.getSeverityColor('critical');

// Create gradient
final gradient = ColorHelperAdvanced.createGradient(Colors.blue);

// Blend colors
final blended = ColorHelperAdvanced.blendColors(
  Colors.red,
  Colors.blue,
  0.5,
);
```

### 5. StringHelperAdvanced 📝
**Продвинутая работа со строками**

**Файл:** `lib/core/utils/string_helper_advanced.dart`

**Методы:**
- `truncate()` - Обрезать строку
- `truncateWords()` - Обрезать по словам
- `extractDomain()` - Извлечь домен из URL
- `extractPath()` - Извлечь путь из URL
- `maskEmail()` - Маскировать email
- `maskIpAddress()` - Маскировать IP
- `formatBytes()` - Форматировать байты
- `formatNumber()` - Форматировать число
- `extractMentions()` - Извлечь упоминания
- `extractHashtags()` - Извлечь хештеги
- `extractUrls()` - Извлечь URL
- `countWords()` - Подсчитать слова
- `countCharacters()` - Подсчитать символы
- `isValidUrl()` - Проверить URL
- `isValidEmail()` - Проверить email
- `stripHtml()` - Удалить HTML
- `toSlug()` - Преобразовать в slug
- `capitalizeWords()` - Капитализировать слова

**Использование:**
```dart
// Truncate
final short = StringHelperAdvanced.truncate(longText, 50);

// Extract domain
final domain = StringHelperAdvanced.extractDomain(url);

// Mask email
final masked = StringHelperAdvanced.maskEmail('user@example.com');

// Format bytes
final formatted = StringHelperAdvanced.formatBytes(1024 * 1024);

// Extract URLs
final urls = StringHelperAdvanced.extractUrls(text);
```

## 📊 Статистика

- **Новых виджетов**: 6
- **Новых утилит**: 5
- **Методов в утилитах**: 50+
- **Строк кода**: 2000+
- **Файлов**: 11

## 🎯 Преимущества

### Для разработчиков
- ✅ Переиспользуемые компоненты
- ✅ Готовые решения для частых задач
- ✅ Консистентный UI/UX
- ✅ Уменьшение дублирования кода

### Для пользователей
- ✅ Улучшенный UX
- ✅ Более интуитивный интерфейс
- ✅ Больше возможностей
- ✅ Лучшая производительность

## 🚀 Примеры использования

### Комплексный пример: Фильтрация отчетов

```dart
class ReportsFilterPage extends StatefulWidget {
  @override
  State<ReportsFilterPage> createState() => _ReportsFilterPageState();
}

class _ReportsFilterPageState extends State<ReportsFilterPage> {
  DateTimeRange? dateRange;
  List<String> selectedSeverities = [];
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Filter Reports')),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: EdgeInsets.all(16),
            child: SearchBarAdvanced(
              hintText: 'Search reports...',
              onSearch: (query) {
                setState(() {
                  searchQuery = query;
                });
              },
            ),
          ),

          // Date range picker
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: DateRangePickerWidget(
              selectedRange: dateRange,
              onRangeSelected: (range) {
                setState(() {
                  dateRange = range;
                });
              },
            ),
          ),

          // Severity filter
          Padding(
            padding: EdgeInsets.all(16),
            child: FilterChipGroupAdvanced<String>(
              label: 'Severity',
              options: [
                FilterChipOption(
                  value: 'critical',
                  label: 'Critical',
                  icon: Icons.warning,
                ),
                FilterChipOption(
                  value: 'high',
                  label: 'High',
                  icon: Icons.error,
                ),
                // ...
              ],
              selectedValues: selectedSeverities,
              onSelectionChanged: (values) {
                setState(() {
                  selectedSeverities = values;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
```

## ✅ Заключение

Все новые утилиты и виджеты готовы к использованию и значительно улучшают возможности приложения, делая его более функциональным и удобным для разработчиков и пользователей.

