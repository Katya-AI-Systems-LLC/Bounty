import 'dart:convert';
import 'dart:typed_data';

/// Расширения для Uint8List
extension Uint8ListExtensions on Uint8List {
  /// Преобразовать в Base64
  String toBase64() => base64Encode(this);

  /// Преобразовать в Hex строку
  String toHex() {
    return map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Преобразовать в строку UTF-8
  String toUtf8String() => utf8.decode(this);

  /// Получить хеш (простой)
  int get simpleHash {
    int hash = 0;
    for (final byte in this) {
      hash = ((hash << 5) - hash) + byte;
      hash = hash & hash; // Convert to 32bit integer
    }
    return hash;
  }

  /// Сравнить с другим Uint8List
  bool equals(Uint8List other) {
    if (length != other.length) return false;
    for (int i = 0; i < length; i++) {
      if (this[i] != other[i]) return false;
    }
    return true;
  }
}

/// Расширения для создания Uint8List
extension Uint8ListCreators on String {
  /// Создать Uint8List из Base64
  Uint8List fromBase64() => base64Decode(this);

  /// Создать Uint8List из Hex строки
  Uint8List fromHex() {
    final bytes = <int>[];
    for (int i = 0; i < length; i += 2) {
      bytes.add(int.parse(substring(i, i + 2), radix: 16));
    }
    return Uint8List.fromList(bytes);
  }

  /// Создать Uint8List из UTF-8 строки
  Uint8List toUtf8Bytes() => utf8.encode(this);
}

