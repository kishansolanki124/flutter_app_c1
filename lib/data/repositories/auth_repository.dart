import '../../core/api/api_response.dart';
import '../models/auth_model.dart';
import '../models/user_model.dart';

class AuthRepository {
  Future<ApiResult<AuthModel>> login({
    required String mobile,
    required String password,
  }) async {
    await _fakeDelay();
    return ApiResult.success(
      AuthModel(
        token: 'mock_token_123',
        refreshToken: 'mock_refresh_token_456',
        user: UserModel(
          id: '1',
          name: 'Kishan solanki',
          mobile: mobile,
          email: 'kishan@gmail.com',
          vehicleNumber: 'GJ01AB1234',
        ),
      ),
    );
  }

  Future<ApiResult<bool>> sendOtp(String mobile) async {
    await _fakeDelay();
    return ApiResult.success(true);
  }

  Future<ApiResult<String>> verifyOtp({
    required String mobile,
    required String otp,
  }) async {
    await _fakeDelay();
    return ApiResult.success('mock_reset_token_789');
  }

  Future<ApiResult<bool>> resetPassword({
    required String resetToken,
    required String newPassword,
  }) async {
    await _fakeDelay();
    return ApiResult.success(true);
  }

  // Simulates real network latency so UI loading states are visible
  Future<void> _fakeDelay() => Future.delayed(const Duration(seconds: 1));
}
