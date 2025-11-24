import 'package:flutter/material.dart';

/// Кастомный индикатор для табов
class CustomTabIndicator extends Decoration {
  final Color color;
  final double height;
  final double width;
  final EdgeInsetsGeometry insets;

  const CustomTabIndicator({
    required this.color,
    this.height = 3,
    this.width = 20,
    this.insets = EdgeInsets.zero,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _CustomTabIndicatorPainter(
      color: color,
      height: height,
      width: width,
      insets: insets,
      onChanged: onChanged,
    );
  }
}

class _CustomTabIndicatorPainter extends BoxPainter {
  final Color color;
  final double height;
  final double width;
  final EdgeInsetsGeometry insets;

  _CustomTabIndicatorPainter({
    required this.color,
    required this.height,
    required this.width,
    required this.insets,
    VoidCallback? onChanged,
  }) : super(onChanged);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final Rect rect = offset & configuration.size!;
    final Rect indicator = Rect.fromLTWH(
      rect.left + (rect.width - width) / 2,
      rect.bottom - height - insets.resolve(TextDirection.ltr).bottom,
      width,
      height,
    );

    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(indicator, Radius.circular(height / 2)),
      paint,
    );
  }
}

