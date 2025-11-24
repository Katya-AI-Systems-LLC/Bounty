import '../utils/result.dart' show Result, success, failure;

/// Интерфейс стратегии
abstract class Strategy<T, R> {
  /// Выполнить стратегию
  Future<Result<R>> execute(T input);
}

/// Контекст стратегии
class StrategyContext<T, R> {
  Strategy<T, R>? _strategy;

  /// Установить стратегию
  void setStrategy(Strategy<T, R> strategy) {
    _strategy = strategy;
  }

  /// Выполнить стратегию
  Future<Result<R>> execute(T input) {
    if (_strategy == null) {
      return failure('No strategy set');
    }
    return _strategy!.execute(input);
  }
}

/// Регистр стратегий
class StrategyRegistry<T, R> {
  final Map<String, Strategy<T, R>> _strategies = {};

  /// Зарегистрировать стратегию
  void register(String name, Strategy<T, R> strategy) {
    _strategies[name] = strategy;
  }

  /// Получить стратегию
  Strategy<T, R>? getStrategy(String name) {
    return _strategies[name];
  }

  /// Выполнить стратегию по имени
  Future<Result<R>> execute(String name, T input) {
    final strategy = getStrategy(name);
    if (strategy == null) {
      return failure('Strategy $name not found');
    }
    return strategy.execute(input);
  }

  /// Получить список зарегистрированных стратегий
  List<String> get registeredStrategies => _strategies.keys.toList();
}

/// Композитная стратегия (выполнение нескольких стратегий)
class CompositeStrategy<T, R> implements Strategy<T, R> {
  final List<Strategy<T, R>> _strategies;

  CompositeStrategy(this._strategies);

  @override
  Future<Result<R>> execute(T input) async {
    for (final strategy in _strategies) {
      final result = await strategy.execute(input);
      if (result.isFailure) {
        return result;
      }
    }
    // Возвращаем последний успешный результат
    return success(null as R);
  }
}

/// Условная стратегия (выбор стратегии на основе условия)
class ConditionalStrategy<T, R> implements Strategy<T, R> {
  final List<(bool Function(T), Strategy<T, R>)> _conditions;

  ConditionalStrategy(this._conditions);

  @override
  Future<Result<R>> execute(T input) async {
    for (final (condition, strategy) in _conditions) {
      if (condition(input)) {
        return strategy.execute(input);
      }
    }
    return failure('No matching strategy found');
  }
}

