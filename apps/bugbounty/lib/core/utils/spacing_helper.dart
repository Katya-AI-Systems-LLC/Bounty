import 'package:flutter/material.dart';

/// Помощник для работы с отступами
class SpacingHelper {
  /// Стандартные отступы
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  /// Создать EdgeInsets с одинаковыми отступами
  static EdgeInsets all(double value) => EdgeInsets.all(value);

  /// Создать EdgeInsets с отступами по горизонтали
  static EdgeInsets horizontal(double value) => EdgeInsets.symmetric(horizontal: value);

  /// Создать EdgeInsets с отступами по вертикали
  static EdgeInsets vertical(double value) => EdgeInsets.symmetric(vertical: value);

  /// Создать EdgeInsets с отступами по осям
  static EdgeInsets symmetric({
    double? horizontal,
    double? vertical,
  }) {
    return EdgeInsets.symmetric(
      horizontal: horizontal ?? 0,
      vertical: vertical ?? 0,
    );
  }

  /// Создать EdgeInsets с разными отступами
  static EdgeInsets only({
    double? top,
    double? right,
    double? bottom,
    double? left,
  }) {
    return EdgeInsets.only(
      top: top ?? 0,
      right: right ?? 0,
      bottom: bottom ?? 0,
      left: left ?? 0,
    );
  }

  /// Создать EdgeInsets только сверху
  static EdgeInsets top(double value) => EdgeInsets.only(top: value);

  /// Создать EdgeInsets только справа
  static EdgeInsets right(double value) => EdgeInsets.only(right: value);

  /// Создать EdgeInsets только снизу
  static EdgeInsets bottom(double value) => EdgeInsets.only(bottom: value);

  /// Создать EdgeInsets только слева
  static EdgeInsets left(double value) => EdgeInsets.only(left: value);

  /// Стандартные отступы (xs)
  static EdgeInsets get xsAll => all(xs);
  static EdgeInsets get xsHorizontal => horizontal(xs);
  static EdgeInsets get xsVertical => vertical(xs);

  /// Стандартные отступы (sm)
  static EdgeInsets get smAll => all(sm);
  static EdgeInsets get smHorizontal => horizontal(sm);
  static EdgeInsets get smVertical => vertical(sm);

  /// Стандартные отступы (md)
  static EdgeInsets get mdAll => all(md);
  static EdgeInsets get mdHorizontal => horizontal(md);
  static EdgeInsets get mdVertical => vertical(md);

  /// Стандартные отступы (lg)
  static EdgeInsets get lgAll => all(lg);
  static EdgeInsets get lgHorizontal => horizontal(lg);
  static EdgeInsets get lgVertical => vertical(lg);

  /// Стандартные отступы (xl)
  static EdgeInsets get xlAll => all(xl);
  static EdgeInsets get xlHorizontal => horizontal(xl);
  static EdgeInsets get xlVertical => vertical(xl);

  /// Стандартные отступы (xxl)
  static EdgeInsets get xxlAll => all(xxl);
  static EdgeInsets get xxlHorizontal => horizontal(xxl);
  static EdgeInsets get xxlVertical => vertical(xxl);
}

