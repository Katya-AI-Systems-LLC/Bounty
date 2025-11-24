import '../utils/format_helper.dart';

/// Расширения для Duration
extension DurationExtensions on Duration {
  /// Форматировать длительность
  String get formatted => FormatHelper.formatDuration(this);

  /// Получить в миллисекундах
  int get inMilliseconds => inMilliseconds;

  /// Получить в секундах
  double get inSecondsDouble => inMilliseconds / 1000;

  /// Получить в минутах
  double get inMinutesDouble => inSecondsDouble / 60;

  /// Получить в часах
  double get inHoursDouble => inMinutesDouble / 60;

  /// Получить в днях
  double get inDaysDouble => inHoursDouble / 24;
}

