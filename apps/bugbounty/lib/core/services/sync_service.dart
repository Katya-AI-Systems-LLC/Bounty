import 'dart:async';
import 'package:dio/dio.dart';
import '../utils/result.dart';
import '../cache/cache_manager.dart';
import '../network/network_info.dart';

/// Продвинутый сервис синхронизации данных
class SyncService {
  final Dio _dio;
  final CacheManager _cacheManager;
  final NetworkInfo _networkInfo;
  final Map<String, Completer<Result<void>>> _syncOperations = {};
  Timer? _syncTimer;
  bool _isSyncing = false;

  SyncService({
    required Dio dio,
    required CacheManager cacheManager,
    required NetworkInfo networkInfo,
  })  : _dio = dio,
        _cacheManager = cacheManager,
        _networkInfo = networkInfo;

  /// Инициализация сервиса
  Future<void> initialize() {
    // Настроить автоматическую синхронизацию каждые 5 минут
    _syncTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      syncAll();
    });
  }

  /// Синхронизация всех данных
  Future<Result<void>> syncAll() async {
    if (_isSyncing) {
      return failure('Sync already in progress');
    }

    if (!await _networkInfo.isConnected) {
      return failure('No internet connection');
    }

    _isSyncing = true;

    try {
      // Синхронизация различных типов данных
      final results = await Future.wait([
        syncPendingChanges(),
        syncFromServer(),
        syncConflicts(),
      ]);

      final hasErrors = results.any((r) => r.isFailure);
      _isSyncing = false;

      if (hasErrors) {
        return failure('Some sync operations failed');
      }

      return success(null);
    } catch (e) {
      _isSyncing = false;
      return failure('Sync failed: ${e.toString()}');
    }
  }

  /// Синхронизация ожидающих изменений
  Future<Result<void>> syncPendingChanges() async {
    try {
      final pendingChanges = await _cacheManager.get<List<Map<String, dynamic>>>('pending_changes') ?? [];

      if (pendingChanges.isEmpty) {
        return success(null);
      }

      final results = <Result<void>>[];
      for (final change in pendingChanges) {
        final result = await _syncChange(change);
        results.add(result);
      }

      // Удалить успешно синхронизированные изменения
      final successfulChanges = pendingChanges
          .where((change) {
            final index = pendingChanges.indexOf(change);
            return results[index].isSuccess;
          })
          .toList();

      final remainingChanges = pendingChanges
          .where((change) => !successfulChanges.contains(change))
          .toList();

      await _cacheManager.set('pending_changes', remainingChanges);

      final hasErrors = results.any((r) => r.isFailure);
      if (hasErrors) {
        return failure('Some changes failed to sync');
      }

      return success(null);
    } catch (e) {
      return failure('Failed to sync pending changes: ${e.toString()}');
    }
  }

  /// Синхронизация с сервера
  Future<Result<void>> syncFromServer() async {
    try {
      // Получить последнюю дату синхронизации
      final lastSync = await _cacheManager.get<String>('last_sync_date');
      final lastSyncDate = lastSync != null ? DateTime.parse(lastSync) : DateTime(1970);

      // Запросить изменения с сервера
      final response = await _dio.get(
        '/sync/changes',
        queryParameters: {
          'since': lastSyncDate.toIso8601String(),
        },
      );

      final changes = (response.data['changes'] as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();

      // Применить изменения
      for (final change in changes) {
        await _applyChange(change);
      }

      // Обновить дату последней синхронизации
      await _cacheManager.set('last_sync_date', DateTime.now().toIso8601String());

      return success(null);
    } catch (e) {
      return failure('Failed to sync from server: ${e.toString()}');
    }
  }

  /// Синхронизация конфликтов
  Future<Result<void>> syncConflicts() async {
    try {
      final conflicts = await _cacheManager.get<List<Map<String, dynamic>>>('sync_conflicts') ?? [];

      if (conflicts.isEmpty) {
        return success(null);
      }

      // Попытаться разрешить конфликты автоматически
      for (final conflict in conflicts) {
        final resolution = await _resolveConflict(conflict);
        if (resolution.isSuccess) {
          conflicts.remove(conflict);
        }
      }

      await _cacheManager.set('sync_conflicts', conflicts);

      return success(null);
    } catch (e) {
      return failure('Failed to sync conflicts: ${e.toString()}');
    }
  }

  /// Добавить изменение для синхронизации
  Future<void> addChange({
    required String type,
    required String action,
    required Map<String, dynamic> data,
    String? id,
  }) async {
    final change = {
      'id': id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      'type': type,
      'action': action,
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
    };

    final pendingChanges = await _cacheManager.get<List<Map<String, dynamic>>>('pending_changes') ?? [];
    pendingChanges.add(change);
    await _cacheManager.set('pending_changes', pendingChanges);
  }

  /// Синхронизация конкретного изменения
  Future<Result<void>> _syncChange(Map<String, dynamic> change) async {
    try {
      final type = change['type'] as String;
      final action = change['action'] as String;
      final data = change['data'] as Map<String, dynamic>;

      switch (type) {
        case 'report':
          return await _syncReport(action, data);
        case 'program':
          return await _syncProgram(action, data);
        case 'profile':
          return await _syncProfile(action, data);
        default:
          return failure('Unknown change type: $type');
      }
    } catch (e) {
      return failure('Failed to sync change: ${e.toString()}');
    }
  }

  /// Синхронизация отчета
  Future<Result<void>> _syncReport(String action, Map<String, dynamic> data) async {
    try {
      switch (action) {
        case 'create':
          await _dio.post('/reports', data: data);
          break;
        case 'update':
          await _dio.put('/reports/${data['id']}', data: data);
          break;
        case 'delete':
          await _dio.delete('/reports/${data['id']}');
          break;
        default:
          return failure('Unknown action: $action');
      }
      return success(null);
    } catch (e) {
      return failure('Failed to sync report: ${e.toString()}');
    }
  }

  /// Синхронизация программы
  Future<Result<void>> _syncProgram(String action, Map<String, dynamic> data) async {
    try {
      switch (action) {
        case 'create':
          await _dio.post('/programs', data: data);
          break;
        case 'update':
          await _dio.put('/programs/${data['id']}', data: data);
          break;
        case 'delete':
          await _dio.delete('/programs/${data['id']}');
          break;
        default:
          return failure('Unknown action: $action');
      }
      return success(null);
    } catch (e) {
      return failure('Failed to sync program: ${e.toString()}');
    }
  }

  /// Синхронизация профиля
  Future<Result<void>> _syncProfile(String action, Map<String, dynamic> data) async {
    try {
      switch (action) {
        case 'update':
          await _dio.put('/profile', data: data);
          break;
        default:
          return failure('Unknown action: $action');
      }
      return success(null);
    } catch (e) {
      return failure('Failed to sync profile: ${e.toString()}');
    }
  }

  /// Применить изменение
  Future<void> _applyChange(Map<String, dynamic> change) async {
    // Применить изменение к локальному кэшу
    final type = change['type'] as String;
    final action = change['action'] as String;
    final data = change['data'] as Map<String, dynamic>;

    // Здесь должна быть логика применения изменений
    // к локальному хранилищу
  }

  /// Разрешить конфликт
  Future<Result<void>> _resolveConflict(Map<String, dynamic> conflict) async {
    // Попытка автоматического разрешения конфликта
    // В реальном приложении это может быть более сложная логика
    return success(null);
  }

  /// Получить статус синхронизации
  bool get isSyncing => _isSyncing;

  /// Очистка ресурсов
  void dispose() {
    _syncTimer?.cancel();
  }
}

