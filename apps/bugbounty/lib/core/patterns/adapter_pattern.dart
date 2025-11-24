import '../utils/result.dart';

/// Интерфейс адаптера
abstract class Adapter<T, R> {
  /// Адаптировать объект
  R adapt(T source);

  /// Обратная адаптация
  T reverseAdapt(R target);
}

/// Адаптер для списков
class ListAdapter<T, R> implements Adapter<List<T>, List<R>> {
  final Adapter<T, R> itemAdapter;

  ListAdapter(this.itemAdapter);

  @override
  List<R> adapt(List<T> source) {
    return source.map((item) => itemAdapter.adapt(item)).toList();
  }

  @override
  List<T> reverseAdapt(List<R> target) {
    return target.map((item) => itemAdapter.reverseAdapt(item)).toList();
  }
}

/// Адаптер с валидацией
class ValidatedAdapter<T, R> implements Adapter<T, R> {
  final Adapter<T, R> _adapter;
  final bool Function(T source) _validator;

  ValidatedAdapter(this._adapter, this._validator);

  @override
  R adapt(T source) {
    if (!_validator(source)) {
      throw Exception('Invalid source for adaptation');
    }
    return _adapter.adapt(source);
  }

  @override
  T reverseAdapt(R target) {
    return _adapter.reverseAdapt(target);
  }
}

/// Адаптер с кэшированием
class CachedAdapter<T, R> implements Adapter<T, R> {
  final Adapter<T, R> _adapter;
  final Map<T, R> _cache = {};

  CachedAdapter(this._adapter);

  @override
  R adapt(T source) {
    if (_cache.containsKey(source)) {
      return _cache[source]!;
    }
    final result = _adapter.adapt(source);
    _cache[source] = result;
    return result;
  }

  @override
  T reverseAdapt(R target) {
    return _adapter.reverseAdapt(target);
  }

  /// Очистить кэш
  void clearCache() {
    _cache.clear();
  }
}

