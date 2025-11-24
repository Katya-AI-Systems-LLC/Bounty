import '../utils/validators.dart';

/// Mixin для валидации
mixin ValidatableMixin {
  /// Валидировать объект
  Map<String, String?> validate();

  /// Проверить, валиден ли объект
  bool get isValid {
    final errors = validate();
    return errors.isEmpty;
  }

  /// Получить ошибки валидации
  Map<String, String?> get validationErrors => validate();
}

/// Расширение для валидации полей
extension ValidatableMixinExtensions on ValidatableMixin {
  /// Валидировать поле
  String? validateField(String? value, String? Function(String?)? validator) {
    return validator?.call(value);
  }

  /// Валидировать обязательное поле
  String? validateRequired(String? value, {String? fieldName}) {
    return Validators.required(value, fieldName: fieldName);
  }

  /// Валидировать email
  String? validateEmail(String? value) {
    return Validators.email(value);
  }

  /// Валидировать пароль
  String? validatePassword(String? value) {
    return Validators.password(value);
  }
}

