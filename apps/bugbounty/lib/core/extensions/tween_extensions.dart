import 'package:flutter/material.dart';

/// Расширения для Tween
extension TweenExtensions<T> on Tween<T> {
  /// Создать копию с изменениями
  Tween<T> copyWith({
    T? begin,
    T? end,
  }) {
    return Tween<T>(
      begin: begin ?? this.begin,
      end: end ?? this.end,
    );
  }

  /// Изменить начальное значение
  Tween<T> withBegin(T begin) => copyWith(begin: begin);

  /// Изменить конечное значение
  Tween<T> withEnd(T end) => copyWith(end: end);
}

/// Расширения для создания Tween
extension TweenCreators<T> on T {
  /// Создать Tween от текущего значения
  Tween<T> tweenTo(T end) => Tween<T>(begin: this, end: end);

  /// Создать Tween от начального значения
  Tween<T> tweenFrom(T begin) => Tween<T>(begin: begin, end: this);
}

