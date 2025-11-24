import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/confirmation_dialog_advanced.dart';
import '../providers/backup_provider.dart';
import '../widgets/backup_file_card.dart';

class BackupPage extends ConsumerStatefulWidget {
  const BackupPage({super.key});

  @override
  ConsumerState<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends ConsumerState<BackupPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(backupProvider.notifier).loadBackups();
    });
  }

  Future<void> _createBackup() async {
    final result = await ref.read(backupProvider.notifier).createBackup();
    if (result.isSuccess && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Backup created successfully')),
      );
    } else if (mounted) {
      final errorMsg = result.fold(
        onSuccess: (_) => 'Unknown error',
        onFailure: (message, _, __) => message,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to create backup: $errorMsg')),
      );
    }
  }

  Future<void> _restoreBackup(String filePath) async {
    final confirmed = await ConfirmationDialogAdvanced.show(
      context,
      title: 'Restore Backup',
      message: 'Are you sure you want to restore this backup? This will replace all current data.',
      confirmText: 'Restore',
      cancelText: 'Cancel',
      isDestructive: true,
      icon: Icons.restore,
    );

    if (confirmed == true) {
      final result = await ref.read(backupProvider.notifier).restoreBackup(filePath);
      if (result.isSuccess && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Backup restored successfully')),
        );
      } else if (mounted) {
        final errorMsg = result.fold(
          onSuccess: (_) => 'Unknown error',
          onFailure: (message, _, __) => message,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to restore backup: $errorMsg')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final backupState = ref.watch(backupProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Backup & Restore'),
        actions: [
          IconButton(
            icon: const Icon(Icons.backup),
            onPressed: _createBackup,
            tooltip: 'Create Backup',
          ),
        ],
      ),
      body: backupState.isLoading
          ? const LoadingWidget()
          : backupState.hasError
              ? ErrorWidget(message: backupState.errorMessage ?? 'Unknown error')
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(backupProvider.notifier).loadBackups();
                  },
                  child: backupState.backups.isEmpty
                      ? _buildEmptyState(context, theme)
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: backupState.backups.length,
                          itemBuilder: (context, index) {
                            final backup = backupState.backups[index];
                            return BackupFileCard(
                              backup: backup,
                              onRestore: () => _restoreBackup(backup.path),
                            )
                                .animate()
                                .fadeIn(duration: 300.ms, delay: (index * 50).ms)
                                .slideX(begin: 0.1);
                          },
                        ),
                ),
    );
  }

  Widget _buildEmptyState(BuildContext context, ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.backup_outlined,
            size: 80,
            color: theme.primaryColor.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            'No Backups',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48.0),
            child: Text(
              'Create a backup to protect your data',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _createBackup,
            icon: const Icon(Icons.backup),
            label: const Text('Create Backup'),
          ),
        ],
      ),
    );
  }
}

