import 'package:intl/intl.dart';

/// Утилиты для форматирования
class FormatUtils {
  /// Форматировать число
  static String formatNumber(num number, {int decimals = 0}) {
    final formatter = NumberFormat('#,##0${decimals > 0 ? '.${'0' * decimals}' : ''}');
    return formatter.format(number);
  }

  /// Форматировать валюту
  static String formatCurrency(
    num amount, {
    String symbol = '\$',
    int decimals = 2,
    String? locale,
  }) {
    final formatter = NumberFormat.currency(
      symbol: symbol,
      decimalDigits: decimals,
      locale: locale,
    );
    return formatter.format(amount);
  }

  /// Форматировать процент
  static String formatPercent(num value, {int decimals = 1}) {
    final formatter = NumberFormat('#,##0.${'0' * decimals}%');
    return formatter.format(value / 100);
  }

  /// Форматировать дату
  static String formatDate(DateTime date, {String pattern = 'yyyy-MM-dd'}) {
    final formatter = DateFormat(pattern);
    return formatter.format(date);
  }

  /// Форматировать время
  static String formatTime(DateTime date, {String pattern = 'HH:mm'}) {
    final formatter = DateFormat(pattern);
    return formatter.format(date);
  }

  /// Форматировать дату и время
  static String formatDateTime(
    DateTime date, {
    String pattern = 'yyyy-MM-dd HH:mm',
  }) {
    final formatter = DateFormat(pattern);
    return formatter.format(date);
  }

  /// Форматировать размер файла
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  /// Форматировать длительность
  static String formatDuration(Duration duration) {
    if (duration.inDays > 0) {
      return '${duration.inDays}d ${duration.inHours.remainder(24)}h';
    } else if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes}m ${duration.inSeconds.remainder(60)}s';
    } else {
      return '${duration.inSeconds}s';
    }
  }

  /// Форматировать телефон
  static String formatPhone(String phone) {
    // Простое форматирование
    final cleaned = phone.replaceAll(RegExp(r'[^\d]'), '');
    if (cleaned.length == 10) {
      return '(${cleaned.substring(0, 3)}) ${cleaned.substring(3, 6)}-${cleaned.substring(6)}';
    }
    return phone;
  }

  /// Форматировать кредитную карту
  static String formatCreditCard(String card) {
    final cleaned = card.replaceAll(RegExp(r'[^\d]'), '');
    if (cleaned.length == 16) {
      return '${cleaned.substring(0, 4)} ${cleaned.substring(4, 8)} ${cleaned.substring(8, 12)} ${cleaned.substring(12)}';
    }
    return card;
  }
}

