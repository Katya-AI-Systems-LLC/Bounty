# 🚀 Продвинутые сервисы и утилиты

Этот документ описывает все продвинутые сервисы и утилиты, созданные для расширения функциональности приложения.

## 🔔 Продвинутые сервисы

### 1. NotificationServiceAdvanced 📢
**Продвинутый сервис уведомлений**

**Файл:** `lib/core/services/notification_service_advanced.dart`

**Возможности:**
- ✅ Простые уведомления
- ✅ Уведомления с большим текстом
- ✅ Уведомления с изображениями
- ✅ Запланированные уведомления
- ✅ Периодические уведомления
- ✅ Управление уведомлениями
- ✅ Получение активных уведомлений

**Использование:**
```dart
final notificationService = NotificationServiceAdvanced();
await notificationService.initialize();

// Простое уведомление
await notificationService.showNotification(
  id: 1,
  title: 'New Report',
  body: 'You have a new bug report',
);

// Уведомление с большим текстом
await notificationService.showBigTextNotification(
  id: 2,
  title: 'Report Details',
  body: 'Long text content...',
);

// Запланированное уведомление
await notificationService.scheduleNotification(
  id: 3,
  title: 'Reminder',
  body: 'Don\'t forget to submit your report',
  scheduledDate: DateTime.now().add(Duration(hours: 1)),
);
```

### 2. CacheServiceAdvanced 💾
**Продвинутый сервис кэширования**

**Файл:** `lib/core/services/cache_service_advanced.dart`

**Возможности:**
- ✅ Сохранение и получение данных
- ✅ Работа с JSON
- ✅ Работа со списками
- ✅ Счетчики (increment/decrement)
- ✅ Операции со списками
- ✅ Управление boxes
- ✅ Получение всех данных

**Использование:**
```dart
final cacheService = CacheServiceAdvanced();

// Сохранение данных
await cacheService.set('myBox', 'key', 'value');

// Получение данных
final value = cacheService.get<String>('myBox', 'key');

// Работа с JSON
await cacheService.setJson('myBox', 'user', {'name': 'John', 'age': 30});
final user = cacheService.getJson('myBox', 'user');

// Работа со списками
await cacheService.setList('myBox', 'items', [1, 2, 3]);
final items = cacheService.getList<int>('myBox', 'items');

// Счетчики
await cacheService.increment('myBox', 'counter');
await cacheService.decrement('myBox', 'counter');
```

## 🎨 Продвинутые утилиты

### 1. ColorUtilsAdvanced 🎨
**Расширенные утилиты для работы с цветами**

**Файл:** `lib/core/utils/color_utils_advanced.dart`

**Методы:**
- `blendColors()` - Смешать два цвета
- `lighten()` - Осветлить цвет
- `darken()` - Затемнить цвет
- `saturate()` - Изменить насыщенность
- `withOpacity()` - Изменить прозрачность
- `getContrastColor()` - Получить контрастный цвет
- `isLight()` / `isDark()` - Проверки
- `toHex()` / `fromHex()` - Преобразование в hex
- `fromRgb()` / `fromHsl()` - Создание из компонентов
- `getRgb()` / `getHsl()` - Получение компонентов
- `createGradient()` - Создание градиента
- `random()` - Случайный цвет
- `fromName()` - Цвет из имени
- `invert()` - Инвертировать цвет
- `toMonochrome()` - Монохромная версия

**Использование:**
```dart
// Смешать цвета
final blended = ColorUtilsAdvanced.blendColors(Colors.red, Colors.blue, 0.5);

// Осветлить/затемнить
final light = ColorUtilsAdvanced.lighten(Colors.blue, 0.3);
final dark = ColorUtilsAdvanced.darken(Colors.blue, 0.3);

// Преобразование
final hex = ColorUtilsAdvanced.toHex(Colors.blue); // "#FF2196F3"
final color = ColorUtilsAdvanced.fromHex("#FF2196F3");

// Градиент
final gradient = ColorUtilsAdvanced.createGradient(Colors.red, Colors.blue, 10);
```

### 2. DateUtilsAdvanced 📅
**Расширенные утилиты для работы с датами**

**Файл:** `lib/core/utils/date_utils_advanced.dart`

**Методы:**
- `startOfDay()` / `endOfDay()` - Начало/конец дня
- `startOfWeek()` / `endOfWeek()` - Начало/конец недели
- `startOfMonth()` / `endOfMonth()` - Начало/конец месяца
- `startOfYear()` / `endOfYear()` - Начало/конец года
- `addDays()` / `subtractDays()` - Добавить/вычесть дни
- `addWeeks()` / `subtractWeeks()` - Добавить/вычесть недели
- `addMonths()` / `subtractMonths()` - Добавить/вычесть месяцы
- `addYears()` / `subtractYears()` - Добавить/вычесть годы
- `daysBetween()` / `weeksBetween()` - Разница
- `monthsBetween()` / `yearsBetween()` - Разница
- `isToday()` / `isYesterday()` / `isTomorrow()` - Проверки
- `isThisYear()` / `isThisMonth()` / `isThisWeek()` - Проверки
- `getDatesInRange()` - Список дат в диапазоне
- `getWeekDays()` / `getMonthDays()` - Списки дней
- `format()` / `formatTime()` / `formatDateTime()` - Форматирование
- `parse()` - Парсинг
- `getWeekdayName()` / `getMonthName()` - Названия
- `getRelativeTime()` - Относительное время

**Использование:**
```dart
// Периоды
final dayStart = DateUtilsAdvanced.startOfDay(DateTime.now());
final weekStart = DateUtilsAdvanced.startOfWeek(DateTime.now());
final monthStart = DateUtilsAdvanced.startOfMonth(DateTime.now());

// Операции
final nextWeek = DateUtilsAdvanced.addWeeks(DateTime.now(), 1);
final lastMonth = DateUtilsAdvanced.subtractMonths(DateTime.now(), 1);

// Разница
final days = DateUtilsAdvanced.daysBetween(date1, date2);
final months = DateUtilsAdvanced.monthsBetween(date1, date2);

// Проверки
final isToday = DateUtilsAdvanced.isToday(date);
final isThisWeek = DateUtilsAdvanced.isThisWeek(date);

// Форматирование
final formatted = DateUtilsAdvanced.format(DateTime.now(), 'yyyy-MM-dd');
final relative = DateUtilsAdvanced.getRelativeTime(date); // "2 hours ago"
```

## 📊 Статистика

- **Продвинутых сервисов**: 2
- **Продвинутых утилит**: 2
- **Методов**: 60+
- **Строк кода**: 1,200+

## ✅ Заключение

Все продвинутые сервисы и утилиты готовы к использованию и значительно расширяют функциональность приложения.

