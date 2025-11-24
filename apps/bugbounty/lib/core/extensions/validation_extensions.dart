import '../utils/validation_chain.dart';
import '../utils/validators.dart';

/// Расширения для валидации
extension ValidationExtensions on String? {
  /// Валидировать с цепочкой
  String? validate(ValidationChain chain) {
    return chain.validate(this);
  }

  /// Создать цепочку валидации
  ValidationChain get validateChain => ValidationChain.create();

  /// Проверить на обязательность
  String? validateRequired({String? fieldName}) {
    return Validators.required(this, fieldName: fieldName);
  }

  /// Проверить email
  String? validateEmail() {
    return Validators.email(this);
  }

  /// Проверить пароль
  String? validatePassword() {
    return Validators.password(this);
  }

  /// Проверить минимальную длину
  String? validateMinLength(int min, {String? fieldName}) {
    return Validators.minLength(this, min, fieldName: fieldName);
  }

  /// Проверить максимальную длину
  String? validateMaxLength(int max, {String? fieldName}) {
    return Validators.maxLength(this, max, fieldName: fieldName);
  }
}

