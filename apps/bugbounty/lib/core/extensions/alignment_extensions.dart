import 'package:flutter/material.dart';

/// Расширения для Alignment
extension AlignmentExtensions on Alignment {
  /// Получить смещение для размера
  Offset getOffsetForSize(Size size) {
    return Offset(
      (x + 1) / 2 * size.width,
      (y + 1) / 2 * size.height,
    );
  }

  /// Создать из смещения
  static Alignment fromOffset(Offset offset, Size size) {
    return Alignment(
      (offset.dx / size.width) * 2 - 1,
      (offset.dy / size.height) * 2 - 1,
    );
  }
}

