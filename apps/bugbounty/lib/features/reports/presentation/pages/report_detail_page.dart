import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/severity_badge.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/utils/date_formatter.dart';
import '../providers/reports_provider.dart';
import '../widgets/report_timeline.dart';
import '../../domain/entities/report.dart';

class ReportDetailPage extends ConsumerWidget {
  final String reportId;

  const ReportDetailPage({
    super.key,
    required this.reportId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportAsync = ref.watch(reportProvider(reportId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () async {
              final report = ref.read(reportProvider(reportId).value);
              if (report != null) {
                await Share.share(
                  '${report.title}\n\n${report.description}',
                  subject: report.title,
                );
              }
            },
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit),
                    SizedBox(width: 8),
                    Text('Edit'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Delete', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 'edit') {
                // TODO: Navigate to edit page
              } else if (value == 'delete') {
                _showDeleteDialog(context, ref);
              }
            },
          ),
        ],
      ),
      body: reportAsync.when(
        data: (report) {
          if (report == null) {
            return const Center(
              child: Text('Report not found'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Card
                _buildHeaderCard(context, report),
                const SizedBox(height: 24),

                // Timeline
                ReportTimeline(report: report),
                const SizedBox(height: 24),

                // Description
                _buildSection(
                  context,
                  'Description',
                  MarkdownBody(data: report.description),
                ),
                const SizedBox(height: 24),

                // Steps to Reproduce
                _buildSection(
                  context,
                  'Steps to Reproduce',
                  MarkdownBody(data: report.stepsToReproduce),
                ),
                const SizedBox(height: 24),

                // Proof of Concept
                if (report.proofOfConcept != null && report.proofOfConcept!.isNotEmpty)
                  _buildSection(
                    context,
                    'Proof of Concept',
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[900],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: SelectableText(
                        report.proofOfConcept!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ),
                  ),
                if (report.proofOfConcept != null && report.proofOfConcept!.isNotEmpty)
                  const SizedBox(height: 24),

                // Impact
                _buildSection(
                  context,
                  'Impact',
                  MarkdownBody(data: report.impact),
                ),
                const SizedBox(height: 24),

                // Recommendations
                if (report.recommendations != null && report.recommendations!.isNotEmpty)
                  _buildSection(
                    context,
                    'Recommendations',
                    MarkdownBody(data: report.recommendations!),
                  ),
                if (report.recommendations != null && report.recommendations!.isNotEmpty)
                  const SizedBox(height: 24),

                // Comments Section
                _buildSection(
                  context,
                  'Comments',
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Text('No comments yet'),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const LoadingWidget(message: 'Loading report...'),
        error: (error, stack) => ErrorDisplayWidget(
          message: error.toString(),
          onRetry: () {
            ref.invalidate(reportProvider(reportId));
          },
        ),
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, Report report) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    report.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SeverityBadge(severity: report.severity),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildInfoChip(
                  context,
                  Icons.folder_outlined,
                  report.programName,
                ),
                StatusBadge(status: report.status),
                if (report.bounty != null)
                  _buildInfoChip(
                    context,
                    Icons.attach_money,
                    report.bounty!,
                    color: AppTheme.successColor,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Created: ${DateFormatter.formatDateTime(report.createdAt)}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: content,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoChip(
    BuildContext context,
    IconData icon,
    String label, {
    Color? color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: (color ?? Colors.blue).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color ?? Colors.blue),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color ?? Colors.blue,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Report'),
        content: const Text('Are you sure you want to delete this report? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              // TODO: Implement delete
              Navigator.pop(context);
              if (context.mounted) {
                context.pop();
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
