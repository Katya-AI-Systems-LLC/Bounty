import 'package:flutter/material.dart';
import 'dart:async';

/// Виджет для мониторинга производительности рендеринга
class PerformanceMonitorWidget extends StatefulWidget {
  final Widget child;
  final bool showOverlay;
  final Duration? reportInterval;

  const PerformanceMonitorWidget({
    super.key,
    required this.child,
    this.showOverlay = false,
    this.reportInterval,
  });

  @override
  State<PerformanceMonitorWidget> createState() => _PerformanceMonitorWidgetState();
}

class _PerformanceMonitorWidgetState extends State<PerformanceMonitorWidget> {
  final List<Duration> _frameTimes = [];
  Timer? _reportTimer;
  int _frameCount = 0;
  DateTime? _lastFrameTime;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addTimingsCallback(_onFrameTimings);
    
    if (widget.reportInterval != null) {
      _reportTimer = Timer.periodic(widget.reportInterval!, (_) {
        _reportPerformance();
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeTimingsCallback(_onFrameTimings);
    _reportTimer?.cancel();
    super.dispose();
  }

  void _onFrameTimings(List<FrameTiming> timings) {
    for (final timing in timings) {
      final frameTime = timing.totalSpan;
      _frameTimes.add(frameTime);
      _frameCount++;
      
      if (_frameTimes.length > 100) {
        _frameTimes.removeAt(0);
      }
    }
    
    if (widget.showOverlay && mounted) {
      setState(() {});
    }
  }

  void _reportPerformance() {
    if (_frameTimes.isEmpty) return;

    final avgFrameTime = _frameTimes.reduce((a, b) => a + b) / _frameTimes.length;
    final fps = 1000 / avgFrameTime.inMilliseconds;
    
    debugPrint('Performance: FPS: ${fps.toStringAsFixed(1)}, Avg Frame Time: ${avgFrameTime.inMilliseconds}ms');
  }

  double get _currentFPS {
    if (_frameTimes.isEmpty) return 0;
    final avgFrameTime = _frameTimes.reduce((a, b) => a + b) / _frameTimes.length;
    return 1000 / avgFrameTime.inMilliseconds;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (widget.showOverlay)
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              color: Colors.black54,
              child: Text(
                'FPS: ${_currentFPS.toStringAsFixed(1)}',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
      ],
    );
  }
}

