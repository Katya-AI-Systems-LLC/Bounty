import '../utils/date_utils.dart';
import '../utils/date_formatter.dart';

/// Расширения для DateTime
extension DateTimeExtensions on DateTime {
  /// Проверить, является ли дата сегодняшней
  bool get isToday => DateUtils.isToday(this);

  /// Проверить, является ли дата вчерашней
  bool get isYesterday => DateUtils.isYesterday(this);

  /// Проверить, является ли дата завтрашней
  bool get isTomorrow => DateUtils.isTomorrow(this);

  /// Проверить, находится ли дата в текущей неделе
  bool get isThisWeek => DateUtils.isThisWeek(this);

  /// Проверить, находится ли дата в текущем месяце
  bool get isThisMonth => DateUtils.isThisMonth(this);

  /// Проверить, находится ли дата в текущем году
  bool get isThisYear => DateUtils.isThisYear(this);

  /// Получить начало дня
  DateTime get startOfDay => DateUtils.startOfDay(this);

  /// Получить конец дня
  DateTime get endOfDay => DateUtils.endOfDay(this);

  /// Получить начало недели
  DateTime get startOfWeek => DateUtils.startOfWeek(this);

  /// Получить конец недели
  DateTime get endOfWeek => DateUtils.endOfWeek(this);

  /// Получить начало месяца
  DateTime get startOfMonth => DateUtils.startOfMonth(this);

  /// Получить конец месяца
  DateTime get endOfMonth => DateUtils.endOfMonth(this);

  /// Получить начало года
  DateTime get startOfYear => DateUtils.startOfYear(this);

  /// Получить конец года
  DateTime get endOfYear => DateUtils.endOfYear(this);

  /// Получить разницу в днях
  int daysDifference(DateTime other) => DateUtils.daysDifference(this, other);

  /// Получить разницу в часах
  int hoursDifference(DateTime other) => DateUtils.hoursDifference(this, other);

  /// Получить разницу в минутах
  int minutesDifference(DateTime other) => DateUtils.minutesDifference(this, other);

  /// Добавить рабочие дни
  DateTime addBusinessDays(int days) => DateUtils.addBusinessDays(this, days);

  /// Проверить, является ли день выходным
  bool get isWeekend => DateUtils.isWeekend(this);

  /// Получить возраст в годах
  int get age => DateUtils.getAge(this);

  /// Форматировать в относительное время
  String get relativeTime => DateUtils.toRelativeTime(this);

  /// Форматировать дату
  String format(String pattern) => DateFormatter.format(this, pattern);

  /// Форматировать как дату
  String get formattedDate => format('yyyy-MM-dd');

  /// Форматировать как время
  String get formattedTime => format('HH:mm');

  /// Форматировать как дату и время
  String get formattedDateTime => format('yyyy-MM-dd HH:mm');
}
