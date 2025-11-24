import 'package:flutter/services.dart';

/// Форматтер для IP адреса
class IpAddressFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    final buffer = StringBuffer();
    int dotCount = 0;

    for (int i = 0; i < text.length; i++) {
      final char = text[i];
      if (char == '.') {
        if (dotCount < 3 && buffer.isNotEmpty) {
          buffer.write(char);
          dotCount++;
        }
      } else if (char.isDigit) {
        // Проверить, не превышает ли число 255
        final currentPart = buffer.toString().split('.').last;
        if (currentPart.length < 3 || int.tryParse(currentPart + char) != null) {
          buffer.write(char);
        }
      }
    }

    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}

/// Форматтер для домена
class DomainFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.toLowerCase();
    final buffer = StringBuffer();

    for (int i = 0; i < text.length; i++) {
      final char = text[i];
      if (char.isAlphanumeric || char == '.' || char == '-') {
        buffer.write(char);
      }
    }

    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}

/// Форматтер для email
class EmailFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.toLowerCase();
    final buffer = StringBuffer();

    for (int i = 0; i < text.length; i++) {
      final char = text[i];
      if (char.isAlphanumeric || char == '@' || char == '.' || char == '_' || char == '-') {
        buffer.write(char);
      }
    }

    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}

/// Форматтер для валюты
class CurrencyFormatter extends TextInputFormatter {
  final String symbol;

  CurrencyFormatter({this.symbol = '\$'});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');
    
    if (text.isEmpty) {
      return TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    // Разделить на целую и дробную части
    final parts = text.split('.');
    String formatted = parts[0];

    // Добавить разделители тысяч
    if (formatted.length > 3) {
      formatted = formatted.replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
        (match) => '${match[1]},',
      );
    }

    // Добавить дробную часть, если есть
    if (parts.length > 1 && parts[1].isNotEmpty) {
      formatted += '.${parts[1].substring(0, parts[1].length > 2 ? 2 : parts[1].length)}';
    }

    return TextEditingValue(
      text: '$symbol$formatted',
      selection: TextSelection.collapsed(offset: formatted.length + symbol.length),
    );
  }
}

/// Расширения для символов
extension CharExtensions on String {
  bool get isAlphanumeric {
    return RegExp(r'^[a-zA-Z0-9]$').hasMatch(this);
  }
}

