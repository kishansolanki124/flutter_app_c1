import 'package:evapp_c/core/api/api_client.dart';
import 'package:evapp_c/core/api/api_response.dart';
import 'package:evapp_c/core/errors/app_error.dart';
import 'package:evapp_c/data/models/auth_model.dart';
import 'package:evapp_c/data/repositories/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockApiClient extends Mock implements ApiClient {}

void main() {
  late AuthRepository repository;
  late MockApiClient mockClient;

  setUp(() {
    mockClient = MockApiClient();
    repository = AuthRepository(apiClient: mockClient);
  });

  group('AuthRepository.login', () {
    test('returns AuthModel on success', () async {
      when(
        () => mockClient.post<AuthModel>(
          any(),
          body: any(named: 'body'),
          parser: any(named: 'parser'),
        ),
      ).thenAnswer((_) async => ApiResult.success(AuthModel(token: 'abc123')));

      final result = await repository.login(
        mobile: '9876543210',
        password: 'Password1',
      );

      expect(result.isSuccess, true);
      expect(result.data?.token, 'abc123');
    });

    test('returns AppError on network failure', () async {
      when(
        () => mockClient.post<AuthModel>(
          any(),
          body: any(named: 'body'),
          parser: any(named: 'parser'),
        ),
      ).thenAnswer((_) async => ApiResult.failure(AppError.network()));

      final result = await repository.login(
        mobile: '9876543210',
        password: 'Password1',
      );

      expect(result.isFailure, true);
      expect(result.error?.type, ErrorType.network);
    });
  });
}
