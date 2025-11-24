import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/widgets/loading_widget.dart';
import '../providers/collaboration_provider.dart';
import '../widgets/team_member_card.dart';
import '../widgets/shared_report_card.dart';
import '../widgets/collaboration_chat.dart';

class CollaborationPage extends ConsumerStatefulWidget {
  const CollaborationPage({super.key});

  @override
  ConsumerState<CollaborationPage> createState() => _CollaborationPageState();
}

class _CollaborationPageState extends ConsumerState<CollaborationPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final collaborationState = ref.watch(collaborationProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Collaboration'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.people), text: 'Team'),
            Tab(icon: Icon(Icons.share), text: 'Shared'),
            Tab(icon: Icon(Icons.chat), text: 'Chat'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Team Members Tab
          collaborationState.isLoading
              ? const LoadingWidget()
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(collaborationProvider.notifier).loadTeamMembers();
                  },
                  child: collaborationState.teamMembers.isEmpty
                      ? _buildEmptyTeamState(context, theme)
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: collaborationState.teamMembers.length,
                          itemBuilder: (context, index) {
                            final member = collaborationState.teamMembers[index];
                            return TeamMemberCard(member: member)
                                .animate()
                                .fadeIn(duration: 300.ms, delay: (index * 50).ms)
                                .slideX(begin: 0.1);
                          },
                        ),
                ),

          // Shared Reports Tab
          collaborationState.isLoading
              ? const LoadingWidget()
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(collaborationProvider.notifier).loadSharedReports();
                  },
                  child: collaborationState.sharedReports.isEmpty
                      ? _buildEmptySharedState(context, theme)
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: collaborationState.sharedReports.length,
                          itemBuilder: (context, index) {
                            final report = collaborationState.sharedReports[index];
                            return SharedReportCard(report: report)
                                .animate()
                                .fadeIn(duration: 300.ms, delay: (index * 50).ms)
                                .slideX(begin: 0.1);
                          },
                        ),
                ),

          // Chat Tab
          CollaborationChat(
            messages: collaborationState.messages,
            onSendMessage: (message) {
              ref.read(collaborationProvider.notifier).sendMessage(message);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyTeamState(BuildContext context, ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline,
            size: 80,
            color: theme.primaryColor.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            'No Team Members',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48.0),
            child: Text(
              'Invite team members to collaborate on bug bounty reports',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              // TODO: Show invite dialog
            },
            icon: const Icon(Icons.person_add),
            label: const Text('Invite Member'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptySharedState(BuildContext context, ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.share_outlined,
            size: 80,
            color: theme.primaryColor.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            'No Shared Reports',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48.0),
            child: Text(
              'Share reports with your team for collaboration',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

