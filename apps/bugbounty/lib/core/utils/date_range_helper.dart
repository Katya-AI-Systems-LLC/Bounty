import 'package:flutter/material.dart';

/// Помощник для работы с диапазонами дат
class DateRangeHelper {
  /// Получить диапазон дат для сегодня
  static DateTimeRange today() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 1)).subtract(const Duration(seconds: 1));
    return DateTimeRange(start: start, end: end);
  }

  /// Получить диапазон дат для вчера
  static DateTimeRange yesterday() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 1));
    final end = start.add(const Duration(days: 1)).subtract(const Duration(seconds: 1));
    return DateTimeRange(start: start, end: end);
  }

  /// Получить диапазон дат для этой недели
  static DateTimeRange thisWeek() {
    final now = DateTime.now();
    final weekday = now.weekday;
    final start = DateTime(now.year, now.month, now.day).subtract(Duration(days: weekday - 1));
    final end = start.add(const Duration(days: 7)).subtract(const Duration(seconds: 1));
    return DateTimeRange(start: start, end: end);
  }

  /// Получить диапазон дат для прошлой недели
  static DateTimeRange lastWeek() {
    final now = DateTime.now();
    final weekday = now.weekday;
    final start = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: weekday - 1 + 7));
    final end = start.add(const Duration(days: 7)).subtract(const Duration(seconds: 1));
    return DateTimeRange(start: start, end: end);
  }

  /// Получить диапазон дат для этого месяца
  static DateTimeRange thisMonth() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, 1);
    final end = DateTime(now.year, now.month + 1, 1).subtract(const Duration(seconds: 1));
    return DateTimeRange(start: start, end: end);
  }

  /// Получить диапазон дат для прошлого месяца
  static DateTimeRange lastMonth() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month - 1, 1);
    final end = DateTime(now.year, now.month, 1).subtract(const Duration(seconds: 1));
    return DateTimeRange(start: start, end: end);
  }

  /// Получить диапазон дат для этого года
  static DateTimeRange thisYear() {
    final now = DateTime.now();
    final start = DateTime(now.year, 1, 1);
    final end = DateTime(now.year + 1, 1, 1).subtract(const Duration(seconds: 1));
    return DateTimeRange(start: start, end: end);
  }

  /// Получить диапазон дат для прошлого года
  static DateTimeRange lastYear() {
    final now = DateTime.now();
    final start = DateTime(now.year - 1, 1, 1);
    final end = DateTime(now.year, 1, 1).subtract(const Duration(seconds: 1));
    return DateTimeRange(start: start, end: end);
  }

  /// Получить диапазон дат за последние N дней
  static DateTimeRange lastDays(int days) {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day).subtract(Duration(days: days));
    final end = DateTime(now.year, now.month, now.day, 23, 59, 59);
    return DateTimeRange(start: start, end: end);
  }

  /// Получить диапазон дат за последние N месяцев
  static DateTimeRange lastMonths(int months) {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month - months, 1);
    final end = DateTime(now.year, now.month, now.day, 23, 59, 59);
    return DateTimeRange(start: start, end: end);
  }

  /// Проверить, находится ли дата в диапазоне
  static bool isInRange(DateTime date, DateTimeRange range) {
    return date.isAfter(range.start.subtract(const Duration(seconds: 1))) &&
        date.isBefore(range.end.add(const Duration(seconds: 1)));
  }

  /// Получить количество дней в диапазоне
  static int daysInRange(DateTimeRange range) {
    return range.end.difference(range.start).inDays + 1;
  }

  /// Получить список всех дат в диапазоне
  static List<DateTime> datesInRange(DateTimeRange range) {
    final dates = <DateTime>[];
    var current = DateTime(range.start.year, range.start.month, range.start.day);
    final end = DateTime(range.end.year, range.end.month, range.end.day);
    
    while (current.isBefore(end) || current.isAtSameMomentAs(end)) {
      dates.add(current);
      current = current.add(const Duration(days: 1));
    }
    
    return dates;
  }
}

