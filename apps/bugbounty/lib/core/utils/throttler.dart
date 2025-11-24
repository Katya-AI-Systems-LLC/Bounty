import 'dart:async';

class Throttler {
  final Duration delay;
  Timer? _timer;
  bool _isThrottled = false;

  Throttler({this.delay = const Duration(milliseconds: 300)});

  void call(void Function() callback) {
    if (_isThrottled) return;

    _isThrottled = true;
    callback();

    _timer?.cancel();
    _timer = Timer(delay, () {
      _isThrottled = false;
    });
  }

  void dispose() {
    _timer?.cancel();
  }
}

