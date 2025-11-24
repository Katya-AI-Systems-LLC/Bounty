import 'dart:async';

/// Очередь задач с приоритетами
class TaskQueue {
  final List<_Task> _queue = [];
  bool _isProcessing = false;
  final int maxConcurrent;

  TaskQueue({this.maxConcurrent = 1});

  /// Добавить задачу с приоритетом
  Future<T> addTask<T>({
    required Future<T> Function() task,
    int priority = 0,
  }) {
    final completer = Completer<T>();
    _queue.add(_Task(
      task: () async {
        try {
          final result = await task();
          completer.complete(result);
        } catch (e) {
          completer.completeError(e);
        }
      },
      priority: priority,
    ));

    // Сортировать по приоритету (больше = выше приоритет)
    _queue.sort((a, b) => b.priority.compareTo(a.priority));

    _processQueue();
    return completer.future;
  }

  /// Обработать очередь
  Future<void> _processQueue() async {
    if (_isProcessing || _queue.isEmpty) return;

    _isProcessing = true;
    final activeTasks = <Future>[];

    while (_queue.isNotEmpty || activeTasks.isNotEmpty) {
      // Добавить новые задачи, если есть место
      while (activeTasks.length < maxConcurrent && _queue.isNotEmpty) {
        final task = _queue.removeAt(0);
        activeTasks.add(task.task());
      }

      // Дождаться завершения хотя бы одной задачи
      if (activeTasks.isNotEmpty) {
        await Future.any(activeTasks);
        activeTasks.removeWhere((task) => task.isCompleted);
      }
    }

    _isProcessing = false;
  }

  /// Очистить очередь
  void clear() {
    _queue.clear();
  }

  /// Получить размер очереди
  int get length => _queue.length;
}

class _Task {
  final Future<void> Function() task;
  final int priority;

  _Task({
    required this.task,
    required this.priority,
  });
}
