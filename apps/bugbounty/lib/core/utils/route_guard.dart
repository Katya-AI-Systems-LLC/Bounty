import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';

/// Защита маршрутов
class RouteGuard {
  /// Проверить, авторизован ли пользователь
  static bool isAuthenticated(GoRouterState state, AuthState authState) {
    return authState.isAuthenticated;
  }

  /// Редирект для неавторизованных пользователей
  static String? redirectIfNotAuthenticated(
    GoRouterState state,
    AuthState authState,
  ) {
    final isLoggingIn = state.matchedLocation == '/login';
    final isSplash = state.matchedLocation == '/splash';

    if (!authState.isAuthenticated && !isLoggingIn && !isSplash) {
      return '/login';
    }

    if (authState.isAuthenticated && isLoggingIn) {
      return '/dashboard';
    }

    return null;
  }
}

