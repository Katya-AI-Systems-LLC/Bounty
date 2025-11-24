# 🎨 Дополнительные виджеты и утилиты

Этот документ описывает все дополнительные виджеты и утилиты, созданные для улучшения функциональности приложения.

## 🎨 Новые виджеты

### 1. ExpandableCardWidget 📂
**Карточка с возможностью раскрытия**

**Файл:** `lib/core/widgets/expandable_card_widget.dart`

**Возможности:**
- ✅ Раскрывающаяся карточка
- ✅ Кастомные leading и trailing виджеты
- ✅ Начальное состояние
- ✅ Callback при изменении состояния
- ✅ Плавные анимации

**Использование:**
```dart
ExpandableCardWidget(
  title: 'Details',
  initiallyExpanded: false,
  leading: Icon(Icons.info),
  child: Text('Content here'),
  onExpandedChanged: () {
    print('Expanded state changed');
  },
)
```

### 2. CountdownTimerWidget ⏱️
**Таймер обратного отсчета**

**Файл:** `lib/core/widgets/countdown_timer_widget.dart`

**Возможности:**
- ✅ Обратный отсчет времени
- ✅ Кастомное форматирование
- ✅ Callback при завершении
- ✅ Автоматическое обновление

**Использование:**
```dart
CountdownTimerWidget(
  duration: Duration(minutes: 5),
  onFinished: () {
    print('Timer finished');
  },
  formatter: (duration) {
    return '${duration.inMinutes}:${duration.inSeconds.remainder(60)}';
  },
)
```

### 3. ProgressIndicatorWidget 📊
**Индикатор прогресса с текстом**

**Файл:** `lib/core/widgets/progress_indicator_widget.dart`

**Возможности:**
- ✅ Визуальный индикатор прогресса
- ✅ Отображение процентов
- ✅ Кастомные цвета
- ✅ Настраиваемая высота
- ✅ Поддержка label

**Использование:**
```dart
ProgressIndicatorWidget(
  progress: 0.75,
  label: 'Upload Progress',
  showPercentage: true,
  progressColor: Colors.green,
)
```

### 4. BadgeWidget 🏷️
**Виджет бейджа**

**Файл:** `lib/core/widgets/badge_widget.dart`

**Возможности:**
- ✅ Текстовый бейдж
- ✅ Числовой бейдж
- ✅ Бейдж с иконкой
- ✅ Кастомные цвета
- ✅ Настройка отображения нуля

**Использование:**
```dart
// Простой бейдж
BadgeWidget(
  text: 'New',
  backgroundColor: Colors.red,
)

// Числовой бейдж
BadgeWidget(
  count: 5,
  showZero: false,
)

// Бейдж с иконкой
BadgeIconWidget(
  icon: Icon(Icons.notifications),
  count: 3,
)
```

### 5. ChipGroupWidget 🎯
**Группа чипов с выбором**

**Файл:** `lib/core/widgets/chip_group_widget.dart`

**Возможности:**
- ✅ Множественный выбор
- ✅ Одиночный выбор
- ✅ Кастомные цвета
- ✅ Callback при изменении выбора
- ✅ Гибкая настройка

**Использование:**
```dart
ChipGroupWidget<String>(
  items: ['Option 1', 'Option 2', 'Option 3'],
  labelBuilder: (item) => item,
  selectedItems: ['Option 1'],
  multiSelect: true,
  onSelectionChanged: (selected) {
    print('Selected: $selected');
  },
)
```

## 🛠️ Новые утилиты

### 1. JsonUtilsAdvanced 📄
**Расширенные утилиты для работы с JSON**

**Файл:** `lib/core/utils/json_utils_advanced.dart`

**Методы:**
- `safeParse()` - Безопасный парсинг JSON
- `safeParseList()` - Безопасный парсинг списка
- `toJsonString()` - Преобразование в JSON строку
- `getValueByPath()` - Получить значение по пути
- `setValueByPath()` - Установить значение по пути
- `removeValueByPath()` - Удалить значение по пути
- `hasPath()` - Проверить существование пути
- `merge()` - Объединить два JSON объекта
- `getAllKeys()` - Получить все ключи рекурсивно
- `filterKeys()` - Фильтровать по ключам
- `flatten()` - Преобразовать в плоскую структуру
- `unflatten()` - Преобразовать в вложенную структуру
- `areEqual()` - Сравнить два JSON объекта
- `clone()` - Клонировать JSON объект
- `validateStructure()` - Валидация структуры
- `listToJson()` - Преобразовать список в JSON

**Использование:**
```dart
// Безопасный парсинг
final json = JsonUtilsAdvanced.safeParse(jsonString);

// Работа с путями
final name = JsonUtilsAdvanced.getValueByPath(json, 'user.name');
JsonUtilsAdvanced.setValueByPath(json, 'user.age', 30);

// Объединение
final merged = JsonUtilsAdvanced.merge(json1, json2);

// Плоская структура
final flat = JsonUtilsAdvanced.flatten(nestedJson);

// Валидация
final isValid = JsonUtilsAdvanced.validateStructure(
  json,
  {'name': String, 'age': int},
);
```

## 📊 Статистика

- **Новых виджетов**: 5
- **Новых утилит**: 1
- **Методов**: 20+
- **Строк кода**: 600+

## ✅ Заключение

Все дополнительные виджеты и утилиты готовы к использованию и значительно расширяют функциональность приложения.

