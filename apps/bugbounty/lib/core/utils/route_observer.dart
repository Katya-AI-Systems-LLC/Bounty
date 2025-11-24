import 'package:flutter/material.dart';
import '../analytics/analytics_service.dart';

/// Наблюдатель маршрутов для аналитики
class AppRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  final AnalyticsService _analytics;

  AppRouteObserver(this._analytics);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _onRouteChanged(route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute != null) {
      _onRouteChanged(newRoute);
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    if (previousRoute != null) {
      _onRouteChanged(previousRoute);
    }
  }

  void _onRouteChanged(Route<dynamic> route) {
    final routeName = route.settings.name;
    if (routeName != null) {
      _analytics.logScreenView(routeName);
    }
  }
}

