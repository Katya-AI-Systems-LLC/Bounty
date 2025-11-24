import 'package:flutter/material.dart';

/// Улучшенный Hero виджет
class HeroWidgetEnhanced extends StatelessWidget {
  final Widget child;
  final String tag;
  final CreateRectTween? createRectTween;
  final FlightShuttleBuilder? flightShuttleBuilder;
  final PlaceholderBuilder? placeholderBuilder;
  final bool transitionOnUserGestures;

  const HeroWidgetEnhanced({
    super.key,
    required this.child,
    required this.tag,
    this.createRectTween,
    this.flightShuttleBuilder,
    this.placeholderBuilder,
    this.transitionOnUserGestures = false,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: tag,
      createRectTween: createRectTween,
      flightShuttleBuilder: flightShuttleBuilder,
      placeholderBuilder: placeholderBuilder,
      transitionOnUserGestures: transitionOnUserGestures,
      child: child,
    );
  }
}

