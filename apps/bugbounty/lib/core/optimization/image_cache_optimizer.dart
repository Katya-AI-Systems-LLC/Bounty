import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

/// Оптимизатор кэша изображений
class ImageCacheOptimizer {
  static final ImageCacheOptimizer _instance = ImageCacheOptimizer._internal();
  factory ImageCacheOptimizer() => _instance;
  ImageCacheOptimizer._internal();

  /// Очистить кэш изображений
  static Future<void> clearImageCache() async {
    await imageCache.clear();
    await imageCache.clearLiveImages();
  }

  /// Установить максимальный размер кэша
  static void setMaxCacheSize(int bytes) {
    imageCache.maximumSize = bytes;
  }

  /// Установить максимальное количество изображений
  static void setMaxCacheObjects(int count) {
    imageCache.maximumSizeBytes = count * 1024 * 1024; // MB to bytes
  }

  /// Получить текущий размер кэша
  static int get currentSize => imageCache.currentSize;

  /// Получить текущее количество объектов
  static int get currentSizeBytes => imageCache.currentSizeBytes;

  /// Оптимизированный виджет для загрузки изображений
  static Widget optimizedNetworkImage({
    required String imageUrl,
    BoxFit? fit,
    Widget? placeholder,
    Widget? errorWidget,
    double? width,
    double? height,
  }) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: fit ?? BoxFit.cover,
      width: width,
      height: height,
      placeholder: (context, url) => placeholder ??
          const Center(child: CircularProgressIndicator()),
      errorWidget: (context, url, error) => errorWidget ??
          const Icon(Icons.error),
      memCacheWidth: width?.toInt(),
      memCacheHeight: height?.toInt(),
      maxWidthDiskCache: 1000,
      maxHeightDiskCache: 1000,
    );
  }
}

