import 'package:flutter/material.dart';

/// Кнопка для прокрутки наверх
class ScrollToTopButton extends StatefulWidget {
  final ScrollController scrollController;
  final double showOffset;
  final Duration animationDuration;
  final IconData icon;
  final Color? backgroundColor;
  final Color? iconColor;

  const ScrollToTopButton({
    super.key,
    required this.scrollController,
    this.showOffset = 400,
    this.animationDuration = const Duration(milliseconds: 300),
    this.icon = Icons.arrow_upward,
    this.backgroundColor,
    this.iconColor,
  });

  @override
  State<ScrollToTopButton> createState() => _ScrollToTopButtonState();
}

class _ScrollToTopButtonState extends State<ScrollToTopButton>
    with SingleTickerProviderStateMixin {
  bool _isVisible = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    widget.scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    final shouldShow = widget.scrollController.offset > widget.showOffset;
    if (shouldShow != _isVisible) {
      setState(() {
        _isVisible = shouldShow;
      });
      if (_isVisible) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  void _scrollToTop() {
    widget.scrollController.animateTo(
      0,
      duration: widget.animationDuration,
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Opacity(
          opacity: _animation.value,
          child: Visibility(
            visible: _isVisible,
            child: Positioned(
              bottom: 16,
              right: 16,
              child: FloatingActionButton.small(
                onPressed: _scrollToTop,
                backgroundColor: widget.backgroundColor,
                child: Icon(
                  widget.icon,
                  color: widget.iconColor,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

