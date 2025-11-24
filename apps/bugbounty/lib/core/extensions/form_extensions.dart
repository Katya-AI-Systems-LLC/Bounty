import 'package:flutter/material.dart';

/// Расширения для Form
extension FormExtensions on FormState {
  /// Валидировать все поля
  bool validateAll() {
    return validate();
  }

  /// Сохранить все поля
  void saveAll() {
    save();
  }

  /// Сбросить все поля
  void resetAll() {
    reset();
  }

  /// Проверить, валидна ли форма
  bool get isValid => validate();
}

