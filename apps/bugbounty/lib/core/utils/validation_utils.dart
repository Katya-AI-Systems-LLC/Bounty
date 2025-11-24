import 'validators.dart';

/// Расширенные утилиты валидации
class ValidationUtils {
  /// Валидировать форму с несколькими полями
  static Map<String, String?> validateForm(Map<String, String?> fields) {
    final errors = <String, String?>{};

    for (final entry in fields.entries) {
      final error = Validators.required(entry.value, fieldName: entry.key);
      if (error != null) {
        errors[entry.key] = error;
      }
    }

    return errors;
  }

  /// Валидировать пароль
  static String? validatePassword(String? password, {int minLength = 8}) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    }

    if (password.length < minLength) {
      return 'Password must be at least $minLength characters';
    }

    if (!password.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }

    if (!password.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }

    if (!password.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }

    return null;
  }

  /// Валидировать подтверждение пароля
  static String? validatePasswordConfirmation(
    String? password,
    String? confirmation,
  ) {
    if (confirmation == null || confirmation.isEmpty) {
      return 'Please confirm your password';
    }

    if (password != confirmation) {
      return 'Passwords do not match';
    }

    return null;
  }

  /// Валидировать URL с опциональным протоколом
  static String? validateUrlOptional(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Optional field
    }

    // Добавить https:// если нет протокола
    final url = value.startsWith('http://') || value.startsWith('https://')
        ? value
        : 'https://$value';

    return Validators.url(url);
  }

  /// Валидировать диапазон чисел
  static String? validateNumberRange(
    String? value,
    num min,
    num max, {
    String? fieldName,
  }) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }

    final number = num.tryParse(value);
    if (number == null) {
      return '${fieldName ?? 'This field'} must be a valid number';
    }

    if (number < min || number > max) {
      return '${fieldName ?? 'This field'} must be between $min and $max';
    }

    return null;
  }

  /// Валидировать список (минимум элементов)
  static String? validateListMinLength<T>(
    List<T>? list,
    int minLength, {
    String? fieldName,
  }) {
    if (list == null || list.isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }

    if (list.length < minLength) {
      return '${fieldName ?? 'This field'} must have at least $minLength items';
    }

    return null;
  }
}

