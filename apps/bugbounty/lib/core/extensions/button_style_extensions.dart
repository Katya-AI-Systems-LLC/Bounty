import 'package:flutter/material.dart';

/// Расширения для ButtonStyle
extension ButtonStyleExtensions on ButtonStyle {
  /// Создать копию с изменениями
  ButtonStyle copyWith({
    MaterialStateProperty<Color?>? backgroundColor,
    MaterialStateProperty<Color?>? foregroundColor,
    MaterialStateProperty<Color?>? overlayColor,
    MaterialStateProperty<Color?>? shadowColor,
    MaterialStateProperty<Color?>? surfaceTintColor,
    MaterialStateProperty<double?>? elevation,
    MaterialStateProperty<EdgeInsetsGeometry?>? padding,
    MaterialStateProperty<Size?>? minimumSize,
    MaterialStateProperty<Size?>? fixedSize,
    MaterialStateProperty<Size?>? maximumSize,
    MaterialStateProperty<BorderSide?>? side,
    MaterialStateProperty<OutlinedBorder?>? shape,
    MaterialStateProperty<MouseCursor?>? mouseCursor,
    MaterialTapTargetSize? tapTargetSize,
    VisualDensity? visualDensity,
    MaterialStateProperty<TextStyle?>? textStyle,
    AnimationDuration? animationDuration,
    bool? enableFeedback,
    AlignmentGeometry? alignment,
    InteractiveInkFeatureFactory? splashFactory,
  }) {
    return ButtonStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      overlayColor: overlayColor ?? this.overlayColor,
      shadowColor: shadowColor ?? this.shadowColor,
      surfaceTintColor: surfaceTintColor ?? this.surfaceTintColor,
      elevation: elevation ?? this.elevation,
      padding: padding ?? this.padding,
      minimumSize: minimumSize ?? this.minimumSize,
      fixedSize: fixedSize ?? this.fixedSize,
      maximumSize: maximumSize ?? this.maximumSize,
      side: side ?? this.side,
      shape: shape ?? this.shape,
      mouseCursor: mouseCursor ?? this.mouseCursor,
      tapTargetSize: tapTargetSize ?? this.tapTargetSize,
      visualDensity: visualDensity ?? this.visualDensity,
      textStyle: textStyle ?? this.textStyle,
      animationDuration: animationDuration ?? this.animationDuration,
      enableFeedback: enableFeedback ?? this.enableFeedback,
      alignment: alignment ?? this.alignment,
      splashFactory: splashFactory ?? this.splashFactory,
    );
  }

  /// Изменить цвет фона
  ButtonStyle withBackgroundColor(Color color) {
    return copyWith(backgroundColor: MaterialStateProperty.all(color));
  }

  /// Изменить цвет текста
  ButtonStyle withForegroundColor(Color color) {
    return copyWith(foregroundColor: MaterialStateProperty.all(color));
  }

  /// Изменить padding
  ButtonStyle withPadding(EdgeInsetsGeometry padding) {
    return copyWith(padding: MaterialStateProperty.all(padding));
  }

  /// Изменить форму
  ButtonStyle withShape(OutlinedBorder shape) {
    return copyWith(shape: MaterialStateProperty.all(shape));
  }
}

