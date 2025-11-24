/// Хелпер для форматирования различных типов данных
class FormatHelper {
  /// Форматирование размера файла
  static String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
  }

  /// Форматирование числа с разделителями
  static String formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }

  /// Форматирование процентов
  static String formatPercentage(double value, {int decimals = 1}) {
    return '${(value * 100).toStringAsFixed(decimals)}%';
  }

  /// Форматирование валюты
  static String formatCurrency(double amount, {String symbol = '\$'}) {
    return '$symbol${amount.toStringAsFixed(2)}';
  }

  /// Форматирование длительности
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

  /// Форматирование телефона
  static String formatPhone(String phone) {
    final cleaned = phone.replaceAll(RegExp(r'[^\d]'), '');
    if (cleaned.length == 10) {
      return '(${cleaned.substring(0, 3)}) ${cleaned.substring(3, 6)}-${cleaned.substring(6)}';
    }
    return phone;
  }

  /// Форматирование email (скрытие части)
  static String formatEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;

    final username = parts[0];
    final domain = parts[1];

    if (username.length <= 3) {
      return email;
    }

    final visible = username.substring(0, 3);
    final hidden = '*' * (username.length - 3);
    return '$visible$hidden@$domain';
  }

  /// Форматирование URL
  static String formatUrl(String url) {
    return url.replaceAll(RegExp(r'^https?://'), '').replaceAll(RegExp(r'/$'), '');
  }

  /// Форматирование IP адреса
  static String formatIpAddress(String ip) {
    return ip;
  }

  /// Форматирование MAC адреса
  static String formatMacAddress(String mac) {
    final cleaned = mac.replaceAll(RegExp(r'[^0-9A-Fa-f]'), '');
    if (cleaned.length == 12) {
      return cleaned.replaceAllMapped(
        RegExp(r'.{2}'),
        (match) => '${match.group(0)}:',
      ).substring(0, 17);
    }
    return mac;
  }

  /// Обрезка текста
  static String truncate(String text, {int maxLength = 50, String suffix = '...'}) {
    if (text.length <= maxLength) {
      return text;
    }
    return '${text.substring(0, maxLength)}$suffix';
  }

  /// Форматирование имени файла
  static String formatFileName(String fileName, {int maxLength = 30}) {
    if (fileName.length <= maxLength) {
      return fileName;
    }

    final extension = fileName.split('.').last;
    final nameWithoutExt = fileName.substring(0, fileName.length - extension.length - 1);
    final maxNameLength = maxLength - extension.length - 4; // для "..."

    if (nameWithoutExt.length <= maxNameLength) {
      return fileName;
    }

    return '${nameWithoutExt.substring(0, maxNameLength)}...$extension';
  }

  /// Форматирование версии
  static String formatVersion(String version) {
    return 'v$version';
  }

  /// Форматирование хеша (первые и последние символы)
  static String formatHash(String hash, {int visibleChars = 8}) {
    if (hash.length <= visibleChars * 2) {
      return hash;
    }
    return '${hash.substring(0, visibleChars)}...${hash.substring(hash.length - visibleChars)}';
  }
}
