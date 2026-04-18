import 'user_model.dart';

class AuthModel {
  final String token;
  final String? refreshToken;
  final UserModel? user;

  const AuthModel({required this.token, this.refreshToken, this.user});

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
    token: json['token'] as String? ?? '',
    refreshToken: json['refresh_token'] as String?,
    user:
        json['user'] != null
            ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
            : null,
  );
}
