/// Правила валидации для различных типов данных
class ValidationRules {
  /// Валидация email
  static final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  /// Валидация URL
  static final RegExp urlRegex = RegExp(
    r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
  );

  /// Валидация домена
  static final RegExp domainRegex = RegExp(
    r'^([a-z0-9]+(-[a-z0-9]+)*\.)+[a-z]{2,}$',
  );

  /// Валидация IP адреса
  static final RegExp ipRegex = RegExp(
    r'^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$',
  );

  /// Валидация телефона
  static final RegExp phoneRegex = RegExp(r'^\+?[1-9]\d{1,14}$');

  /// Валидация пароля (минимум 8 символов, буквы и цифры)
  static final RegExp passwordRegex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*#?&]{8,}$');

  /// Валидация username (3-20 символов, буквы, цифры, подчеркивания)
  static final RegExp usernameRegex = RegExp(r'^[a-zA-Z0-9_]{3,20}$');

  /// Проверить email
  static bool isValidEmail(String email) {
    return emailRegex.hasMatch(email);
  }

  /// Проверить URL
  static bool isValidUrl(String url) {
    return urlRegex.hasMatch(url);
  }

  /// Проверить домен
  static bool isValidDomain(String domain) {
    return domainRegex.hasMatch(domain);
  }

  /// Проверить IP адрес
  static bool isValidIpAddress(String ip) {
    return ipRegex.hasMatch(ip);
  }

  /// Проверить телефон
  static bool isValidPhone(String phone) {
    return phoneRegex.hasMatch(phone);
  }

  /// Проверить пароль
  static bool isValidPassword(String password) {
    return passwordRegex.hasMatch(password);
  }

  /// Проверить username
  static bool isValidUsername(String username) {
    return usernameRegex.hasMatch(username);
  }

  /// Получить сообщение об ошибке валидации пароля
  static String? getPasswordErrorMessage(String password) {
    if (password.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!password.contains(RegExp(r'[A-Za-z]'))) {
      return 'Password must contain at least one letter';
    }
    if (!password.contains(RegExp(r'\d'))) {
      return 'Password must contain at least one number';
    }
    return null;
  }
}

