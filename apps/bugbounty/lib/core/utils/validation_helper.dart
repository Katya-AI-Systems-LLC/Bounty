/// Хелпер для валидации различных типов данных
class ValidationHelper {
  /// Валидация email
  static bool isValidEmail(String email) {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(email);
  }

  /// Валидация URL
  static bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  /// Валидация IP адреса
  static bool isValidIpAddress(String ip) {
    final parts = ip.split('.');
    if (parts.length != 4) return false;

    for (final part in parts) {
      final num = int.tryParse(part);
      if (num == null || num < 0 || num > 255) {
        return false;
      }
    }
    return true;
  }

  /// Валидация MAC адреса
  static bool isValidMacAddress(String mac) {
    return RegExp(
      r'^([0-9A-Fa-f]{2}[:-]){5}([0-9A-Fa-f]{2})$',
    ).hasMatch(mac);
  }

  /// Валидация телефона
  static bool isValidPhone(String phone) {
    final cleaned = phone.replaceAll(RegExp(r'[^\d]'), '');
    return cleaned.length >= 10 && cleaned.length <= 15;
  }

  /// Валидация пароля (минимум 8 символов, буквы и цифры)
  static bool isValidPassword(String password) {
    if (password.length < 8) return false;
    if (!RegExp(r'[A-Za-z]').hasMatch(password)) return false;
    if (!RegExp(r'[0-9]').hasMatch(password)) return false;
    return true;
  }

  /// Валидация сильного пароля (минимум 8 символов, буквы, цифры, спецсимволы)
  static bool isStrongPassword(String password) {
    if (password.length < 8) return false;
    if (!RegExp(r'[A-Z]').hasMatch(password)) return false;
    if (!RegExp(r'[a-z]').hasMatch(password)) return false;
    if (!RegExp(r'[0-9]').hasMatch(password)) return false;
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) return false;
    return true;
  }

  /// Валидация домена
  static bool isValidDomain(String domain) {
    return RegExp(
      r'^([a-zA-Z0-9]([a-zA-Z0-9\-]{0,61}[a-zA-Z0-9])?\.)+[a-zA-Z]{2,}$',
    ).hasMatch(domain);
  }

  /// Валидация поддомена
  static bool isValidSubdomain(String subdomain) {
    return RegExp(r'^[a-zA-Z0-9]([a-zA-Z0-9\-]{0,61}[a-zA-Z0-9])?$').hasMatch(subdomain);
  }

  /// Валидация порта
  static bool isValidPort(int port) {
    return port > 0 && port <= 65535;
  }

  /// Валидация версии (semver)
  static bool isValidVersion(String version) {
    return RegExp(
      r'^\d+\.\d+\.\d+(-[a-zA-Z0-9]+)?(\+[a-zA-Z0-9]+)?$',
    ).hasMatch(version);
  }

  /// Валидация UUID
  static bool isValidUuid(String uuid) {
    return RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
      caseSensitive: false,
    ).hasMatch(uuid);
  }

  /// Валидация хеша (MD5, SHA1, SHA256)
  static bool isValidHash(String hash) {
    final length = hash.length;
    return (length == 32 || length == 40 || length == 64) &&
        RegExp(r'^[0-9a-f]+$', caseSensitive: false).hasMatch(hash);
  }

  /// Валидация кода (например, API ключ)
  static bool isValidCode(String code, {int minLength = 8, int maxLength = 128}) {
    return code.length >= minLength && code.length <= maxLength;
  }

  /// Валидация непустой строки
  static bool isNotEmpty(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  /// Валидация минимальной длины
  static bool hasMinLength(String value, int minLength) {
    return value.length >= minLength;
  }

  /// Валидация максимальной длины
  static bool hasMaxLength(String value, int maxLength) {
    return value.length <= maxLength;
  }

  /// Валидация диапазона длины
  static bool hasLengthRange(String value, int minLength, int maxLength) {
    return value.length >= minLength && value.length <= maxLength;
  }

  /// Валидация числа в диапазоне
  static bool isInRange(num value, num min, num max) {
    return value >= min && value <= max;
  }

  /// Валидация положительного числа
  static bool isPositive(num value) {
    return value > 0;
  }

  /// Валидация неотрицательного числа
  static bool isNonNegative(num value) {
    return value >= 0;
  }
}
