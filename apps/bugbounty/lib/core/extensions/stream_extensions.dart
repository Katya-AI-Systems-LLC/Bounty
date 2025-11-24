import '../utils/stream_helper.dart';
import 'dart:async';

/// Расширения для Stream
extension StreamExtensions<T> on Stream<T> {
  /// Дебаунсинг
  Stream<T> debounce(Duration duration) => StreamHelper.debounce(this, duration);

  /// Троттлинг
  Stream<T> throttle(Duration duration) => StreamHelper.throttle(this, duration);

  /// Фильтровать
  Stream<T> whereStream(bool Function(T) test) => StreamHelper.where(this, test);

  /// Преобразовать
  Stream<R> mapStream<R>(R Function(T) mapper) => StreamHelper.map(this, mapper);

  /// Обработать ошибки
  Stream<T> handleErrors(T Function(dynamic error) onError) {
    return StreamHelper.handleErrors(this, onError);
  }

  /// Преобразовать в Future
  Future<T> toFuture() => StreamHelper.streamToFuture(this);
}
