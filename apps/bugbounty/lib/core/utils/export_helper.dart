import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class ExportHelper {
  /// Экспорт данных в JSON
  static Future<String> exportToJson(Map<String, dynamic> data) async {
    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(data);
  }

  /// Экспорт данных в CSV
  static Future<String> exportToCsv(List<Map<String, dynamic>> data) async {
    if (data.isEmpty) return '';

    final headers = data.first.keys.join(',');
    final rows = data.map((row) {
      return row.values.map((value) {
        final str = value.toString();
        // Escape commas and quotes
        if (str.contains(',') || str.contains('"')) {
          return '"${str.replaceAll('"', '""')}"';
        }
        return str;
      }).join(',');
    }).join('\n');

    return '$headers\n$rows';
  }

  /// Экспорт данных в Markdown таблицу
  static Future<String> exportToMarkdownTable(
    List<Map<String, dynamic>> data,
  ) async {
    if (data.isEmpty) return '';

    final headers = data.first.keys.toList();
    final headerRow = '| ${headers.join(' | ')} |';
    final separatorRow = '| ${headers.map((_) => '---').join(' | ')} |';
    final rows = data.map((row) {
      return '| ${headers.map((h) => row[h]?.toString() ?? '').join(' | ')} |';
    }).join('\n');

    return '$headerRow\n$separatorRow\n$rows';
  }

  /// Сохранить файл и поделиться
  static Future<void> shareFile({
    required String content,
    required String filename,
    required String mimeType,
  }) async {
    try {
      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/$filename');
      await file.writeAsString(content);

      await Share.shareXFiles(
        [XFile(file.path)],
        mimeType: mimeType,
        subject: filename,
      );
    } catch (e) {
      throw Exception('Failed to share file: $e');
    }
  }

  /// Копировать в буфер обмена
  static Future<void> copyToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  /// Экспорт отчета в различные форматы
  static Future<void> exportReport({
    required Map<String, dynamic> report,
    required String format, // 'json', 'markdown', 'html'
  }) async {
    String content;
    String filename;
    String mimeType;

    switch (format.toLowerCase()) {
      case 'json':
        content = await exportToJson(report);
        filename = 'report_${DateTime.now().millisecondsSinceEpoch}.json';
        mimeType = 'application/json';
        break;
      case 'markdown':
        content = _formatReportAsMarkdown(report);
        filename = 'report_${DateTime.now().millisecondsSinceEpoch}.md';
        mimeType = 'text/markdown';
        break;
      case 'html':
        content = _formatReportAsHtml(report);
        filename = 'report_${DateTime.now().millisecondsSinceEpoch}.html';
        mimeType = 'text/html';
        break;
      default:
        throw Exception('Unsupported format: $format');
    }

    await shareFile(
      content: content,
      filename: filename,
      mimeType: mimeType,
    );
  }

  static String _formatReportAsMarkdown(Map<String, dynamic> report) {
    final buffer = StringBuffer();
    buffer.writeln('# ${report['title'] ?? 'Report'}');
    buffer.writeln();
    buffer.writeln('**Severity:** ${report['severity'] ?? 'N/A'}');
    buffer.writeln('**Status:** ${report['status'] ?? 'N/A'}');
    buffer.writeln();
    buffer.writeln('## Description');
    buffer.writeln();
    buffer.writeln(report['description'] ?? '');
    buffer.writeln();

    if (report['steps'] != null) {
      buffer.writeln('## Steps to Reproduce');
      buffer.writeln();
      final steps = report['steps'] as List;
      for (int i = 0; i < steps.length; i++) {
        buffer.writeln('${i + 1}. ${steps[i]}');
      }
      buffer.writeln();
    }

    if (report['impact'] != null) {
      buffer.writeln('## Impact');
      buffer.writeln();
      buffer.writeln(report['impact']);
      buffer.writeln();
    }

    return buffer.toString();
  }

  static String _formatReportAsHtml(Map<String, dynamic> report) {
    return '''
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>${report['title'] ?? 'Report'}</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; }
    h1 { color: #333; }
    h2 { color: #666; margin-top: 20px; }
    .severity { padding: 5px 10px; border-radius: 4px; display: inline-block; }
    .critical { background: #f44336; color: white; }
    .high { background: #ff9800; color: white; }
    .medium { background: #ffc107; color: black; }
    .low { background: #2196f3; color: white; }
  </style>
</head>
<body>
  <h1>${report['title'] ?? 'Report'}</h1>
  <p><strong>Severity:</strong> <span class="severity ${report['severity']?.toString().toLowerCase() ?? ''}">${report['severity'] ?? 'N/A'}</span></p>
  <p><strong>Status:</strong> ${report['status'] ?? 'N/A'}</p>
  <h2>Description</h2>
  <p>${report['description'] ?? ''}</p>
</body>
</html>
''';
  }
}

