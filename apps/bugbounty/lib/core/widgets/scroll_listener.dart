import 'package:flutter/material.dart';

/// Слушатель прокрутки
class ScrollListener extends StatefulWidget {
  final Widget child;
  final void Function(double offset)? onScroll;
  final void Function(bool isScrolling)? onScrollStateChanged;

  const ScrollListener({
    super.key,
    required this.child,
    this.onScroll,
    this.onScrollStateChanged,
  });

  @override
  State<ScrollListener> createState() => _ScrollListenerState();
}

class _ScrollListenerState extends State<ScrollListener> {
  final ScrollController _controller = ScrollController();
  bool _isScrolling = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    widget.onScroll?.call(_controller.offset);

    final isScrolling = _controller.position.isScrollingNotifier.value;
    if (isScrolling != _isScrolling) {
      _isScrolling = isScrolling;
      widget.onScrollStateChanged?.call(_isScrolling);
    }
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollUpdateNotification) {
          widget.onScroll?.call(notification.metrics.pixels);
        }
        return false;
      },
      child: widget.child,
    );
  }
}

