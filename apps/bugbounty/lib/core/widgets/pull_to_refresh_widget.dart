import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PullToRefreshWidget extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget child;
  final Color? color;
  final double? displacement;

  const PullToRefreshWidget({
    super.key,
    required this.onRefresh,
    required this.child,
    this.color,
    this.displacement,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: color ?? Theme.of(context).primaryColor,
      displacement: displacement ?? 40,
      child: child,
    );
  }
}

/// Расширенный виджет для pull-to-refresh с кастомной анимацией
class AdvancedPullToRefresh extends StatefulWidget {
  final Future<void> Function() onRefresh;
  final Widget child;
  final Color? color;
  final Widget? customIndicator;

  const AdvancedPullToRefresh({
    super.key,
    required this.onRefresh,
    required this.child,
    this.color,
    this.customIndicator,
  });

  @override
  State<AdvancedPullToRefresh> createState() => _AdvancedPullToRefreshState();
}

class _AdvancedPullToRefreshState extends State<AdvancedPullToRefresh> {
  bool _isRefreshing = false;

  Future<void> _handleRefresh() async {
    if (_isRefreshing) return;

    setState(() {
      _isRefreshing = true;
    });

    try {
      await widget.onRefresh();
    } finally {
      if (mounted) {
        setState(() {
          _isRefreshing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (_isRefreshing)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: widget.customIndicator ??
                Container(
                  height: 60,
                  color: Colors.transparent,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: widget.color ?? Theme.of(context).primaryColor,
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(duration: 200.ms)
                    .slideY(begin: -0.5, end: 0),
          ),
      ],
    );
  }
}

