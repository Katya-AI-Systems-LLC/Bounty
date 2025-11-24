/// Цепочка валидации
class ValidationChain {
  final List<String Function(String?)> _validators = [];

  /// Добавить валидатор
  ValidationChain add(String? Function(String?) validator) {
    _validators.add(validator);
    return this;
  }

  /// Выполнить валидацию
  String? validate(String? value) {
    for (final validator in _validators) {
      final error = validator(value);
      if (error != null) {
        return error;
      }
    }
    return null;
  }

  /// Создать цепочку валидации
  static ValidationChain create() {
    return ValidationChain();
  }
}

/// Расширения для ValidationChain
extension ValidationChainExtensions on ValidationChain {
  /// Добавить проверку на обязательность
  ValidationChain required({String? fieldName}) {
    return add((value) {
      if (value == null || value.isEmpty) {
        return '${fieldName ?? 'This field'} is required';
      }
      return null;
    });
  }

  /// Добавить проверку минимальной длины
  ValidationChain minLength(int min, {String? fieldName}) {
    return add((value) {
      if (value != null && value.length < min) {
        return '${fieldName ?? 'This field'} must be at least $min characters';
      }
      return null;
    });
  }

  /// Добавить проверку максимальной длины
  ValidationChain maxLength(int max, {String? fieldName}) {
    return add((value) {
      if (value != null && value.length > max) {
        return '${fieldName ?? 'This field'} must be at most $max characters';
      }
      return null;
    });
  }

  /// Добавить проверку email
  ValidationChain email() {
    return add((value) {
      if (value != null && value.isNotEmpty) {
        final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
        if (!emailRegex.hasMatch(value)) {
          return 'Please enter a valid email';
        }
      }
      return null;
    });
  }

  /// Добавить проверку URL
  ValidationChain url() {
    return add((value) {
      if (value != null && value.isNotEmpty) {
        try {
          Uri.parse(value);
        } catch (e) {
          return 'Please enter a valid URL';
        }
      }
      return null;
    });
  }
}

