import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Помощник для локализации
class LocalizationHelper {
  static Locale _currentLocale = const Locale('en', 'US');
  static Locale get currentLocale => _currentLocale;

  static void setLocale(Locale locale) {
    _currentLocale = locale;
    Intl.defaultLocale = locale.toString();
  }

  /// Форматировать дату согласно локали
  static String formatDate(DateTime date, {String? pattern}) {
    final formatter = DateFormat(pattern ?? 'yyyy-MM-dd', _currentLocale.toString());
    return formatter.format(date);
  }

  /// Форматировать время согласно локали
  static String formatTime(DateTime date, {String? pattern}) {
    final formatter = DateFormat(pattern ?? 'HH:mm', _currentLocale.toString());
    return formatter.format(date);
  }

  /// Форматировать валюту согласно локали
  static String formatCurrency(double amount, {String? currencyCode}) {
    final formatter = NumberFormat.currency(
      locale: _currentLocale.toString(),
      symbol: currencyCode ?? '\$',
    );
    return formatter.format(amount);
  }

  /// Форматировать число согласно локали
  static String formatNumber(num number) {
    final formatter = NumberFormat.decimalPattern(_currentLocale.toString());
    return formatter.format(number);
  }

  /// Получить направление текста
  static TextDirection getTextDirection() {
    return _currentLocale.languageCode == 'ar' ||
            _currentLocale.languageCode == 'he' ||
            _currentLocale.languageCode == 'fa'
        ? TextDirection.rtl
        : TextDirection.ltr;
  }
}

