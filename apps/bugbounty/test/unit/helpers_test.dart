import 'package:flutter_test/flutter_test.dart';
import 'package:bugbounty_hunter/core/utils/helpers.dart';

void main() {
  group('Helpers', () {
    test('formatCurrency - thousands', () {
      expect(Helpers.formatCurrency(1000), equals('\$1.0K'));
    });

    test('formatCurrency - millions', () {
      expect(Helpers.formatCurrency(1000000), equals('\$1.0M'));
    });

    test('truncateText - shorter than max', () {
      expect(Helpers.truncateText('short', 10), equals('short'));
    });

    test('truncateText - longer than max', () {
      expect(Helpers.truncateText('very long text', 5), equals('very ...'));
    });

    test('capitalize - empty string', () {
      expect(Helpers.capitalize(''), equals(''));
    });

    test('capitalize - normal string', () {
      expect(Helpers.capitalize('hello'), equals('Hello'));
    });

    test('isValidEmail - valid', () {
      expect(Helpers.isValidEmail('test@example.com'), isTrue);
    });

    test('isValidEmail - invalid', () {
      expect(Helpers.isValidEmail('invalid'), isFalse);
    });
  });
}

