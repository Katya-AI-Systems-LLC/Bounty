import 'dart:async';

/// Обработчик пакетных операций
class BatchProcessor<T> {
  final int batchSize;
  final Duration maxWaitTime;
  final Future<void> Function(List<T>) processor;

  List<T> _batch = [];
  Timer? _timer;

  BatchProcessor({
    required this.batchSize,
    required this.maxWaitTime,
    required this.processor,
  });

  /// Добавить элемент в пакет
  Future<void> add(T item) async {
    _batch.add(item);

    if (_batch.length >= batchSize) {
      await _processBatch();
    } else {
      _startTimer();
    }
  }

  /// Обработать текущий пакет
  Future<void> flush() async {
    _timer?.cancel();
    if (_batch.isNotEmpty) {
      await _processBatch();
    }
  }

  Future<void> _processBatch() async {
    _timer?.cancel();
    final batch = List<T>.from(_batch);
    _batch.clear();
    await processor(batch);
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer(maxWaitTime, () {
      _processBatch();
    });
  }

  /// Очистить
  void dispose() {
    _timer?.cancel();
    _batch.clear();
  }
}

