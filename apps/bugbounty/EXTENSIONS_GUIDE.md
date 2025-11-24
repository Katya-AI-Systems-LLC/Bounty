# Руководство по расширениям (Extensions)

Этот документ описывает все доступные расширения в проекте и способы их использования.

## Содержание

- [Строковые расширения](#строковые-расширения)
- [Расширения для коллекций](#расширения-для-коллекций)
- [Расширения для асинхронности](#расширения-для-асинхронности)
- [Flutter расширения](#flutter-расширения)
- [Расширения для работы с данными](#расширения-для-работы-с-данными)
- [Расширения для UI](#расширения-для-ui)

## Строковые расширения

### Основные операции

```dart
final text = 'hello world';

// Преобразование регистра
text.capitalize; // 'Hello world'
text.toUpperCase; // 'HELLO WORLD'
text.toLowerCase; // 'hello world'

// Форматирование
text.toCamelCase; // 'helloWorld'
text.toSnakeCase; // 'hello_world'
text.toKebabCase; // 'hello-world'
```

### Валидация

```dart
'email@example.com'.isValidEmail; // true
'https://example.com'.isValidUrl; // true
'12345'.isNumeric; // true
```

### Манипуляции

```dart
final text = 'Hello World';

text.removeWhitespace; // 'HelloWorld'
text.reverse; // 'dlroW olleH'
text.truncate(5); // 'Hello...'
```

## Расширения для коллекций

### List расширения

```dart
final list = [1, 2, 3, 4, 5];

// Безопасный доступ
list.firstOrNull; // 1 или null
list.lastOrNull; // 5 или null

// Группировка
list.groupBy((item) => item % 2 == 0); // {true: [2, 4], false: [1, 3, 5]}

// Разделение
list.chunked(2); // [[1, 2], [3, 4], [5]]

// Удаление дубликатов
[1, 2, 2, 3].distinct; // [1, 2, 3]
```

### Map расширения

```dart
final map = {'a': 1, 'b': 2, 'c': 3};

// Фильтрация
map.filterKeys((key) => key != 'a');
map.filterValues((value) => value > 1);

// Преобразование
map.mapKeys((key) => key.toUpperCase());
map.mapValues((value) => value * 2);
```

## Расширения для асинхронности

### Future расширения

```dart
final future = Future.value(42);

// Преобразование
await future.map((value) => value * 2); // 84

// Обработка ошибок
await future.catchError((error) => 0);

// Таймаут
await future.timeout(
  const Duration(seconds: 5),
  onTimeout: () => 0,
);
```

### Stream расширения

```dart
final stream = Stream.value(42);

// Преобразование
stream.map((value) => value * 2);

// Фильтрация
stream.where((value) => value > 0);

// Обработка ошибок
stream.handleError((error) => print(error));
```

## Flutter расширения

### BuildContext расширения

```dart
// Навигация
context.push('/details');
context.pop();
context.replace('/new-route');

// Показ диалогов
context.showSnackBar('Message');
context.showDialog(AlertDialog(...));

// Получение данных
final theme = context.theme;
final mediaQuery = context.mediaQuery;
final locale = context.locale;
```

### Widget расширения

```dart
final widget = Text('Hello');

// Обертки
widget.padding(EdgeInsets.all(8));
widget.margin(EdgeInsets.all(8));
widget.center;

// Условное отображение
widget.ifCondition(true);
```

## Расширения для работы с данными

### DateTime расширения

```dart
final date = DateTime.now();

// Форматирование
date.toIso8601String;
date.toReadableString; // 'Today', 'Yesterday', etc.

// Проверки
date.isToday;
date.isYesterday;
date.isThisWeek;

// Манипуляции
date.addDays(1);
date.subtractDays(7);
```

### Color расширения

```dart
final color = Colors.blue;

// Манипуляции
color.lighten(0.2);
color.darken(0.2);
color.withOpacity(0.5);

// Преобразование
color.toHex; // '#0000FF'
color.toRgbString; // 'rgb(0, 0, 255)'
```

### Uri расширения

```dart
final uri = Uri.parse('https://example.com?param=value');

// Манипуляции с параметрами
uri.addQueryParameter('new', 'value');
uri.removeQueryParameter('param');
uri.clearQueryParameters();

// Проверки
uri.isHttps;
uri.domain;
```

## Расширения для UI

### AnimationController расширения

```dart
final controller = AnimationController(...);

// Управление
controller.restart();
controller.toggle();

// Проверки
controller.isCompleted;
controller.isAnimating;
```

### PageController расширения

```dart
final controller = PageController();

// Навигация
await controller.goToNextPage();
await controller.goToPreviousPage();
await controller.goToPage(2);

// Проверки
controller.canGoNext;
controller.canGoPrevious;
```

### Form расширения

```dart
final formKey = GlobalKey<FormState>();
final form = formKey.currentState!;

// Валидация
form.validateAll();

// Сохранение
form.saveAll();

// Сброс
form.resetAll();
```

## Использование

Для использования всех расширений, импортируйте файл:

```dart
import 'package:bugbounty/core/extensions/extensions.dart';
```

Или импортируйте конкретные расширения:

```dart
import 'package:bugbounty/core/extensions/string_extensions.dart';
import 'package:bugbounty/core/extensions/list_extensions.dart';
```

## Лучшие практики

1. **Используйте расширения для улучшения читаемости кода**
   ```dart
   // Вместо
   if (list.isNotEmpty) {
     final first = list.first;
   }
   
   // Используйте
   final first = list.firstOrNull;
   if (first != null) {
     // ...
   }
   ```

2. **Используйте расширения для цепочек операций**
   ```dart
   final result = list
       .where((item) => item > 0)
       .map((item) => item * 2)
       .distinct
       .toList();
   ```

3. **Используйте расширения для обработки ошибок**
   ```dart
   final result = await future
       .timeout(Duration(seconds: 5))
       .catchError((error) => defaultValue);
   ```

## Дополнительные ресурсы

- [Примеры использования](lib/core/utils/extension_usage_examples.dart)
- [Исходный код расширений](lib/core/extensions/)

