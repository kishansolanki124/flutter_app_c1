class ApiEndpoints {
  ApiEndpoints._();

  // Auth
  static const login = '/auth/login';
  static const logout = '/auth/logout';
  static const sendOtp = '/auth/send-otp';
  static const verifyOtp = '/auth/verify-otp';
  static const resetPassword = '/auth/reset-password';

  // User
  static const profile = '/user/profile';
  static const updateProfile = '/user/profile/update';
}
