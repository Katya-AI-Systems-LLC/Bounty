import 'package:flutter/material.dart';

/// Расширения для TextEditingController
extension TextEditingControllerExtensions on TextEditingController {
  /// Очистить текст
  void clear() {
    text = '';
  }

  /// Установить текст
  void setText(String text) {
    this.text = text;
  }

  /// Добавить текст
  void append(String text) {
    this.text = '${this.text}$text';
  }

  /// Вставить текст в позицию
  void insert(String text, int position) {
    final currentText = this.text;
    this.text = '${currentText.substring(0, position)}$text${currentText.substring(position)}';
  }

  /// Удалить текст в диапазоне
  void removeRange(int start, int end) {
    final currentText = text;
    text = '${currentText.substring(0, start)}${currentText.substring(end)}';
  }

  /// Выделить весь текст
  void selectAll() {
    selection = TextSelection(
      baseOffset: 0,
      extentOffset: text.length,
    );
  }

  /// Проверить, пуст ли текст
  bool get isEmpty => text.isEmpty;

  /// Проверить, не пуст ли текст
  bool get isNotEmpty => text.isNotEmpty;

  /// Получить длину текста
  int get length => text.length;
}

