import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'date_formatter.dart';
import 'validators.dart';

extension DateTimeExtension on DateTime {
  String toRelativeTime() {
    return DateFormatter.relativeTime(this);
  }

  String toFormattedDate() {
    return DateFormatter.formatDate(this);
  }

  String toFormattedDateTime() {
    return DateFormatter.formatDateTime(this);
  }
}

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }

  bool isValidEmail() {
    return Validators.email(this) == null;
  }

  bool isValidUrl() {
    return Validators.url(this) == null;
  }

  bool isValidDomain() {
    return Validators.domain(this) == null;
  }

  bool isValidIpAddress() {
    return Validators.ipAddress(this) == null;
  }
}

extension ColorExtension on Color {
  Color darken([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }

  Color lighten([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslLight.toColor();
  }
}

extension BuildContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  double get screenWidth => mediaQuery.size.width;
  double get screenHeight => mediaQuery.size.height;
  bool get isDarkMode => theme.brightness == Brightness.dark;
}
