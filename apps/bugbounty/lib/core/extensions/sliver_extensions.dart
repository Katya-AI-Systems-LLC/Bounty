import 'package:flutter/material.dart';

/// Расширения для Sliver
extension SliverExtensions on Widget {
  /// Преобразовать в Sliver
  Widget toSliver() {
    if (this is Sliver) {
      return this;
    }
    return SliverToBoxAdapter(child: this);
  }

  /// Преобразовать в Sliver с padding
  Widget toSliverWithPadding(EdgeInsetsGeometry padding) {
    return SliverPadding(
      padding: padding,
      sliver: toSliver(),
    );
  }
}

