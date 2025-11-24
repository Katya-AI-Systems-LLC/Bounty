import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../utils/file_utils.dart';

/// Утилиты для экспорта данных
class ExportUtils {
  /// Экспортировать отчет в Markdown
  static Future<String?> exportReportToMarkdown({
    required String title,
    required String description,
    required String steps,
    required String impact,
    String? poc,
    String? recommendations,
    String? severity,
    String? status,
  }) async {
    try {
      final buffer = StringBuffer();
      buffer.writeln('# $title\n');
      buffer.writeln('**Severity:** $severity');
      buffer.writeln('**Status:** $status\n');
      buffer.writeln('## Description\n');
      buffer.writeln(description);
      buffer.writeln('\n## Steps to Reproduce\n');
      buffer.writeln(steps);
      if (poc != null && poc.isNotEmpty) {
        buffer.writeln('\n## Proof of Concept\n');
        buffer.writeln('```\n$poc\n```');
      }
      buffer.writeln('\n## Impact\n');
      buffer.writeln(impact);
      if (recommendations != null && recommendations.isNotEmpty) {
        buffer.writeln('\n## Recommendations\n');
        buffer.writeln(recommendations);
      }

      return buffer.toString();
    } catch (e) {
      return null;
    }
  }

  /// Сохранить и поделиться файлом
  static Future<bool> saveAndShareFile({
    required String content,
    required String fileName,
    required String mimeType,
  }) async {
    try {
      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/$fileName');
      await file.writeAsString(content);

      await Share.shareXFiles(
        [XFile(file.path)],
        mimeType: mimeType,
      );

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Экспортировать данные в JSON
  static String exportToJson(Map<String, dynamic> data) {
    // TODO: Use json_serializable for proper serialization
    return data.toString();
  }

  /// Экспортировать данные в CSV
  static String exportToCsv(List<Map<String, dynamic>> data) {
    if (data.isEmpty) return '';

    final buffer = StringBuffer();
    final headers = data.first.keys.toList();
    buffer.writeln(headers.join(','));

    for (final row in data) {
      final values = headers.map((h) => row[h]?.toString() ?? '').toList();
      buffer.writeln(values.join(','));
    }

    return buffer.toString();
  }
}

