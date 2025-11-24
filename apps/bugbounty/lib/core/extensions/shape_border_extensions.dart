import 'package:flutter/material.dart';

/// Расширения для ShapeBorder
extension ShapeBorderExtensions on ShapeBorder {
  /// Создать RoundedRectangleBorder
  static RoundedRectangleBorder rounded({
    double borderRadius = 8.0,
    BorderSide side = BorderSide.none,
  }) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(borderRadius),
      side: side,
    );
  }

  /// Создать CircleBorder
  static CircleBorder circle({
    BorderSide side = BorderSide.none,
  }) {
    return CircleBorder(side: side);
  }

  /// Создать StadiumBorder
  static StadiumBorder stadium({
    BorderSide side = BorderSide.none,
  }) {
    return StadiumBorder(side: side);
  }

  /// Создать BeveledRectangleBorder
  static BeveledRectangleBorder beveled({
    BorderRadius borderRadius = BorderRadius.zero,
    BorderSide side = BorderSide.none,
  }) {
    return BeveledRectangleBorder(
      borderRadius: borderRadius,
      side: side,
    );
  }
}

