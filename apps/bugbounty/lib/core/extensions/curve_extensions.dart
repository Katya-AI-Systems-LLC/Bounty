import 'package:flutter/material.dart';

/// Расширения для Curve
extension CurveExtensions on Curve {
  /// Создать обратную кривую
  Curve get flipped => FlippedCurve(this);

  /// Создать зеркальную кривую
  Curve get mirrored => Interval(0.0, 1.0, curve: this);
}

/// Расширения для создания кривых
extension CurveCreators on double {
  /// Создать линейную кривую
  Curve get linear => Curves.linear;

  /// Создать кривую ease
  Curve get ease => Curves.ease;

  /// Создать кривую easeIn
  Curve get easeIn => Curves.easeIn;

  /// Создать кривую easeOut
  Curve get easeOut => Curves.easeOut;

  /// Создать кривую easeInOut
  Curve get easeInOut => Curves.easeInOut;
}

