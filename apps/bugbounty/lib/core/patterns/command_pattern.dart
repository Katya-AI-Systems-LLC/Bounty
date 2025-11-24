import '../utils/result.dart' show Result, success, failure;

/// Базовый интерфейс команды
abstract class Command<T> {
  /// Выполнить команду
  Future<Result<T>> execute();

  /// Отменить команду
  Future<Result<void>> undo();

  /// Проверить, можно ли отменить
  bool get canUndo => false;
}

/// Команда без параметров
abstract class SimpleCommand<T> extends Command<T> {
  @override
  Future<Result<T>> execute();
}

/// Команда с параметрами
abstract class ParameterizedCommand<T, P> extends Command<T> {
  final P parameters;

  ParameterizedCommand(this.parameters);

  @override
  Future<Result<T>> execute();
}

/// Менеджер команд (для истории и отмены)
class CommandManager {
  final List<Command> _history = [];
  final List<Command> _undoStack = [];
  final int maxHistorySize;

  CommandManager({this.maxHistorySize = 50});

  /// Выполнить команду
  Future<Result<dynamic>> execute(Command command) async {
    final result = await command.execute();
    
    if (result.isSuccess) {
      _history.add(command);
      if (_history.length > maxHistorySize) {
        _history.removeAt(0);
      }
      _undoStack.clear();
    }
    
    return result;
  }

  /// Отменить последнюю команду
  Future<Result<void>> undo() async {
    if (_history.isEmpty) {
      return failure('No commands to undo');
    }

    final command = _history.removeLast();
    if (command.canUndo) {
      final result = await command.undo();
      if (result.isSuccess) {
        _undoStack.add(command);
      }
      return result;
    }

    return failure('Command cannot be undone');
  }

  /// Повторить последнюю отмененную команду
  Future<Result<dynamic>> redo() async {
    if (_undoStack.isEmpty) {
      return failure('No commands to redo');
    }

    final command = _undoStack.removeLast();
    return execute(command);
  }

  /// Очистить историю
  void clearHistory() {
    _history.clear();
    _undoStack.clear();
  }

  /// Получить историю команд
  List<Command> get history => List.unmodifiable(_history);

  /// Проверить, можно ли отменить
  bool get canUndo => _history.isNotEmpty;

  /// Проверить, можно ли повторить
  bool get canRedo => _undoStack.isNotEmpty;
}

