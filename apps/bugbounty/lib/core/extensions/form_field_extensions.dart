import 'package:flutter/material.dart';

/// Расширения для FormField
extension FormFieldExtensions<T> on FormFieldState<T> {
  /// Валидировать поле
  bool validateField() {
    return validate();
  }

  /// Сбросить поле
  void resetField() {
    reset();
  }

  /// Сохранить значение
  void saveField() {
    save();
  }

  /// Установить значение
  void setValue(T? value) {
    didChange(value);
  }

  /// Получить значение
  T? get value => this.value;

  /// Проверить, валидно ли поле
  bool get isValid => validate();

  /// Проверить, изменено ли поле
  bool get isDirty => hasError || value != null;
}

