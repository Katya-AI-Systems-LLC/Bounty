import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/programs/presentation/pages/programs_page.dart';
import '../../features/programs/presentation/pages/program_detail_page.dart';
import '../../features/reports/presentation/pages/reports_page.dart';
import '../../features/reports/presentation/pages/report_detail_page.dart';
import '../../features/reports/presentation/pages/create_report_page.dart';
import '../../features/osint/presentation/pages/osint_page.dart';
import '../../features/osint/presentation/pages/osint_tools_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/realtime/presentation/pages/realtime_dashboard_page.dart';
import '../../features/ai_assistant/presentation/pages/ai_assistant_page.dart';
import '../../features/automation/presentation/pages/automation_dashboard_page.dart';
import '../../features/advanced_osint/presentation/pages/advanced_osint_page.dart';
import '../../features/collaboration/presentation/pages/collaboration_page.dart';
import '../../features/analytics/presentation/pages/analytics_dashboard_page.dart';
import '../../features/integrations/presentation/pages/integrations_page.dart';
import '../../features/backup/presentation/pages/backup_page.dart';
import '../../features/blockchain/presentation/pages/blockchain_page.dart';
import '../../features/kanban/presentation/pages/kanban_page.dart';
import '../../features/sprints/presentation/pages/sprints_page.dart';
import '../providers/auth_provider.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final isAuthenticated = authState.isAuthenticated;
      final isLoggingIn = state.matchedLocation == '/login';

      if (!isAuthenticated && !isLoggingIn && state.matchedLocation != '/splash') {
        return '/login';
      }

      if (isAuthenticated && isLoggingIn) {
        return '/dashboard';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: '/programs',
        builder: (context, state) => const ProgramsPage(),
        routes: [
          GoRoute(
            path: ':id',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return ProgramDetailPage(programId: id);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/reports',
        builder: (context, state) => const ReportsPage(),
        routes: [
          GoRoute(
            path: 'create',
            builder: (context, state) {
              final programId = state.uri.queryParameters['program'];
              return const CreateReportPage();
            },
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return ReportDetailPage(reportId: id);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/osint',
        builder: (context, state) => const OSINTPage(),
        routes: [
          GoRoute(
            path: 'tools',
            builder: (context, state) {
              final query = state.uri.queryParameters['query'];
              final tool = state.uri.queryParameters['tool'];
              return OSINTToolsPage(query: query, tool: tool);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: '/realtime',
        builder: (context, state) => const RealtimeDashboardPage(),
      ),
      GoRoute(
        path: '/ai-assistant',
        builder: (context, state) => const AiAssistantPage(),
      ),
      GoRoute(
        path: '/automation',
        builder: (context, state) => const AutomationDashboardPage(),
      ),
      GoRoute(
        path: '/advanced-osint',
        builder: (context, state) => const AdvancedOSINTPage(),
      ),
      GoRoute(
        path: '/collaboration',
        builder: (context, state) => const CollaborationPage(),
      ),
      GoRoute(
        path: '/analytics',
        builder: (context, state) => const AnalyticsDashboardPage(),
      ),
      GoRoute(
        path: '/integrations',
        builder: (context, state) => const IntegrationsPage(),
      ),
      GoRoute(
        path: '/backup',
        builder: (context, state) => const BackupPage(),
      ),
      GoRoute(
        path: '/blockchain',
        builder: (context, state) => const BlockchainPage(),
      ),
      GoRoute(
        path: '/kanban',
        builder: (context, state) => const KanbanPage(),
      ),
      GoRoute(
        path: '/sprints',
        builder: (context, state) => const SprintsPage(),
      ),
    ],
  );
});
