import 'package:flutter_test/flutter_test.dart';
import 'package:bugbounty_hunter/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('email validation - valid email', () {
      expect(Validators.email('test@example.com'), isNull);
    });

    test('email validation - invalid email', () {
      expect(Validators.email('invalid'), isNotNull);
    });

    test('required validation - not empty', () {
      expect(Validators.required('value'), isNull);
    });

    test('required validation - empty', () {
      expect(Validators.required(''), isNotNull);
    });

    test('domain validation - valid domain', () {
      expect(Validators.domain('example.com'), isNull);
    });

    test('domain validation - invalid domain', () {
      expect(Validators.domain('invalid'), isNotNull);
    });

    test('IP address validation - valid IP', () {
      expect(Validators.ipAddress('192.168.1.1'), isNull);
    });

    test('IP address validation - invalid IP', () {
      expect(Validators.ipAddress('999.999.999.999'), isNotNull);
    });

    test('URL validation - valid URL', () {
      expect(Validators.url('https://example.com'), isNull);
    });

    test('URL validation - invalid URL', () {
      expect(Validators.url('not-a-url'), isNotNull);
    });
  });
}

