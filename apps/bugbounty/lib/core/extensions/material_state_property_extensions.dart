import 'package:flutter/material.dart';

/// Расширения для MaterialStateProperty
extension MaterialStatePropertyExtensions<T> on MaterialStateProperty<T> {
  /// Получить значение для состояния
  T? resolve(Set<MaterialState> states) {
    return resolve(states);
  }

  /// Получить значение для всех состояний
  T? get value => resolve(MaterialState.values.toSet());
}

/// Расширения для создания MaterialStateProperty
extension MaterialStatePropertyCreators<T> on T {
  /// Создать MaterialStateProperty с одним значением
  MaterialStateProperty<T> toMaterialStateProperty() {
    return MaterialStateProperty.all(this);
  }

  /// Создать MaterialStateProperty с разными значениями
  MaterialStateProperty<T> toMaterialStatePropertyWith({
    T? hovered,
    T? focused,
    T? pressed,
    T? dragged,
    T? selected,
    T? disabled,
    T? error,
  }) {
    return MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.disabled)) return disabled ?? this;
      if (states.contains(MaterialState.error)) return error ?? this;
      if (states.contains(MaterialState.selected)) return selected ?? this;
      if (states.contains(MaterialState.dragged)) return dragged ?? this;
      if (states.contains(MaterialState.pressed)) return pressed ?? this;
      if (states.contains(MaterialState.focused)) return focused ?? this;
      if (states.contains(MaterialState.hovered)) return hovered ?? this;
      return this;
    });
  }
}

