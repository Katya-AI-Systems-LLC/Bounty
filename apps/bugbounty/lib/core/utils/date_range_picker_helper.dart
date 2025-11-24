import 'package:flutter/material.dart';

class DateRangePickerHelper {
  /// Показать диалог выбора диапазона дат
  static Future<DateTimeRange?> showDateRangePickerDialog(
    BuildContext context, {
    DateTimeRange? initialDateRange,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    return await showDateRangePicker(
      context: context,
      firstDate: firstDate ?? DateTime.now().subtract(const Duration(days: 365)),
      lastDate: lastDate ?? DateTime.now(),
      initialDateRange: initialDateRange,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor,
              onPrimary: Colors.white,
              surface: Theme.of(context).cardColor,
              onSurface: Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
  }

  /// Получить предустановленные диапазоны
  static List<DateRangePreset> getPresets() {
    final now = DateTime.now();
    return [
      DateRangePreset(
        label: 'Today',
        range: DateTimeRange(
          start: DateTime(now.year, now.month, now.day),
          end: now,
        ),
      ),
      DateRangePreset(
        label: 'Last 7 days',
        range: DateTimeRange(
          start: now.subtract(const Duration(days: 7)),
          end: now,
        ),
      ),
      DateRangePreset(
        label: 'Last 30 days',
        range: DateTimeRange(
          start: now.subtract(const Duration(days: 30)),
          end: now,
        ),
      ),
      DateRangePreset(
        label: 'Last 90 days',
        range: DateTimeRange(
          start: now.subtract(const Duration(days: 90)),
          end: now,
        ),
      ),
      DateRangePreset(
        label: 'This month',
        range: DateTimeRange(
          start: DateTime(now.year, now.month, 1),
          end: now,
        ),
      ),
      DateRangePreset(
        label: 'Last month',
        range: DateTimeRange(
          start: DateTime(now.year, now.month - 1, 1),
          end: DateTime(now.year, now.month, 0),
        ),
      ),
      DateRangePreset(
        label: 'This year',
        range: DateTimeRange(
          start: DateTime(now.year, 1, 1),
          end: now,
        ),
      ),
    ];
  }

  /// Форматировать диапазон дат
  static String formatDateRange(DateTimeRange range) {
    return '${_formatDate(range.start)} - ${_formatDate(range.end)}';
  }

  static String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}

class DateRangePreset {
  final String label;
  final DateTimeRange range;

  DateRangePreset({
    required this.label,
    required this.range,
  });
}

