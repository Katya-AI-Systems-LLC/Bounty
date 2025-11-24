/// Базовый интерфейс компонента
abstract class Component {
  void operation();
}

/// Конкретный компонент
class ConcreteComponent implements Component {
  @override
  void operation() {
    // Базовая функциональность
  }
}

/// Базовый декоратор
abstract class Decorator implements Component {
  final Component _component;

  Decorator(this._component);

  @override
  void operation() {
    _component.operation();
  }
}

/// Декоратор с логированием
class LoggingDecorator extends Decorator {
  LoggingDecorator(super.component);

  @override
  void operation() {
    print('Before operation');
    super.operation();
    print('After operation');
  }
}

/// Декоратор с кэшированием
class CachingDecorator extends Decorator {
  dynamic _cachedResult;
  bool _hasCached = false;

  CachingDecorator(super.component);

  @override
  void operation() {
    if (!_hasCached) {
      super.operation();
      _hasCached = true;
    } else {
      // Использовать кэшированный результат
    }
  }

  void invalidateCache() {
    _hasCached = false;
    _cachedResult = null;
  }
}

/// Декоратор с проверкой прав доступа
class AuthorizationDecorator extends Decorator {
  final bool Function() _hasPermission;

  AuthorizationDecorator(super.component, this._hasPermission);

  @override
  void operation() {
    if (_hasPermission()) {
      super.operation();
    } else {
      throw Exception('Permission denied');
    }
  }
}

