import 'package:freezed_annotation/freezed_annotation.dart';

part 'backup_file.freezed.dart';
part 'backup_file.g.dart';

@freezed
class BackupFile with _$BackupFile {
  const factory BackupFile({
    required String path,
    required String name,
    required int size,
    required DateTime modified,
    required String formattedSize,
  }) = _BackupFile;

  factory BackupFile.fromJson(Map<String, dynamic> json) =>
      _$BackupFileFromJson(json);
}

