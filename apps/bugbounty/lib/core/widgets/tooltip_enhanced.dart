import 'package:flutter/material.dart';

/// Улучшенный Tooltip
class TooltipEnhanced extends StatelessWidget {
  final Widget child;
  final String message;
  final Duration waitDuration;
  final Duration showDuration;
  final TooltipTriggerMode triggerMode;
  final bool preferBelow;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Decoration? decoration;
  final TextStyle? textStyle;
  final double? height;
  final bool? verticalOffset;

  const TooltipEnhanced({
    super.key,
    required this.child,
    required this.message,
    this.waitDuration = const Duration(milliseconds: 500),
    this.showDuration = const Duration(seconds: 2),
    this.triggerMode = TooltipTriggerMode.tap,
    this.preferBelow = true,
    this.padding,
    this.margin,
    this.decoration,
    this.textStyle,
    this.height,
    this.verticalOffset,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      waitDuration: waitDuration,
      showDuration: showDuration,
      triggerMode: triggerMode,
      preferBelow: preferBelow,
      padding: padding,
      margin: margin,
      decoration: decoration,
      textStyle: textStyle,
      height: height,
      verticalOffset: verticalOffset,
      child: child,
    );
  }
}

