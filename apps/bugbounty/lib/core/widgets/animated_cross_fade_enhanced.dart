import 'package:flutter/material.dart';

/// Улучшенный AnimatedCrossFade
class AnimatedCrossFadeEnhanced extends StatelessWidget {
  final Widget firstChild;
  final Widget secondChild;
  final CrossFadeState crossFadeState;
  final Duration duration;
  final Duration reverseDuration;
  final Curve firstCurve;
  final Curve secondCurve;
  final AlignmentGeometry alignment;
  final SizeCrossFadeBuilder? sizeCurve;

  const AnimatedCrossFadeEnhanced({
    super.key,
    required this.firstChild,
    required this.secondChild,
    required this.crossFadeState,
    this.duration = const Duration(milliseconds: 300),
    this.reverseDuration = const Duration(milliseconds: 300),
    this.firstCurve = Curves.linear,
    this.secondCurve = Curves.linear,
    this.alignment = Alignment.center,
    this.sizeCurve,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      firstChild: firstChild,
      secondChild: secondChild,
      crossFadeState: crossFadeState,
      duration: duration,
      reverseDuration: reverseDuration,
      firstCurve: firstCurve,
      secondCurve: secondCurve,
      alignment: alignment,
      sizeCurve: sizeCurve,
    );
  }
}

