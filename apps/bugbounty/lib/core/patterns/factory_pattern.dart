import '../utils/result.dart';

/// Базовый интерфейс фабрики
abstract class Factory<T> {
  /// Создать объект
  T create();
}

/// Фабрика с параметрами
abstract class ParameterizedFactory<T, P> {
  /// Создать объект с параметрами
  T create(P parameters);
}

/// Регистр фабрик
class FactoryRegistry {
  final Map<Type, Factory> _factories = {};

  /// Зарегистрировать фабрику
  void register<T>(Factory<T> factory) {
    _factories[T] = factory;
  }

  /// Создать объект
  T create<T>() {
    final factory = _factories[T];
    if (factory == null) {
      throw Exception('Factory for type $T not registered');
    }
    return (factory as Factory<T>).create();
  }

  /// Проверить, зарегистрирована ли фабрика
  bool isRegistered<T>() => _factories.containsKey(T);

  /// Удалить регистрацию
  void unregister<T>() {
    _factories.remove(T);
  }
}

/// Фабрика с кэшированием (Singleton)
class CachedFactory<T> implements Factory<T> {
  final Factory<T> _factory;
  T? _instance;

  CachedFactory(this._factory);

  @override
  T create() {
    return _instance ??= _factory.create();
  }

  /// Сбросить кэш
  void reset() {
    _instance = null;
  }
}

/// Фабрика с пулом объектов
class PooledFactory<T> implements Factory<T> {
  final Factory<T> _factory;
  final List<T> _pool = [];
  final int _maxPoolSize;

  PooledFactory(this._factory, {int maxPoolSize = 10}) : _maxPoolSize = maxPoolSize;

  @override
  T create() {
    if (_pool.isNotEmpty) {
      return _pool.removeLast();
    }
    return _factory.create();
  }

  /// Вернуть объект в пул
  void release(T instance) {
    if (_pool.length < _maxPoolSize) {
      _pool.add(instance);
    }
  }

  /// Очистить пул
  void clear() {
    _pool.clear();
  }
}

