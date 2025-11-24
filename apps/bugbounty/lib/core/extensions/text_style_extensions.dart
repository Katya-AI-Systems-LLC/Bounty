import 'package:flutter/material.dart';

/// Расширения для TextStyle
extension TextStyleExtensions on TextStyle {
  /// Создать копию с изменениями
  TextStyle copyWith({
    bool? inherit,
    Color? color,
    Color? backgroundColor,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    double? letterSpacing,
    double? wordSpacing,
    TextBaseline? textBaseline,
    double? height,
    TextLeadingDistribution? leadingDistribution,
    Locale? locale,
    Paint? foreground,
    Paint? background,
    List<Shadow>? shadows,
    List<FontFeature>? fontFeatures,
    TextDecoration? decoration,
    Color? decorationColor,
    TextDecorationStyle? decorationStyle,
    double? decorationThickness,
    String? debugLabel,
    String? fontFamily,
    List<String>? fontFamilyFallback,
    String? package,
  }) {
    return TextStyle(
      inherit: inherit ?? this.inherit,
      color: color ?? this.color,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
      fontStyle: fontStyle ?? this.fontStyle,
      letterSpacing: letterSpacing ?? this.letterSpacing,
      wordSpacing: wordSpacing ?? this.wordSpacing,
      textBaseline: textBaseline ?? this.textBaseline,
      height: height ?? this.height,
      leadingDistribution: leadingDistribution ?? this.leadingDistribution,
      locale: locale ?? this.locale,
      foreground: foreground ?? this.foreground,
      background: background ?? this.background,
      shadows: shadows ?? this.shadows,
      fontFeatures: fontFeatures ?? this.fontFeatures,
      decoration: decoration ?? this.decoration,
      decorationColor: decorationColor ?? this.decorationColor,
      decorationStyle: decorationStyle ?? this.decorationStyle,
      decorationThickness: decorationThickness ?? this.decorationThickness,
      debugLabel: debugLabel ?? this.debugLabel,
      fontFamily: fontFamily ?? this.fontFamily,
      fontFamilyFallback: fontFamilyFallback ?? this.fontFamilyFallback,
      package: package ?? this.package,
    );
  }

  /// Сделать жирным
  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);

  /// Сделать курсивом
  TextStyle get italic => copyWith(fontStyle: FontStyle.italic);

  /// Подчеркнуть
  TextStyle get underlined => copyWith(decoration: TextDecoration.underline);

  /// Зачеркнуть
  TextStyle get strikethrough => copyWith(decoration: TextDecoration.lineThrough);

  /// Изменить цвет
  TextStyle withColor(Color color) => copyWith(color: color);

  /// Изменить размер
  TextStyle withSize(double size) => copyWith(fontSize: size);

  /// Изменить вес
  TextStyle withWeight(FontWeight weight) => copyWith(fontWeight: weight);
}

