import 'package:url_launcher/url_launcher.dart';

class ValidationHelperAdvanced {
  /// Валидация URL
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return 'URL is required';
    }

    try {
      final uri = Uri.parse(value);
      if (!uri.hasScheme || (!uri.scheme.startsWith('http'))) {
        return 'URL must start with http:// or https://';
      }
      return null;
    } catch (e) {
      return 'Invalid URL format';
    }
  }

  /// Валидация email
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Invalid email format';
    }

    return null;
  }

  /// Валидация домена
  static String? validateDomain(String? value) {
    if (value == null || value.isEmpty) {
      return 'Domain is required';
    }

    final domainRegex = RegExp(
      r'^([a-zA-Z0-9]([a-zA-Z0-9\-]{0,61}[a-zA-Z0-9])?\.)+[a-zA-Z]{2,}$',
    );

    if (!domainRegex.hasMatch(value)) {
      return 'Invalid domain format';
    }

    return null;
  }

  /// Валидация IP адреса
  static String? validateIpAddress(String? value) {
    if (value == null || value.isEmpty) {
      return 'IP address is required';
    }

    // IPv4
    final ipv4Regex = RegExp(
      r'^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$',
    );

    // IPv6 (упрощенная проверка)
    final ipv6Regex = RegExp(
      r'^([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}$',
    );

    if (!ipv4Regex.hasMatch(value) && !ipv6Regex.hasMatch(value)) {
      return 'Invalid IP address format';
    }

    return null;
  }

  /// Валидация порта
  static String? validatePort(String? value) {
    if (value == null || value.isEmpty) {
      return 'Port is required';
    }

    final port = int.tryParse(value);
    if (port == null) {
      return 'Port must be a number';
    }

    if (port < 1 || port > 65535) {
      return 'Port must be between 1 and 65535';
    }

    return null;
  }

  /// Валидация severity
  static String? validateSeverity(String? value) {
    if (value == null || value.isEmpty) {
      return 'Severity is required';
    }

    const validSeverities = [
      'critical',
      'high',
      'medium',
      'low',
      'informational',
    ];

    if (!validSeverities.contains(value.toLowerCase())) {
      return 'Invalid severity. Must be one of: ${validSeverities.join(", ")}';
    }

    return null;
  }

  /// Валидация CVE
  static String? validateCve(String? value) {
    if (value == null || value.isEmpty) {
      return null; // CVE is optional
    }

    final cveRegex = RegExp(r'^CVE-\d{4}-\d{4,}$');

    if (!cveRegex.hasMatch(value)) {
      return 'Invalid CVE format. Expected: CVE-YYYY-NNNN';
    }

    return null;
  }

  /// Валидация CVSS score
  static String? validateCvssScore(String? value) {
    if (value == null || value.isEmpty) {
      return null; // CVSS is optional
    }

    final score = double.tryParse(value);
    if (score == null) {
      return 'CVSS score must be a number';
    }

    if (score < 0.0 || score > 10.0) {
      return 'CVSS score must be between 0.0 and 10.0';
    }

    return null;
  }

  /// Валидация с кастомным сообщением
  static String? Function(String?) validateWithMessage(
    String Function(String?) validator,
    String errorMessage,
  ) {
    return (String? value) {
      final result = validator(value);
      return result != null ? errorMessage : null;
    };
  }

  /// Комбинированная валидация
  static String? validateMultiple(
    String? value,
    List<String? Function(String?)> validators,
  ) {
    for (final validator in validators) {
      final result = validator(value);
      if (result != null) {
        return result;
      }
    }
    return null;
  }
}

