import 'dart:async';
import 'package:flutter/material.dart';

/// Виджет таймера обратного отсчета
class CountdownTimerWidget extends StatefulWidget {
  final Duration duration;
  final VoidCallback? onFinished;
  final TextStyle? textStyle;
  final String Function(Duration)? formatter;

  const CountdownTimerWidget({
    super.key,
    required this.duration,
    this.onFinished,
    this.textStyle,
    this.formatter,
  });

  @override
  State<CountdownTimerWidget> createState() => _CountdownTimerWidgetState();
}

class _CountdownTimerWidgetState extends State<CountdownTimerWidget> {
  late Duration _remaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _remaining = widget.duration;
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remaining.inSeconds > 0) {
        setState(() {
          _remaining = Duration(seconds: _remaining.inSeconds - 1);
        });
      } else {
        timer.cancel();
        widget.onFinished?.call();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    if (widget.formatter != null) {
      return widget.formatter!(duration);
    }

    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    } else {
      return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _formatDuration(_remaining),
      style: widget.textStyle ?? Theme.of(context).textTheme.headlineMedium,
    );
  }
}

