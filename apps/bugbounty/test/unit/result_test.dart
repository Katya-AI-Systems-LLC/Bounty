import 'package:flutter_test/flutter_test.dart';
import 'package:bugbounty_hunter/core/utils/result.dart';

void main() {
  group('Result', () {
    test('Success - isSuccess returns true', () {
      final result = success(42);
      expect(result.isSuccess, isTrue);
      expect(result.isFailure, isFalse);
    });

    test('Failure - isFailure returns true', () {
      final result = failure('Error');
      expect(result.isSuccess, isFalse);
      expect(result.isFailure, isTrue);
    });

    test('Success - dataOrNull returns data', () {
      final result = success(42);
      expect(result.dataOrNull, equals(42));
    });

    test('Failure - dataOrNull returns null', () {
      final result = failure('Error');
      expect(result.dataOrNull, isNull);
    });

    test('map - transforms success', () {
      final result = success(2);
      final mapped = result.map((data) => data * 2);
      expect(mapped.dataOrNull, equals(4));
    });

    test('map - preserves failure', () {
      final result = failure('Error');
      final mapped = result.map((data) => data * 2);
      expect(mapped.isFailure, isTrue);
    });

    test('fold - handles success', () {
      final result = success(42);
      final value = result.fold(
        onSuccess: (data) => data.toString(),
        onFailure: (msg, code, error) => 'error',
      );
      expect(value, equals('42'));
    });

    test('fold - handles failure', () {
      final result = failure('Error');
      final value = result.fold(
        onSuccess: (data) => 'success',
        onFailure: (msg, code, error) => msg,
      );
      expect(value, equals('Error'));
    });
  });
}

