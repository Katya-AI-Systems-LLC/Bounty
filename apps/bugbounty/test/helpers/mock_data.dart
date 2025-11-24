/// Мок данные для тестирования
class MockData {
  /// Создать мок программу
  static Map<String, dynamic> createProgram({
    String? id,
    String? name,
    String? platform,
    bool? isActive,
  }) {
    return {
      'id': id ?? '1',
      'name': name ?? 'Test Program',
      'platform': platform ?? 'HackerOne',
      'isActive': isActive ?? true,
      'description': 'Test description',
      'averageBounty': 500.0,
      'scope': ['example.com', 'test.com'],
      'outOfScope': ['admin.example.com'],
      'rewards': 'Test rewards',
      'submissionGuidelines': 'Test guidelines',
      'link': 'https://example.com',
    };
  }

  /// Создать мок отчет
  static Map<String, dynamic> createReport({
    String? id,
    String? title,
    String? severity,
    String? status,
  }) {
    return {
      'id': id ?? '1',
      'title': title ?? 'Test Report',
      'programName': 'Test Program',
      'severity': severity ?? 'High',
      'status': status ?? 'Submitted',
      'description': 'Test description',
      'poc': 'Test PoC',
      'submittedDate': DateTime.now().toIso8601String(),
      'lastUpdated': DateTime.now().toIso8601String(),
    };
  }

  /// Создать мок OSINT результат
  static Map<String, dynamic> createOsintResult({
    String? title,
    String? type,
  }) {
    return {
      'title': title ?? 'Test OSINT Result',
      'type': type ?? 'domain',
      'description': 'Test description',
      'data': {'key': 'value'},
      'link': 'https://example.com',
    };
  }

  /// Создать список мок программ
  static List<Map<String, dynamic>> createProgramsList(int count) {
    return List.generate(count, (index) => createProgram(
      id: (index + 1).toString(),
      name: 'Program ${index + 1}',
    ));
  }

  /// Создать список мок отчетов
  static List<Map<String, dynamic>> createReportsList(int count) {
    return List.generate(count, (index) => createReport(
      id: (index + 1).toString(),
      title: 'Report ${index + 1}',
    ));
  }
}

