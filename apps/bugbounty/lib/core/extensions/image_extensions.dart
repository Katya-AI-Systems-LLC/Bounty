import 'package:flutter/material.dart';

/// Расширения для Image
extension ImageExtensions on Image {
  /// Получить провайдер
  ImageProvider get provider {
    if (image is AssetImage) {
      return image as AssetImage;
    }
    if (image is NetworkImage) {
      return image as NetworkImage;
    }
    if (image is FileImage) {
      return image as FileImage;
    }
    if (image is MemoryImage) {
      return image as MemoryImage;
    }
    throw UnsupportedError('Unsupported image provider');
  }
}

