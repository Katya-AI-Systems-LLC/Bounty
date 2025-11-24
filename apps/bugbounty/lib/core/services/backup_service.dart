import 'dart:async';
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:io';

import '../cache/cache_manager.dart';

/// Сервис для резервного копирования данных
class BackupService {
  final CacheManager _cacheManager;

  BackupService({
    required CacheManager cacheManager,
  }) : _cacheManager = cacheManager;

  /// Создать резервную копию всех данных
  Future<Result<String>> createBackup() async {
    try {
      final backupData = <String, dynamic>{};

      // Экспорт отчетов
      final reports = await _exportReports();
      backupData['reports'] = reports;

      // Экспорт программ
      final programs = await _exportPrograms();
      backupData['programs'] = programs;

      // Экспорт настроек
      final settings = await _exportSettings();
      backupData['settings'] = settings;

      // Экспорт автоматизации
      final automation = await _exportAutomation();
      backupData['automation'] = automation;

      // Экспорт команды
      final team = await _exportTeam();
      backupData['team'] = team;

      // Добавить метаданные
      backupData['metadata'] = {
        'version': '2.0.0',
        'created_at': DateTime.now().toIso8601String(),
        'device': Platform.operatingSystem,
      };

      // Сохранить в файл
      final jsonString = JsonEncoder.withIndent('  ').convert(backupData);
      final file = await _saveBackupFile(jsonString);

      return success(file.path);
    } catch (e) {
      return failure('Failed to create backup: ${e.toString()}');
    }
  }

  /// Восстановить данные из резервной копии
  Future<Result<void>> restoreBackup(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        return failure('Backup file not found');
      }

      final jsonString = await file.readAsString();
      final backupData = jsonDecode(jsonString) as Map<String, dynamic>;

      // Восстановить отчеты
      if (backupData.containsKey('reports')) {
        await _importReports(backupData['reports'] as List);
      }

      // Восстановить программы
      if (backupData.containsKey('programs')) {
        await _importPrograms(backupData['programs'] as List);
      }

      // Восстановить настройки
      if (backupData.containsKey('settings')) {
        await _importSettings(backupData['settings'] as Map);
      }

      // Восстановить автоматизацию
      if (backupData.containsKey('automation')) {
        await _importAutomation(backupData['automation'] as List);
      }

      // Восстановить команду
      if (backupData.containsKey('team')) {
        await _importTeam(backupData['team'] as List);
      }

      return success(null);
    } catch (e) {
      return failure('Failed to restore backup: ${e.toString()}');
    }
  }

  /// Поделиться резервной копией
  Future<Result<void>> shareBackup(String filePath) async {
    try {
      final file = XFile(filePath);
      await Share.shareXFiles(
        [file],
        mimeType: 'application/json',
        subject: 'Bug Bounty Hunter Backup',
      );
      return success(null);
    } catch (e) {
      return failure('Failed to share backup: ${e.toString()}');
    }
  }

  /// Получить список резервных копий
  Future<Result<List<BackupFile>>> getBackupFiles() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final backupDir = Directory('${directory.path}/backups');

      if (!await backupDir.exists()) {
        await backupDir.create(recursive: true);
        return success([]);
      }

      final files = backupDir.listSync()
          .whereType<File>()
          .where((file) => file.path.endsWith('.json'))
          .map((file) => BackupFile(
                path: file.path,
                name: file.path.split('/').last,
                size: file.lengthSync(),
                modified: file.lastModifiedSync(),
              ))
          .toList()
        ..sort((a, b) => b.modified.compareTo(a.modified));

      return success(files);
    } catch (e) {
      return failure('Failed to get backup files: ${e.toString()}');
    }
  }

  /// Удалить резервную копию
  Future<Result<void>> deleteBackup(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }
      return success(null);
    } catch (e) {
      return failure('Failed to delete backup: ${e.toString()}');
    }
  }

  // Приватные методы

  Future<List<Map<String, dynamic>>> _exportReports() async {
    // Экспорт отчетов из кэша
    // TODO: Implement
    return [];
  }

  Future<List<Map<String, dynamic>>> _exportPrograms() async {
    // Экспорт программ из кэша
    // TODO: Implement
    return [];
  }

  Future<Map<String, dynamic>> _exportSettings() async {
    // Экспорт настроек
    // TODO: Implement
    return {};
  }

  Future<List<Map<String, dynamic>>> _exportAutomation() async {
    // Экспорт автоматизации
    // TODO: Implement
    return [];
  }

  Future<List<Map<String, dynamic>>> _exportTeam() async {
    // Экспорт команды
    // TODO: Implement
    return [];
  }

  Future<void> _importReports(List<dynamic> reports) async {
    // Импорт отчетов
    // TODO: Implement
  }

  Future<void> _importPrograms(List<dynamic> programs) async {
    // Импорт программ
    // TODO: Implement
  }

  Future<void> _importSettings(Map<String, dynamic> settings) async {
    // Импорт настроек
    // TODO: Implement
  }

  Future<void> _importAutomation(List<dynamic> automation) async {
    // Импорт автоматизации
    // TODO: Implement
  }

  Future<void> _importTeam(List<dynamic> team) async {
    // Импорт команды
    // TODO: Implement
  }

  Future<File> _saveBackupFile(String content) async {
    final directory = await getApplicationDocumentsDirectory();
    final backupDir = Directory('${directory.path}/backups');

    if (!await backupDir.exists()) {
      await backupDir.create(recursive: true);
    }

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${backupDir.path}/backup_$timestamp.json');
    await file.writeAsString(content);

    return file;
  }
}

class BackupFile {
  final String path;
  final String name;
  final int size;
  final DateTime modified;

  BackupFile({
    required this.path,
    required this.name,
    required this.size,
    required this.modified,
  });

  String get formattedSize {
    if (size < 1024) return '$size B';
    if (size < 1024 * 1024) return '${(size / 1024).toStringAsFixed(1)} KB';
    return '${(size / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}

// Провайдер уже определен в dependency_injection.dart

