import 'package:flutter/material.dart';

/// Расширения для BoxShadow
extension BoxShadowExtensions on BoxShadow {
  /// Создать копию с изменениями
  BoxShadow copyWith({
    Color? color,
    Offset? offset,
    double? blurRadius,
    double? spreadRadius,
  }) {
    return BoxShadow(
      color: color ?? this.color,
      offset: offset ?? this.offset,
      blurRadius: blurRadius ?? this.blurRadius,
      spreadRadius: spreadRadius ?? this.spreadRadius,
    );
  }

  /// Изменить цвет
  BoxShadow withColor(Color color) => copyWith(color: color);

  /// Изменить смещение
  BoxShadow withOffset(Offset offset) => copyWith(offset: offset);

  /// Изменить радиус размытия
  BoxShadow withBlurRadius(double radius) => copyWith(blurRadius: radius);

  /// Изменить радиус распространения
  BoxShadow withSpreadRadius(double radius) => copyWith(spreadRadius: radius);
}

/// Расширения для Shadow
extension ShadowExtensions on Shadow {
  /// Создать копию с изменениями
  Shadow copyWith({
    Color? color,
    Offset? offset,
    double? blurRadius,
  }) {
    return Shadow(
      color: color ?? this.color,
      offset: offset ?? this.offset,
      blurRadius: blurRadius ?? this.blurRadius,
    );
  }

  /// Изменить цвет
  Shadow withColor(Color color) => copyWith(color: color);

  /// Изменить смещение
  Shadow withOffset(Offset offset) => copyWith(offset: offset);

  /// Изменить радиус размытия
  Shadow withBlurRadius(double radius) => copyWith(blurRadius: radius);
}

