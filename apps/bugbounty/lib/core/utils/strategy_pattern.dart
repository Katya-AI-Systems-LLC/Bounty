/// Стратегия для различных алгоритмов
abstract class Strategy<T, R> {
  R execute(T input);
}

/// Контекст для использования стратегий
class StrategyContext<T, R> {
  Strategy<T, R>? _strategy;

  void setStrategy(Strategy<T, R> strategy) {
    _strategy = strategy;
  }

  R? execute(T input) {
    return _strategy?.execute(input);
  }
}

/// Пример: Стратегия сортировки
abstract class SortStrategy<T> implements Strategy<List<T>, List<T>> {
  @override
  List<T> execute(List<T> input);
}

class AscendingSortStrategy<T extends Comparable<T>> implements SortStrategy<T> {
  @override
  List<T> execute(List<T> input) {
    final sorted = List<T>.from(input);
    sorted.sort();
    return sorted;
  }
}

class DescendingSortStrategy<T extends Comparable<T>> implements SortStrategy<T> {
  @override
  List<T> execute(List<T> input) {
    final sorted = List<T>.from(input);
    sorted.sort((a, b) => b.compareTo(a));
    return sorted;
  }
}

