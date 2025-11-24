import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

/// Утилиты для работы с изображениями
class ImageUtils {
  static final ImagePicker _picker = ImagePicker();

  /// Выбрать изображение из галереи
  static Future<XFile?> pickImageFromGallery() async {
    try {
      return await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
    } catch (e) {
      return null;
    }
  }

  /// Сделать фото с камеры
  static Future<XFile?> takePhoto() async {
    try {
      return await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
    } catch (e) {
      return null;
    }
  }

  /// Выбрать несколько изображений
  static Future<List<XFile>> pickMultipleImages() async {
    try {
      return await _picker.pickMultiImage();
    } catch (e) {
      return [];
    }
  }

  /// Получить размер изображения
  static Future<({int width, int height})?> getImageSize(String imagePath) async {
    try {
      final file = File(imagePath);
      if (!await file.exists()) return null;

      final bytes = await file.readAsBytes();
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      
      return (
        width: frame.image.width,
        height: frame.image.height,
      );
    } catch (e) {
      return null;
    }
  }

  /// Сжать изображение
  static Future<Uint8List?> compressImage(
    String imagePath, {
    int quality = 85,
    int? maxWidth,
    int? maxHeight,
  }) async {
    try {
      final file = File(imagePath);
      if (!await file.exists()) return null;

      final bytes = await file.readAsBytes();
      final codec = await ui.instantiateImageCodec(
        bytes,
        targetWidth: maxWidth,
        targetHeight: maxHeight,
      );
      final frame = await codec.getNextFrame();
      final byteData = await frame.image.toByteData(format: ui.ImageByteFormat.png);
      
      return byteData?.buffer.asUint8List();
    } catch (e) {
      return null;
    }
  }

  /// Конвертировать XFile в File
  static File? xFileToFile(XFile? xFile) {
    if (xFile == null) return null;
    return File(xFile.path);
  }

  /// Проверить, является ли файл изображением
  static bool isImageFile(String filePath) {
    final extension = filePath.toLowerCase();
    return extension.endsWith('.jpg') ||
        extension.endsWith('.jpeg') ||
        extension.endsWith('.png') ||
        extension.endsWith('.gif') ||
        extension.endsWith('.webp') ||
        extension.endsWith('.bmp');
  }
}

