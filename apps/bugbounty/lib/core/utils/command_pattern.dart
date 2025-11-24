/// Команда для паттерна Command
abstract class Command {
  Future<void> execute();
  Future<void> undo();
}

/// Менеджер команд для выполнения и отмены
class CommandManager {
  final List<Command> _history = [];
  int _currentIndex = -1;

  /// Выполнить команду
  Future<void> execute(Command command) async {
    // Удалить команды после текущего индекса (если была отмена)
    if (_currentIndex < _history.length - 1) {
      _history.removeRange(_currentIndex + 1, _history.length);
    }

    await command.execute();
    _history.add(command);
    _currentIndex = _history.length - 1;
  }

  /// Отменить последнюю команду
  Future<void> undo() async {
    if (_currentIndex >= 0) {
      await _history[_currentIndex].undo();
      _currentIndex--;
    }
  }

  /// Повторить отмененную команду
  Future<void> redo() async {
    if (_currentIndex < _history.length - 1) {
      _currentIndex++;
      await _history[_currentIndex].execute();
    }
  }

  /// Проверить, можно ли отменить
  bool get canUndo => _currentIndex >= 0;

  /// Проверить, можно ли повторить
  bool get canRedo => _currentIndex < _history.length - 1;

  /// Очистить историю
  void clear() {
    _history.clear();
    _currentIndex = -1;
  }
}

