import 'package:evapp_c/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators.mobile', () {
    test(
      'returns error for null',
      () => expect(Validators.mobile(null), isNotNull),
    );
    test(
      'returns error for empty',
      () => expect(Validators.mobile(''), isNotNull),
    );
    test(
      'returns error for 9 digits',
      () => expect(Validators.mobile('123456789'), isNotNull),
    );
    test(
      'returns error for letters',
      () => expect(Validators.mobile('abcdefghij'), isNotNull),
    );
    test(
      'returns null for valid',
      () => expect(Validators.mobile('9876543210'), isNull),
    );
  });

  group('Validators.password', () {
    test(
      'returns error for short password',
      () => expect(Validators.password('Ab1'), isNotNull),
    );
    test(
      'returns error for no uppercase',
      () => expect(Validators.password('password1'), isNotNull),
    );
    test(
      'returns error for no number',
      () => expect(Validators.password('Password'), isNotNull),
    );
    test(
      'returns null for valid password',
      () => expect(Validators.password('Password1'), isNull),
    );
  });

  group('Validators.confirmPassword', () {
    test(
      'returns error when passwords do not match',
      () => expect(
        Validators.confirmPassword('Password2', 'Password1'),
        isNotNull,
      ),
    );
    test(
      'returns null when passwords match',
      () =>
          expect(Validators.confirmPassword('Password1', 'Password1'), isNull),
    );
  });

  group('Validators.otp', () {
    test(
      'returns error for less than 6 digits',
      () => expect(Validators.otp('12345'), isNotNull),
    );
    test(
      'returns null for 6 digits',
      () => expect(Validators.otp('123456'), isNull),
    );
  });
}
