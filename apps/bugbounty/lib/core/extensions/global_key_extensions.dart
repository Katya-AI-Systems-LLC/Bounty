import 'package:flutter/material.dart';

/// Расширения для GlobalKey
extension GlobalKeyExtensions<T extends State<StatefulWidget>> on GlobalKey<T> {
  /// Получить состояние
  T? get state => currentState;

  /// Получить контекст
  BuildContext? get context => currentContext;

  /// Проверить, инициализирован ли
  bool get isInitialized => currentState != null;

  /// Вызвать setState
  void setState(VoidCallback fn) {
    currentState?.setState(fn);
  }
}

