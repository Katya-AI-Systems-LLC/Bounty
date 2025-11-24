# Сводка по расширениям (Extensions Summary)

Этот документ содержит полный список всех созданных расширений в проекте.

## Статистика

- **Всего расширений**: 80+
- **Категорий**: 15+
- **Файлов расширений**: 80+

## Категории расширений

### 1. Базовые типы данных

#### String Extensions (`string_extensions.dart`)
- Преобразование регистра (capitalize, toCamelCase, toSnakeCase, etc.)
- Валидация (isValidEmail, isValidUrl, isNumeric, etc.)
- Манипуляции (removeWhitespace, reverse, truncate, etc.)
- Форматирование (toSlug, toTitleCase, etc.)

#### Number Extensions (`num_extensions.dart`)
- Форматирование (toCurrency, toPercentage, etc.)
- Округление (roundTo, floorTo, ceilTo, etc.)
- Проверки (isBetween, isPositive, isNegative, etc.)
- Преобразование (toIntSafe, toDoubleSafe, etc.)

#### DateTime Extensions (`date_time_extensions.dart`)
- Форматирование (toIso8601String, toReadableString, etc.)
- Проверки (isToday, isYesterday, isThisWeek, etc.)
- Манипуляции (addDays, subtractDays, etc.)
- Сравнения (isBefore, isAfter, etc.)

### 2. Коллекции

#### List Extensions (`list_extensions.dart`)
- Безопасный доступ (firstOrNull, lastOrNull, elementAtOrNull, etc.)
- Группировка (groupBy, chunked, etc.)
- Фильтрация (distinct, whereNotNull, etc.)
- Преобразование (mapIndexed, flatMap, etc.)

#### Map Extensions (`map_extensions.dart`)
- Фильтрация (filterKeys, filterValues, etc.)
- Преобразование (mapKeys, mapValues, etc.)
- Манипуляции (invert, merge, etc.)

#### Iterable Extensions (`iterable_extensions.dart`)
- Группировка (groupBy, partition, etc.)
- Преобразование (mapIndexed, flatMap, etc.)
- Фильтрация (distinct, whereNotNull, etc.)

### 3. Асинхронность

#### Future Extensions (`future_extensions.dart`)
- Преобразование (map, flatMap, etc.)
- Обработка ошибок (catchError, onError, etc.)
- Таймауты (timeout, withTimeout, etc.)
- Комбинирование (combine, zip, etc.)

#### Stream Extensions (`stream_extensions.dart`)
- Преобразование (map, flatMap, etc.)
- Фильтрация (where, distinct, etc.)
- Обработка ошибок (handleError, onError, etc.)
- Комбинирование (combine, zip, etc.)

### 4. Flutter Core

#### BuildContext Extensions (`build_context_extensions.dart`)
- Навигация (push, pop, replace, etc.)
- Показ диалогов (showSnackBar, showDialog, etc.)
- Получение данных (theme, mediaQuery, locale, etc.)

#### Widget Extensions (`widget_extensions.dart`)
- Обертки (padding, margin, center, etc.)
- Условное отображение (ifCondition, ifNotNull, etc.)
- Трансформации (opacity, rotation, scale, etc.)

#### Color Extensions (`color_extensions.dart`)
- Манипуляции (lighten, darken, withOpacity, etc.)
- Преобразование (toHex, toRgbString, etc.)
- Проверки (isLight, isDark, etc.)

#### Duration Extensions (`duration_extensions.dart`)
- Форматирование (toReadableString, etc.)
- Преобразование (toSeconds, toMinutes, etc.)

### 5. UI Компоненты

#### Scroll Extensions (`scroll_extensions.dart`)
- Прокрутка (scrollToTop, scrollToBottom, etc.)
- Проверки (isAtTop, isAtBottom, etc.)

#### Animation Extensions (`animation_extensions.dart`, `animation_extensions_enhanced.dart`)
- Управление (restart, toggle, etc.)
- Проверки (isCompleted, isAnimating, etc.)

#### Form Extensions (`form_extensions.dart`, `form_field_extensions.dart`)
- Валидация (validateAll, validateField, etc.)
- Сохранение (saveAll, saveField, etc.)
- Сброс (resetAll, resetField, etc.)

#### Controller Extensions
- **TabController** (`tab_controller_extensions.dart`): next, previous, goToFirst, etc.
- **PageController** (`page_controller_extensions.dart`): goToNextPage, goToPreviousPage, etc.
- **AnimationController** (`animation_controller_extensions.dart`): restart, toggle, etc.

### 6. Тема и стили

#### Theme Extensions
- **ThemeData** (`theme_data_extensions.dart`): isDark, isLight, getContrastColor
- **TextTheme** (`text_theme_extensions.dart`): headline, subheadline, body, etc.
- **TextStyle** (`text_style_extensions.dart`): bold, italic, underlined, etc.
- **IconThemeData** (`icon_theme_extensions.dart`): withColor, withSize, etc.

#### Decoration Extensions
- **BoxDecoration** (`box_decoration_extensions.dart`): withColor, withGradient, etc.
- **Border** (`border_extensions.dart`): withAllSides, withColor, etc.
- **InputDecoration** (`input_decoration_extensions.dart`): withIcon, withHint, etc.
- **ButtonStyle** (`button_style_extensions.dart`): withBackgroundColor, etc.

### 7. Медиа и размеры

#### MediaQuery Extensions (`media_query_extensions.dart`)
- Размеры (width, height, diagonal, etc.)
- Проверки (isMobile, isTablet, isDesktop, etc.)
- Ориентация (isPortrait, isLandscape, etc.)

#### Size Extensions (`size_extensions.dart`)
- Преобразование (toOffset, etc.)
- Проверки (isZero, isEmpty, etc.)

### 8. Работа с данными

#### Uri Extensions (`uri_extensions.dart`, `uri_creators.dart`)
- Манипуляции с параметрами (addQueryParameter, removeQueryParameter, etc.)
- Проверки (isHttps, isHttp, isLocal, etc.)
- Преобразование (decodedQueryParameters, etc.)

#### RegExp Extensions (`reg_exp_extensions.dart`)
- Поиск (findAllMatches, findFirstMatch, etc.)
- Замена (replaceAllMatches, etc.)
- Группы (getGroups, etc.)

#### Bytes Extensions (`bytes_extensions.dart`)
- Преобразование (toBase64, toHex, toUtf8String, etc.)
- Хеширование (simpleHash, etc.)
- Сравнение (equals, etc.)

### 9. Обработка ошибок

#### Exception Extensions (`exception_extensions.dart`)
- Информация (message, type, toDetailedString, etc.)
- Проверки (isType, etc.)

#### Result Extensions (`result_extensions.dart`)
- Проверки (isSuccess, isFailure, etc.)
- Преобразование (map, mapError, etc.)
- Обработка (fold, etc.)

### 10. Асинхронные примитивы

#### StreamController Extensions (`stream_controller_extensions.dart`)
- Безопасные операции (addSafely, addErrorSafely, etc.)

#### Completer Extensions (`completer_extensions.dart`)
- Безопасные операции (completeSafely, completeErrorSafely, etc.)

#### Timer Extensions (`timer_extensions.dart`)
- Безопасные операции (cancelSafely, etc.)

### 11. Специальные типы

#### Enum Extensions (`enum_extensions.dart`)
- Информация (name, index, stringValue, etc.)
- Создание из строки (toEnum, etc.)

#### Comparable Extensions (`comparable_extensions.dart`)
- Проверки (isBetween, isLessThan, isGreaterThan, etc.)
- Ограничение (clampBetween, etc.)

#### Type Extensions (`type_extensions.dart`, `runtime_type_extensions.dart`)
- Информация (name, simpleName, etc.)
- Проверки (isSubtypeOf, isNullable, etc.)

### 12. Дополнительные утилиты

#### Helpers
- **DateRangeHelper** (`date_range_helper.dart`): Работа с диапазонами дат
- **ColorSchemeHelper** (`color_scheme_helper.dart`): Создание цветовых схем
- **TextStyleHelper** (`text_style_helper.dart`): Создание текстовых стилей
- **SpacingHelper** (`spacing_helper.dart`): Стандартные отступы

## Использование

### Импорт всех расширений

```dart
import 'package:bugbounty/core/extensions/extensions.dart';
```

### Импорт конкретных расширений

```dart
import 'package:bugbounty/core/extensions/string_extensions.dart';
import 'package:bugbounty/core/extensions/list_extensions.dart';
```

## Примеры использования

См. файл [extension_usage_examples.dart](lib/core/utils/extension_usage_examples.dart) для подробных примеров.

## Документация

- [Руководство по расширениям](EXTENSIONS_GUIDE.md)
- [Примеры использования](lib/core/utils/extension_usage_examples.dart)

## Примечания

- Все расширения следуют принципам Flutter/Dart best practices
- Расширения не изменяют оригинальные типы, только добавляют методы
- Все расширения полностью типизированы
- Расширения оптимизированы для производительности

