import 'package:go_router/go_router.dart';

/// Обработчик deep links
class DeepLinkHandler {
  final GoRouter router;

  DeepLinkHandler(this.router);

  /// Обработать deep link
  Future<bool> handleDeepLink(Uri uri) async {
    try {
      final path = uri.path;
      final queryParams = uri.queryParameters;

      // Обработка различных типов deep links
      if (path.startsWith('/reports/')) {
        final reportId = path.split('/reports/')[1];
        router.go('/reports/$reportId');
        return true;
      } else if (path.startsWith('/programs/')) {
        final programId = path.split('/programs/')[1];
        router.go('/programs/$programId');
        return true;
      } else if (path == '/reports/create') {
        final programId = queryParams['program'];
        if (programId != null) {
          router.go('/reports/create?program=$programId');
        } else {
          router.go('/reports/create');
        }
        return true;
      }

      // Fallback to default route
      router.go(path);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Обработать универсальную ссылку
  Future<bool> handleUniversalLink(String link) async {
    try {
      final uri = Uri.parse(link);
      return await handleDeepLink(uri);
    } catch (e) {
      return false;
    }
  }
}

