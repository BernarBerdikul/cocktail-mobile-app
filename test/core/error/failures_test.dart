import 'package:cocktail_viewer_app/core/error/failures.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Failures', () {
    test('ServerFailure should be equal to another ServerFailure', () {
      // Arrange
      const failure1 = ServerFailure();
      const failure2 = ServerFailure();

      // Assert
      expect(failure1, equals(failure2));
    });

    test('CacheFailure should be equal to another CacheFailure', () {
      // Arrange
      const failure1 = CacheFailure();
      const failure2 = CacheFailure();

      // Assert
      expect(failure1, equals(failure2));
    });

    test('NetworkFailure should be equal to another NetworkFailure', () {
      // Arrange
      const failure1 = NetworkFailure();
      const failure2 = NetworkFailure();

      // Assert
      expect(failure1, equals(failure2));
    });

    test('ValidationFailure should be equal when messages are the same', () {
      // Arrange
      const failure1 = ValidationFailure('Test message');
      const failure2 = ValidationFailure('Test message');

      // Assert
      expect(failure1, equals(failure2));
    });

    test('ValidationFailure should not be equal when messages differ', () {
      // Arrange
      const failure1 = ValidationFailure('Message 1');
      const failure2 = ValidationFailure('Message 2');

      // Assert
      expect(failure1, isNot(equals(failure2)));
    });
  });
}
