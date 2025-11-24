import 'package:flutter/material.dart';

/// Расширения для Border
extension BorderExtensions on Border {
  /// Создать копию с изменениями
  Border copyWith({
    BorderSide? top,
    BorderSide? right,
    BorderSide? bottom,
    BorderSide? left,
  }) {
    return Border(
      top: top ?? this.top,
      right: right ?? this.right,
      bottom: bottom ?? this.bottom,
      left: left ?? this.left,
    );
  }

  /// Изменить все стороны
  Border withAllSides(BorderSide side) {
    return Border.fromBorderSide(side);
  }

  /// Изменить цвет всех сторон
  Border withColor(Color color) {
    return Border(
      top: top.copyWith(color: color),
      right: right.copyWith(color: color),
      bottom: bottom.copyWith(color: color),
      left: left.copyWith(color: color),
    );
  }

  /// Изменить ширину всех сторон
  Border withWidth(double width) {
    return Border(
      top: top.copyWith(width: width),
      right: right.copyWith(width: width),
      bottom: bottom.copyWith(width: width),
      left: left.copyWith(width: width),
    );
  }
}

/// Расширения для BorderSide
extension BorderSideExtensions on BorderSide {
  /// Создать копию с изменениями
  BorderSide copyWith({
    Color? color,
    double? width,
    BorderStyle? style,
  }) {
    return BorderSide(
      color: color ?? this.color,
      width: width ?? this.width,
      style: style ?? this.style,
    );
  }

  /// Изменить цвет
  BorderSide withColor(Color color) => copyWith(color: color);

  /// Изменить ширину
  BorderSide withWidth(double width) => copyWith(width: width);

  /// Изменить стиль
  BorderSide withStyle(BorderStyle style) => copyWith(style: style);
}

