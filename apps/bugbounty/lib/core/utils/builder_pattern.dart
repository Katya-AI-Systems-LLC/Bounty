/// Базовый класс для Builder паттерна
abstract class Builder<T> {
  T build();
}

/// Пример использования Builder для создания объектов
class ReportBuilder implements Builder<Map<String, dynamic>> {
  String? _title;
  String? _description;
  String? _severity;
  String? _programId;

  ReportBuilder setTitle(String title) {
    _title = title;
    return this;
  }

  ReportBuilder setDescription(String description) {
    _description = description;
    return this;
  }

  ReportBuilder setSeverity(String severity) {
    _severity = severity;
    return this;
  }

  ReportBuilder setProgramId(String programId) {
    _programId = programId;
    return this;
  }

  @override
  Map<String, dynamic> build() {
    return {
      'title': _title,
      'description': _description,
      'severity': _severity,
      'programId': _programId,
    };
  }
}

