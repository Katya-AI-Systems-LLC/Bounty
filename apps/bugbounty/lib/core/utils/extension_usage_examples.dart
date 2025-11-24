/// Примеры использования расширений
/// 
/// Этот файл содержит примеры использования различных расширений,
/// созданных для улучшения работы с кодом.

// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import '../extensions/extensions.dart';

class ExtensionUsageExamples {
  // Примеры использования String расширений
  void stringExamples() {
    final text = 'Hello World';
    
    // Проверка на пустоту
    if (text.isNotEmpty) {
      // ...
    }
    
    // Преобразование в различные форматы
    final capitalized = text.capitalize;
    final camelCase = text.toCamelCase;
    final snakeCase = text.toSnakeCase;
    
    // Валидация
    final isValidEmail = 'test@example.com'.isValidEmail;
    final isValidUrl = 'https://example.com'.isValidUrl;
  }

  // Примеры использования List расширений
  void listExamples() {
    final list = [1, 2, 3, 4, 5];
    
    // Безопасные операции
    final first = list.firstOrNull;
    final last = list.lastOrNull;
    
    // Группировка
    final grouped = list.groupBy((item) => item % 2 == 0 ? 'even' : 'odd');
    
    // Разделение на части
    final chunks = list.chunked(2);
    
    // Удаление дубликатов
    final unique = list.distinct;
  }

  // Примеры использования Future расширений
  void futureExamples() async {
    final future = Future.value(42);
    
    // Обработка результата
    final result = await future.map((value) => value * 2);
    
    // Обработка ошибок
    final safeResult = await future.catchError((error) => 0);
    
    // Таймаут
    final withTimeout = await future.timeout(
      const Duration(seconds: 5),
      onTimeout: () => 0,
    );
  }

  // Примеры использования BuildContext расширений
  void buildContextExamples(BuildContext context) {
    // Навигация
    context.push('/details');
    context.pop();
    
    // Показ диалогов
    context.showSnackBar('Message');
    context.showDialog(AlertDialog(title: const Text('Title')));
    
    // Получение данных
    final theme = context.theme;
    final mediaQuery = context.mediaQuery;
    final locale = context.locale;
  }

  // Примеры использования Widget расширений
  void widgetExamples() {
    final widget = const Text('Hello');
    
    // Обертки
    final withPadding = widget.padding(const EdgeInsets.all(8));
    final withMargin = widget.margin(const EdgeInsets.all(8));
    final centered = widget.center;
    
    // Условное отображение
    final conditional = widget.ifCondition(true);
  }

  // Примеры использования Color расширений
  void colorExamples() {
    final color = Colors.blue;
    
    // Манипуляции с цветом
    final lighter = color.lighten(0.2);
    final darker = color.darken(0.2);
    final withOpacity = color.withOpacity(0.5);
    
    // Преобразование
    final hex = color.toHex;
    final rgb = color.toRgbString;
  }

  // Примеры использования DateTime расширений
  void dateTimeExamples() {
    final date = DateTime.now();
    
    // Форматирование
    final formatted = date.toIso8601String;
    final readable = date.toReadableString;
    
    // Проверки
    final isToday = date.isToday;
    final isYesterday = date.isYesterday;
    final isThisWeek = date.isThisWeek;
    
    // Манипуляции
    final tomorrow = date.addDays(1);
    final lastWeek = date.subtractDays(7);
  }

  // Примеры использования Result расширений
  void resultExamples() {
    final success = Success(42);
    final failure = ResultFailure(message: 'Error');
    
    // Проверка результата
    if (success.isSuccess) {
      final value = success.dataOrNull;
    }
    
    // Преобразование
    final doubled = success.map((value) => value * 2);
    
    // Обработка
    final result = success.fold(
      onSuccess: (data) => 'Success: $data',
      onFailure: (message, code, error) => 'Error: $message',
    );
  }

  // Примеры использования Uri расширений
  void uriExamples() {
    final uri = Uri.parse('https://example.com?param=value');
    
    // Манипуляции с параметрами
    final withParam = uri.addQueryParameter('new', 'value');
    final withoutParam = uri.removeQueryParameter('param');
    
    // Проверки
    final isHttps = uri.isHttps;
    final domain = uri.domain;
  }

  // Примеры использования RegExp расширений
  void regExpExamples() {
    final regex = RegExp(r'\d+');
    final text = '123abc456';
    
    // Поиск совпадений
    final matches = regex.findAllMatches(text);
    final firstMatch = regex.findFirstMatch(text);
    
    // Проверка
    final hasMatch = regex.hasMatchIn(text);
  }
}

