import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/services/backup_service.dart';
import '../../../../core/utils/result.dart';
import '../models/backup_file.dart';

part 'backup_provider.freezed.dart';

@freezed
class BackupState with _$BackupState {
  const factory BackupState({
    @Default([]) List<BackupFile> backups,
    @Default(false) bool isLoading,
    @Default(false) bool hasError,
    String? errorMessage,
  }) = _BackupState;
}

class BackupNotifier extends StateNotifier<BackupState> {
  final BackupService _backupService;

  BackupNotifier(this._backupService) : super(const BackupState());

  Future<Result<String>> createBackup() async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      final result = await _backupService.createBackup();
      if (result.isSuccess) {
        await loadBackups();
        state = state.copyWith(isLoading: false);
        return result;
      } else {
        final errorMsg = result.fold(
          onSuccess: (_) => '',
          onFailure: (message, _, __) => message,
        );
        state = state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: errorMsg,
        );
        return result;
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
      return failure(e.toString());
    }
  }

  Future<void> loadBackups() async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      final result = await _backupService.getBackupFiles();
      if (result.isSuccess) {
        final backupFiles = result.dataOrNull ?? [];
        final backups = backupFiles.map((file) {
          return BackupFile(
            path: file.path,
            name: file.name,
            size: file.size,
            modified: file.modified,
            formattedSize: file.formattedSize,
          );
        }).toList();

        state = state.copyWith(
          backups: backups,
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: result.errorMessage,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<Result<void>> restoreBackup(String filePath) async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      final result = await _backupService.restoreBackup(filePath);
      if (result.isSuccess) {
        state = state.copyWith(isLoading: false);
        return result;
      } else {
        final errorMsg = result.fold(
          onSuccess: (_) => '',
          onFailure: (message, _, __) => message,
        );
        state = state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: errorMsg,
        );
        return result;
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      );
      return failure(e.toString());
    }
  }

  Future<Result<void>> shareBackup(String filePath) async {
    try {
      final result = await _backupService.shareBackup(filePath);
      return result;
    } catch (e) {
      return failure(e.toString());
    }
  }

  Future<Result<void>> deleteBackup(String filePath) async {
    try {
      final result = await _backupService.deleteBackup(filePath);
      if (result.isSuccess) {
        await loadBackups();
      }
      return result;
    } catch (e) {
      return failure(e.toString());
    }
  }
}

final backupProvider = StateNotifierProvider<BackupNotifier, BackupState>((ref) {
  final backupService = ref.watch(backupServiceProvider);
  return BackupNotifier(backupService);
});

