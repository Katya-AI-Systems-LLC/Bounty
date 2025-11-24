import 'package:flutter/material.dart';

/// Расширения для BoxConstraints
extension BoxConstraintsExtensions on BoxConstraints {
  /// Получить размер
  Size get size => Size(maxWidth, maxHeight);

  /// Проверить, является ли неограниченным
  bool get isUnconstrained => maxWidth == double.infinity && maxHeight == double.infinity;

  /// Проверить, является ли ограниченным
  bool get isConstrained => !isUnconstrained;

  /// Расширить
  BoxConstraints expand(double delta) {
    return BoxConstraints(
      minWidth: (minWidth - delta).clamp(0, double.infinity),
      maxWidth: maxWidth == double.infinity ? double.infinity : maxWidth + delta,
      minHeight: (minHeight - delta).clamp(0, double.infinity),
      maxHeight: maxHeight == double.infinity ? double.infinity : maxHeight + delta,
    );
  }

  /// Уменьшить
  BoxConstraints shrink(double delta) {
    return expand(-delta);
  }
}

