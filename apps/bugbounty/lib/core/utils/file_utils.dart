import 'dart:io';
import 'package:path/path.dart' as path;

/// Утилиты для работы с файлами
class FileUtils {
  /// Получить расширение файла
  static String getFileExtension(String filePath) {
    return path.extension(filePath).replaceFirst('.', '');
  }

  /// Получить имя файла без расширения
  static String getFileNameWithoutExtension(String filePath) {
    return path.basenameWithoutExtension(filePath);
  }

  /// Получить имя файла
  static String getFileName(String filePath) {
    return path.basename(filePath);
  }

  /// Получить директорию файла
  static String getFileDirectory(String filePath) {
    return path.dirname(filePath);
  }

  /// Проверка существования файла
  static Future<bool> fileExists(String filePath) async {
    final file = File(filePath);
    return await file.exists();
  }

  /// Получить размер файла
  static Future<int> getFileSize(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        return await file.length();
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  /// Создать директорию если не существует
  static Future<void> createDirectoryIfNotExists(String dirPath) async {
    final directory = Directory(dirPath);
    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }
  }

  /// Удалить файл
  static Future<bool> deleteFile(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Удалить директорию
  static Future<bool> deleteDirectory(String dirPath) async {
    try {
      final directory = Directory(dirPath);
      if (await directory.exists()) {
        await directory.delete(recursive: true);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Копировать файл
  static Future<bool> copyFile(String sourcePath, String destinationPath) async {
    try {
      final sourceFile = File(sourcePath);
      if (await sourceFile.exists()) {
        await sourceFile.copy(destinationPath);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Переместить файл
  static Future<bool> moveFile(String sourcePath, String destinationPath) async {
    try {
      final sourceFile = File(sourcePath);
      if (await sourceFile.exists()) {
        await sourceFile.rename(destinationPath);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Читать файл как строку
  static Future<String?> readFileAsString(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        return await file.readAsString();
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Записать строку в файл
  static Future<bool> writeStringToFile(String filePath, String content) async {
    try {
      final file = File(filePath);
      await file.writeAsString(content);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Получить список файлов в директории
  static Future<List<FileSystemEntity>> listFiles(String dirPath) async {
    try {
      final directory = Directory(dirPath);
      if (await directory.exists()) {
        return directory.listSync();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  /// Получить список только файлов (не директорий)
  static Future<List<File>> listOnlyFiles(String dirPath) async {
    try {
      final entities = await listFiles(dirPath);
      return entities.whereType<File>().toList();
    } catch (e) {
      return [];
    }
  }

  /// Получить список только директорий
  static Future<List<Directory>> listOnlyDirectories(String dirPath) async {
    try {
      final entities = await listFiles(dirPath);
      return entities.whereType<Directory>().toList();
    } catch (e) {
      return [];
    }
  }

  /// Проверка, является ли путь файлом
  static Future<bool> isFile(String filePath) async {
    try {
      final entity = FileSystemEntity.typeSync(filePath);
      return entity == FileSystemEntityType.file;
    } catch (e) {
      return false;
    }
  }

  /// Проверка, является ли путь директорией
  static Future<bool> isDirectory(String dirPath) async {
    try {
      final entity = FileSystemEntity.typeSync(dirPath);
      return entity == FileSystemEntityType.directory;
    } catch (e) {
      return false;
    }
  }
}
