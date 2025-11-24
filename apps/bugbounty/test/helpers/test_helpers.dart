import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Помощники для тестирования
class TestHelpers {
  /// Создать тестовый виджет с Riverpod
  static Widget createTestWidget({
    required Widget child,
    List<Override>? overrides,
  }) {
    return ProviderScope(
      overrides: overrides ?? [],
      child: MaterialApp(
        home: Scaffold(body: child),
      ),
    );
  }

  /// Найти виджет по типу
  static T findWidget<T>(WidgetTester tester) {
    return tester.widget<T>(find.byType(T));
  }

  /// Найти виджет по ключу
  static T findWidgetByKey<T>(WidgetTester tester, Key key) {
    return tester.widget<T>(find.byKey(key));
  }

  /// Найти текст
  static Finder findText(String text) {
    return find.text(text);
  }

  /// Найти виджет по типу и тексту
  static Finder findWidgetByText(Type type, String text) {
    return find.byWidgetPredicate(
      (widget) => widget.runtimeType == type && widget.toString().contains(text),
    );
  }

  /// Тапнуть по виджету
  static Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  /// Ввести текст
  static Future<void> enterText(
    WidgetTester tester,
    Finder finder,
    String text,
  ) async {
    await tester.enterText(finder, text);
    await tester.pumpAndSettle();
  }

  /// Прокрутить до виджета
  static Future<void> scrollUntilVisible(
    WidgetTester tester,
    Finder finder,
    double delta,
  ) async {
    await tester.scrollUntilVisible(finder, delta, scrollable: find.byType(Scrollable));
    await tester.pumpAndSettle();
  }

  /// Дождаться появления виджета
  static Future<void> waitFor(
    WidgetTester tester,
    Finder finder, {
    Duration timeout = const Duration(seconds: 5),
  }) async {
    await tester.pumpAndSettle();
    expect(finder, findsOneWidget);
  }

  /// Создать мок данные
  static Map<String, dynamic> createMockData({
    Map<String, dynamic>? additional,
  }) {
    return {
      'id': '1',
      'name': 'Test',
      'value': 100,
      ...?additional,
    };
  }
}

/// Расширения для тестирования
extension WidgetTesterExtensions on WidgetTester {
  /// Найти виджет по типу
  T findWidget<T>() {
    return widget<T>(find.byType(T));
  }

  /// Найти виджет по ключу
  T findWidgetByKey<T>(Key key) {
    return widget<T>(find.byKey(key));
  }

  /// Тапнуть и подождать
  Future<void> tapAndSettle(Finder finder) async {
    await tap(finder);
    await pumpAndSettle();
  }

  /// Ввести текст и подождать
  Future<void> enterTextAndSettle(Finder finder, String text) async {
    await enterText(finder, text);
    await pumpAndSettle();
  }
}

