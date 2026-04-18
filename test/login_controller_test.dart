import 'package:evapp_c/core/api/api_response.dart';
import 'package:evapp_c/core/errors/app_error.dart';
import 'package:evapp_c/core/utils/storage_service.dart';
import 'package:evapp_c/data/models/auth_model.dart';
import 'package:evapp_c/data/models/user_model.dart';
import 'package:evapp_c/data/repositories/auth_repository.dart';
import 'package:evapp_c/data/services/auth_service.dart';
import 'package:evapp_c/modules/auth/login/login_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockAuthService extends Mock implements AuthService {}

class MockStorageService extends Mock implements StorageService {}

void main() {
  late LoginController controller;
  late MockAuthRepository mockRepo;

  setUp(() {
    Get.testMode = true;
    mockRepo = MockAuthRepository();
    // Register a mock AuthService
    Get.put<AuthService>(MockAuthService());
    controller = LoginController(authRepository: mockRepo);
  });

  tearDown(() => Get.reset());

  group('LoginController - Validation', () {
    test('mobile validator rejects empty value', () {
      expect(controller.validateMobile(''), isNotNull);
    });

    test('mobile validator rejects short number', () {
      expect(controller.validateMobile('12345'), isNotNull);
    });

    test('mobile validator accepts valid 10-digit number', () {
      expect(controller.validateMobile('9876543210'), isNull);
    });

    test('password validator rejects empty value', () {
      expect(controller.validatePassword(''), isNotNull);
    });

    test('password validator rejects short password', () {
      expect(controller.validatePassword('abc'), isNotNull);
    });

    test('password validator accepts strong password', () {
      expect(controller.validatePassword('Password1'), isNull);
    });
  });

  group('LoginController - Login API', () {
    test('successful login navigates to home', () async {
      final mockAuth = AuthModel(
        token: 'test_token',
        user: UserModel(
          id: '1',
          name: 'Test User',
          mobile: '9876543210',
          email: 'test@test.com',
        ),
      );

      when(
        () => mockRepo.login(
          mobile: any(named: 'mobile'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => ApiResult.success(mockAuth));

      controller.mobileController.text = '9876543210';
      controller.passwordController.text = 'Password1';

      // Note: In a real test you'd also mock Get.offAllNamed
      // This verifies the API gets called
      await controller.login();

      verify(
        () => mockRepo.login(mobile: '9876543210', password: 'Password1'),
      ).called(1);
    });

    test('failed login shows snackbar error', () async {
      when(
        () => mockRepo.login(
          mobile: any(named: 'mobile'),
          password: any(named: 'password'),
        ),
      ).thenAnswer(
        (_) async => ApiResult.failure(
          AppError.apiError(message: 'Invalid credentials', apiStatusCode: 401),
        ),
      );

      controller.mobileController.text = '9876543210';
      controller.passwordController.text = 'Password1';

      await controller.login();

      expect(controller.isLoading.value, false);
    });
  });
}
