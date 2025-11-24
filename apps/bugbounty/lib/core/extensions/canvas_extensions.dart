import 'package:flutter/material.dart';
import 'dart:ui' as ui;

/// Расширения для Canvas
extension CanvasExtensions on Canvas {
  /// Нарисовать окружность
  void drawCircle(Offset center, double radius, Paint paint) {
    drawCircle(center, radius, paint);
  }

  /// Нарисовать прямоугольник
  void drawRect(Rect rect, Paint paint) {
    drawRect(rect, paint);
  }

  /// Нарисовать закругленный прямоугольник
  void drawRRect(RRect rrect, Paint paint) {
    drawRRect(rrect, paint);
  }

  /// Нарисовать путь
  void drawPath(Path path, Paint paint) {
    drawPath(path, paint);
  }

  /// Нарисовать линию
  void drawLine(Offset p1, Offset p2, Paint paint) {
    drawLine(p1, p2, paint);
  }

  /// Нарисовать изображение
  void drawImage(ui.Image image, Offset offset, Paint paint) {
    drawImage(image, offset, paint);
  }

  /// Нарисовать изображение с прямоугольником
  void drawImageRect(
    ui.Image image,
    Rect src,
    Rect dst,
    Paint paint,
  ) {
    drawImageRect(image, src, dst, paint);
  }
}

