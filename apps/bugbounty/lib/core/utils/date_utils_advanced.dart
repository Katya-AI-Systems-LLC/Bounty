import 'package:intl/intl.dart';

/// Расширенные утилиты для работы с датами
class DateUtilsAdvanced {
  /// Получить начало дня
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// Получить конец дня
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }

  /// Получить начало недели (понедельник)
  static DateTime startOfWeek(DateTime date) {
    final weekday = date.weekday;
    return date.subtract(Duration(days: weekday - 1));
  }

  /// Получить конец недели (воскресенье)
  static DateTime endOfWeek(DateTime date) {
    final weekday = date.weekday;
    return date.add(Duration(days: 7 - weekday));
  }

  /// Получить начало месяца
  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  /// Получить конец месяца
  static DateTime endOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0, 23, 59, 59, 999);
  }

  /// Получить начало года
  static DateTime startOfYear(DateTime date) {
    return DateTime(date.year, 1, 1);
  }

  /// Получить конец года
  static DateTime endOfYear(DateTime date) {
    return DateTime(date.year, 12, 31, 23, 59, 59, 999);
  }

  /// Добавить дни
  static DateTime addDays(DateTime date, int days) {
    return date.add(Duration(days: days));
  }

  /// Вычесть дни
  static DateTime subtractDays(DateTime date, int days) {
    return date.subtract(Duration(days: days));
  }

  /// Добавить недели
  static DateTime addWeeks(DateTime date, int weeks) {
    return date.add(Duration(days: weeks * 7));
  }

  /// Вычесть недели
  static DateTime subtractWeeks(DateTime date, int weeks) {
    return date.subtract(Duration(days: weeks * 7));
  }

  /// Добавить месяцы
  static DateTime addMonths(DateTime date, int months) {
    return DateTime(date.year, date.month + months, date.day);
  }

  /// Вычесть месяцы
  static DateTime subtractMonths(DateTime date, int months) {
    return DateTime(date.year, date.month - months, date.day);
  }

  /// Добавить годы
  static DateTime addYears(DateTime date, int years) {
    return DateTime(date.year + years, date.month, date.day);
  }

  /// Вычесть годы
  static DateTime subtractYears(DateTime date, int years) {
    return DateTime(date.year - years, date.month, date.day);
  }

  /// Разница в днях
  static int daysBetween(DateTime start, DateTime end) {
    return end.difference(start).inDays;
  }

  /// Разница в неделях
  static int weeksBetween(DateTime start, DateTime end) {
    return daysBetween(start, end) ~/ 7;
  }

  /// Разница в месяцах
  static int monthsBetween(DateTime start, DateTime end) {
    return (end.year - start.year) * 12 + (end.month - start.month);
  }

  /// Разница в годах
  static int yearsBetween(DateTime start, DateTime end) {
    return end.year - start.year;
  }

  /// Проверка, является ли дата сегодняшней
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  /// Проверка, является ли дата вчерашней
  static bool isYesterday(DateTime date) {
    return isToday(date.add(const Duration(days: 1)));
  }

  /// Проверка, является ли дата завтрашней
  static bool isTomorrow(DateTime date) {
    return isToday(date.subtract(const Duration(days: 1)));
  }

  /// Проверка, находится ли дата в этом году
  static bool isThisYear(DateTime date) {
    return date.year == DateTime.now().year;
  }

  /// Проверка, находится ли дата в этом месяце
  static bool isThisMonth(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month;
  }

  /// Проверка, находится ли дата на этой неделе
  static bool isThisWeek(DateTime date) {
    final now = DateTime.now();
    final weekStart = startOfWeek(now);
    final weekEnd = endOfWeek(now);
    return date.isAfter(weekStart.subtract(const Duration(days: 1))) &&
        date.isBefore(weekEnd.add(const Duration(days: 1)));
  }

  /// Получить список дат в диапазоне
  static List<DateTime> getDatesInRange(DateTime start, DateTime end) {
    final dates = <DateTime>[];
    var current = start;
    while (current.isBefore(end) || current.isAtSameMomentAs(end)) {
      dates.add(current);
      current = current.add(const Duration(days: 1));
    }
    return dates;
  }

  /// Получить список дней недели
  static List<DateTime> getWeekDays(DateTime date) {
    final weekStart = startOfWeek(date);
    return List.generate(7, (index) => weekStart.add(Duration(days: index)));
  }

  /// Получить список дней месяца
  static List<DateTime> getMonthDays(DateTime date) {
    final monthStart = startOfMonth(date);
    final monthEnd = endOfMonth(date);
    return getDatesInRange(monthStart, monthEnd);
  }

  /// Форматирование даты
  static String format(DateTime date, String pattern) {
    return DateFormat(pattern).format(date);
  }

  /// Форматирование времени
  static String formatTime(DateTime date, {String pattern = 'HH:mm'}) {
    return DateFormat(pattern).format(date);
  }

  /// Форматирование даты и времени
  static String formatDateTime(DateTime date, {String pattern = 'yyyy-MM-dd HH:mm'}) {
    return DateFormat(pattern).format(date);
  }

  /// Парсинг даты из строки
  static DateTime? parse(String dateString, String pattern) {
    try {
      return DateFormat(pattern).parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Получить название дня недели
  static String getWeekdayName(DateTime date, {bool short = false}) {
    return DateFormat(short ? 'EEE' : 'EEEE').format(date);
  }

  /// Получить название месяца
  static String getMonthName(DateTime date, {bool short = false}) {
    return DateFormat(short ? 'MMM' : 'MMMM').format(date);
  }

  /// Получить относительное время (например, "2 часа назад")
  static String getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else {
      return 'Just now';
    }
  }
}

