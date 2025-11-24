import 'package:flutter/material.dart';

/// Детектор видимости виджета
class VisibilityDetector extends StatefulWidget {
  final Widget child;
  final VoidCallback? onVisible;
  final VoidCallback? onHidden;
  final Duration? debounceDuration;

  const VisibilityDetector({
    super.key,
    required this.child,
    this.onVisible,
    this.onHidden,
    this.debounceDuration,
  });

  @override
  State<VisibilityDetector> createState() => _VisibilityDetectorState();
}

class _VisibilityDetectorState extends State<VisibilityDetector> {
  final GlobalKey _key = GlobalKey();
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkVisibility();
    });
  }

  void _checkVisibility() {
    final renderObject = _key.currentContext?.findRenderObject();
    if (renderObject is RenderBox) {
      final isVisible = renderObject.attached &&
          renderObject.size.height > 0 &&
          renderObject.size.width > 0;

      if (isVisible != _isVisible) {
        setState(() {
          _isVisible = isVisible;
        });

        if (isVisible) {
          widget.onVisible?.call();
        } else {
          widget.onHidden?.call();
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (_) {
        _checkVisibility();
        return false;
      },
      child: Container(
        key: _key,
        child: widget.child,
      ),
    );
  }
}

