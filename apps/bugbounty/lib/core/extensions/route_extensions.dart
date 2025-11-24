import 'package:flutter/material.dart';

/// Расширения для Route
extension RouteExtensions on Route {
  /// Получить аргументы
  T? getArguments<T>() {
    return settings.arguments as T?;
  }

  /// Получить имя
  String? get routeName => settings.name;

  /// Проверить, является ли текущим маршрутом
  bool isCurrentRoute(BuildContext context) {
    return ModalRoute.of(context) == this;
  }
}

