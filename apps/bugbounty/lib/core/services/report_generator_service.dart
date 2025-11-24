import 'dart:async';
import '../utils/result.dart';
import '../cache/cache_manager.dart';

/// Сервис для генерации отчетов о багах
class ReportGeneratorService {
  final CacheManager _cacheManager;

  ReportGeneratorService({
    required CacheManager cacheManager,
  }) : _cacheManager = cacheManager;

  /// Генерация отчета в формате Markdown
  Future<Result<String>> generateMarkdownReport({
    required Map<String, dynamic> reportData,
  }) async {
    try {
      final buffer = StringBuffer();

      // Заголовок
      buffer.writeln('# ${reportData['title'] ?? 'Bug Report'}');
      buffer.writeln();

      // Метаданные
      if (reportData['severity'] != null) {
        buffer.writeln('**Severity:** ${reportData['severity']}');
      }
      if (reportData['status'] != null) {
        buffer.writeln('**Status:** ${reportData['status']}');
      }
      if (reportData['reporter'] != null) {
        buffer.writeln('**Reporter:** ${reportData['reporter']}');
      }
      if (reportData['date'] != null) {
        buffer.writeln('**Date:** ${reportData['date']}');
      }
      buffer.writeln();

      // Описание
      if (reportData['description'] != null) {
        buffer.writeln('## Description');
        buffer.writeln();
        buffer.writeln(reportData['description']);
        buffer.writeln();
      }

      // Шаги воспроизведения
      if (reportData['steps'] != null) {
        buffer.writeln('## Steps to Reproduce');
        buffer.writeln();
        final steps = reportData['steps'] as List;
        for (int i = 0; i < steps.length; i++) {
          buffer.writeln('${i + 1}. ${steps[i]}');
        }
        buffer.writeln();
      }

      // Ожидаемое поведение
      if (reportData['expected'] != null) {
        buffer.writeln('## Expected Behavior');
        buffer.writeln();
        buffer.writeln(reportData['expected']);
        buffer.writeln();
      }

      // Фактическое поведение
      if (reportData['actual'] != null) {
        buffer.writeln('## Actual Behavior');
        buffer.writeln();
        buffer.writeln(reportData['actual']);
        buffer.writeln();
      }

      // Доказательства
      if (reportData['proof'] != null) {
        buffer.writeln('## Proof of Concept');
        buffer.writeln();
        if (reportData['proof'] is String) {
          buffer.writeln('```');
          buffer.writeln(reportData['proof']);
          buffer.writeln('```');
        } else {
          buffer.writeln(reportData['proof']);
        }
        buffer.writeln();
      }

      // Влияние
      if (reportData['impact'] != null) {
        buffer.writeln('## Impact');
        buffer.writeln();
        buffer.writeln(reportData['impact']);
        buffer.writeln();
      }

      // Рекомендации
      if (reportData['recommendations'] != null) {
        buffer.writeln('## Recommendations');
        buffer.writeln();
        final recommendations = reportData['recommendations'] as List;
        for (final rec in recommendations) {
          buffer.writeln('- $rec');
        }
        buffer.writeln();
      }

      // Дополнительная информация
      if (reportData['additional'] != null) {
        buffer.writeln('## Additional Information');
        buffer.writeln();
        buffer.writeln(reportData['additional']);
        buffer.writeln();
      }

      return success(buffer.toString());
    } catch (e) {
      return failure('Failed to generate markdown report: ${e.toString()}');
    }
  }

  /// Генерация отчета в формате HTML
  Future<Result<String>> generateHtmlReport({
    required Map<String, dynamic> reportData,
  }) async {
    try {
      final buffer = StringBuffer();

      buffer.writeln('<!DOCTYPE html>');
      buffer.writeln('<html>');
      buffer.writeln('<head>');
      buffer.writeln('<meta charset="UTF-8">');
      buffer.writeln('<title>${reportData['title'] ?? 'Bug Report'}</title>');
      buffer.writeln('<style>');
      buffer.writeln(_getReportStyles());
      buffer.writeln('</style>');
      buffer.writeln('</head>');
      buffer.writeln('<body>');

      // Заголовок
      buffer.writeln('<h1>${reportData['title'] ?? 'Bug Report'}</h1>');

      // Метаданные
      buffer.writeln('<div class="metadata">');
      if (reportData['severity'] != null) {
        buffer.writeln('<p><strong>Severity:</strong> ${reportData['severity']}</p>');
      }
      if (reportData['status'] != null) {
        buffer.writeln('<p><strong>Status:</strong> ${reportData['status']}</p>');
      }
      if (reportData['reporter'] != null) {
        buffer.writeln('<p><strong>Reporter:</strong> ${reportData['reporter']}</p>');
      }
      if (reportData['date'] != null) {
        buffer.writeln('<p><strong>Date:</strong> ${reportData['date']}</p>');
      }
      buffer.writeln('</div>');

      // Описание
      if (reportData['description'] != null) {
        buffer.writeln('<h2>Description</h2>');
        buffer.writeln('<p>${reportData['description']}</p>');
      }

      // Шаги воспроизведения
      if (reportData['steps'] != null) {
        buffer.writeln('<h2>Steps to Reproduce</h2>');
        buffer.writeln('<ol>');
        final steps = reportData['steps'] as List;
        for (final step in steps) {
          buffer.writeln('<li>$step</li>');
        }
        buffer.writeln('</ol>');
      }

      // Остальные секции аналогично...

      buffer.writeln('</body>');
      buffer.writeln('</html>');

      return success(buffer.toString());
    } catch (e) {
      return failure('Failed to generate HTML report: ${e.toString()}');
    }
  }

  /// Генерация отчета в формате JSON
  Future<Result<String>> generateJsonReport({
    required Map<String, dynamic> reportData,
  }) async {
    try {
      final json = reportData;
      return success(json.toString());
    } catch (e) {
      return failure('Failed to generate JSON report: ${e.toString()}');
    }
  }

  /// Стили для HTML отчета
  String _getReportStyles() {
    return '''
      body {
        font-family: Arial, sans-serif;
        max-width: 800px;
        margin: 0 auto;
        padding: 20px;
        line-height: 1.6;
      }
      h1 {
        color: #333;
        border-bottom: 2px solid #333;
        padding-bottom: 10px;
      }
      h2 {
        color: #555;
        margin-top: 30px;
      }
      .metadata {
        background: #f4f4f4;
        padding: 15px;
        border-radius: 5px;
        margin: 20px 0;
      }
      code {
        background: #f4f4f4;
        padding: 2px 5px;
        border-radius: 3px;
      }
      pre {
        background: #f4f4f4;
        padding: 10px;
        border-radius: 5px;
        overflow-x: auto;
      }
    ''';
  }
}

