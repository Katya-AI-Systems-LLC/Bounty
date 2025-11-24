/// Роутер для Quantum AI страниц
library app_router_quantum_ai;

import 'package:go_router/go_router.dart';
import '../../features/quantum/presentation/pages/quantum_dashboard_page.dart';
import '../../features/ai-driven/presentation/pages/ai_dashboard_page.dart';
import '../../features/web3-6/presentation/pages/web3_6_dashboard_page.dart';
import '../../features/gen-ai/presentation/pages/gen_ai_dashboard_page.dart';

/// Роуты для Quantum AI
final quantumAIRoutes = [
  GoRoute(
    path: '/quantum',
    name: 'quantum',
    builder: (context, state) => const QuantumDashboardPage(),
  ),
  GoRoute(
    path: '/ai-driven',
    name: 'ai-driven',
    builder: (context, state) => const AIDashboardPage(),
  ),
  GoRoute(
    path: '/web3-6',
    name: 'web3-6',
    builder: (context, state) => const Web36DashboardPage(),
  ),
  GoRoute(
    path: '/gen-ai',
    name: 'gen-ai',
    builder: (context, state) => const GenAIDashboardPage(),
  ),
];

