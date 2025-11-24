import 'package:flutter/material.dart';

/// Улучшенный AnimatedDefaultTextStyle
class AnimatedDefaultTextStyleEnhanced extends StatelessWidget {
  final Widget child;
  final TextStyle style;
  final TextAlign? textAlign;
  final bool softWrap;
  final TextOverflow overflow;
  final int? maxLines;
  final TextWidthBasis textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Duration duration;
  final Curve curve;
  final Curve? reverseCurve;

  const AnimatedDefaultTextStyleEnhanced({
    super.key,
    required this.child,
    required this.style,
    this.textAlign,
    this.softWrap = true,
    this.overflow = TextOverflow.clip,
    this.maxLines,
    this.textWidthBasis = TextWidthBasis.parent,
    this.textHeightBehavior,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.linear,
    this.reverseCurve,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedDefaultTextStyle(
      style: style,
      textAlign: textAlign,
      softWrap: softWrap,
      overflow: overflow,
      maxLines: maxLines,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      duration: duration,
      curve: curve,
      reverseCurve: reverseCurve,
      child: child,
    );
  }
}

