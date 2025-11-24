/// Mixin для копирования объектов
mixin CopyableMixin<T> {
  T copyWith();
}

/// Базовый класс для копируемых объектов
abstract class Copyable<T> {
  T copyWith();
}

