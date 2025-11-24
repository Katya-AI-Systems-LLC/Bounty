import 'package:flutter/material.dart';
import 'dart:ui';

/// Виджет с фильтром фона
class BackdropFilterWidget extends StatelessWidget {
  final Widget child;
  final ImageFilter filter;

  const BackdropFilterWidget({
    super.key,
    required this.child,
    required this.filter,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: filter,
      child: child,
    );
  }
}

