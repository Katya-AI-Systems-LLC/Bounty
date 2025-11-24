import 'dart:async';

/// Менеджер фоновых задач
class BackgroundTaskManager {
  final Map<String, Timer> _tasks = {};

  /// Запустить периодическую задачу
  void startPeriodicTask({
    required String id,
    required Duration interval,
    required void Function() callback,
  }) {
    stopTask(id);
    _tasks[id] = Timer.periodic(interval, (_) => callback());
  }

  /// Запустить одноразовую задачу
  void startOneTimeTask({
    required String id,
    required Duration delay,
    required void Function() callback,
  }) {
    stopTask(id);
    _tasks[id] = Timer(delay, callback);
  }

  /// Остановить задачу
  void stopTask(String id) {
    _tasks[id]?.cancel();
    _tasks.remove(id);
  }

  /// Остановить все задачи
  void stopAllTasks() {
    for (final task in _tasks.values) {
      task.cancel();
    }
    _tasks.clear();
  }

  /// Проверить, запущена ли задача
  bool isTaskRunning(String id) {
    return _tasks.containsKey(id) && _tasks[id]!.isActive;
  }
}

