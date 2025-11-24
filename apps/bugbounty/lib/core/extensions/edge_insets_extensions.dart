import 'package:flutter/material.dart';

/// Расширения для EdgeInsets
extension EdgeInsetsExtensions on EdgeInsets {
  /// Умножить на число
  EdgeInsets operator *(double factor) {
    return EdgeInsets.fromLTRB(
      left * factor,
      top * factor,
      right * factor,
      bottom * factor,
    );
  }

  /// Разделить на число
  EdgeInsets operator /(double factor) {
    return EdgeInsets.fromLTRB(
      left / factor,
      top / factor,
      right / factor,
      bottom / factor,
    );
  }

  /// Добавить отступы
  EdgeInsets operator +(EdgeInsets other) {
    return EdgeInsets.fromLTRB(
      left + other.left,
      top + other.top,
      right + other.right,
      bottom + other.bottom,
    );
  }

  /// Вычесть отступы
  EdgeInsets operator -(EdgeInsets other) {
    return EdgeInsets.fromLTRB(
      left - other.left,
      top - other.top,
      right - other.right,
      bottom - other.bottom,
    );
  }

  /// Получить горизонтальные отступы
  double get horizontal => left + right;

  /// Получить вертикальные отступы
  double get vertical => top + bottom;

  /// Получить все отступы
  double get total => horizontal + vertical;
}

