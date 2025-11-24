/// Фабрика для создания объектов
abstract class Factory<T> {
  T create();
}

/// Фабрика для создания объектов с параметрами
abstract class FactoryWithParams<T, P> {
  T create(P params);
}

/// Реализация фабрики
class FactoryImpl<T> implements Factory<T> {
  final T Function() _creator;

  FactoryImpl(this._creator);

  @override
  T create() => _creator();
}

/// Реализация фабрики с параметрами
class FactoryWithParamsImpl<T, P> implements FactoryWithParams<T, P> {
  final T Function(P) _creator;

  FactoryWithParamsImpl(this._creator);

  @override
  T create(P params) => _creator(params);
}

