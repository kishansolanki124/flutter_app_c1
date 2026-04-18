import '../../core/api/api_client.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/api_response.dart';
import '../models/auth_model.dart';

class AuthRepository {
  final ApiClient _apiClient;

  AuthRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  Future<ApiResult<AuthModel>> login({
    required String mobile,
    required String password,
  }) {
    return _apiClient.post<AuthModel>(
      ApiEndpoints.login,
      body: {'mobile': mobile, 'password': password},
      parser: (data) => AuthModel.fromJson(data as Map<String, dynamic>),
    );
  }

  Future<ApiResult<bool>> sendOtp(String mobile) {
    return _apiClient.post<bool>(
      ApiEndpoints.sendOtp,
      body: {'mobile': mobile},
      parser: (_) => true,
    );
  }

  Future<ApiResult<String>> verifyOtp({
    required String mobile,
    required String otp,
  }) {
    return _apiClient.post<String>(
      ApiEndpoints.verifyOtp,
      body: {'mobile': mobile, 'otp': otp},
      parser: (data) => (data as Map<String, dynamic>)['reset_token'] as String,
    );
  }

  Future<ApiResult<bool>> resetPassword({
    required String resetToken,
    required String newPassword,
  }) {
    return _apiClient.post<bool>(
      ApiEndpoints.resetPassword,
      body: {'reset_token': resetToken, 'new_password': newPassword},
      parser: (_) => true,
    );
  }
}