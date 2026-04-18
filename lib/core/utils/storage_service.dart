import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService extends GetxService {
  static StorageService get to => Get.find();

  late final GetStorage _box;

  static const _tokenKey = 'auth_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _userKey = 'user_data';
  static const _themeModeKey = 'theme_mode'; // ← new

  Future<StorageService> init() async {
    _box = GetStorage();
    return this;
  }

  // ── Auth ─────────────────────────────────────────────────────────
  void saveToken(String token) => _box.write(_tokenKey, token);
  String? getToken() => _box.read<String>(_tokenKey);

  void saveRefreshToken(String token) => _box.write(_refreshTokenKey, token);
  String? getRefreshToken() => _box.read<String>(_refreshTokenKey);

  void saveUser(Map<String, dynamic> user) => _box.write(_userKey, user);
  Map<String, dynamic>? getUser() => _box.read<Map<String, dynamic>>(_userKey);

  bool get isLoggedIn => false; // flip to: getToken() != null  when API ready

  void clearAll() => _box.erase();

  // ── Theme ─────────────────────────────────────────────────────────
  // Saves index of ThemeMode enum: 0=system, 1=light, 2=dark
  void saveThemeMode(ThemeMode mode) => _box.write(_themeModeKey, mode.index);

  ThemeMode getThemeMode() {
    final index = _box.read<int>(_themeModeKey);
    if (index == null) return ThemeMode.system;
    return ThemeMode.values[index];
  }
}
