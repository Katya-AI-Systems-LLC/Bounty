import 'dart:async';

/// Очередь для последовательного выполнения задач
class QueueHelper {
  final List<_QueueItem> _queue = [];
  bool _isProcessing = false;

  /// Добавить задачу в очередь
  Future<T> enqueue<T>(Future<T> Function() task) {
    final completer = Completer<T>();
    _queue.add(_QueueItem(
      task: () async {
        try {
          final result = await task();
          completer.complete(result);
        } catch (e) {
          completer.completeError(e);
        }
      },
    ));

    _processQueue();
    return completer.future;
  }

  /// Обработать очередь
  Future<void> _processQueue() async {
    if (_isProcessing || _queue.isEmpty) return;

    _isProcessing = true;

    while (_queue.isNotEmpty) {
      final item = _queue.removeAt(0);
      await item.task();
    }

    _isProcessing = false;
  }

  /// Очистить очередь
  void clear() {
    _queue.clear();
  }

  /// Получить размер очереди
  int get length => _queue.length;

  /// Проверить, пуста ли очередь
  bool get isEmpty => _queue.isEmpty;
}

class _QueueItem {
  final Future<void> Function() task;

  _QueueItem({required this.task});
}

