/// Расширения для создания Uri
extension UriCreators on String {
  /// Создать Uri из строки
  Uri toUri() => Uri.parse(this);

  /// Создать Uri с параметрами
  Uri toUriWithParams(Map<String, String> params) {
    final uri = toUri();
    return uri.addQueryParameters(params);
  }

  /// Проверить, является ли валидным Uri
  bool get isValidUri {
    try {
      Uri.parse(this);
      return true;
    } catch (e) {
      return false;
    }
  }
}

