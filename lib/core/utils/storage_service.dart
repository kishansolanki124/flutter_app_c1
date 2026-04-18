import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService extends GetxService {
  static StorageService get to => Get.find();

  late final GetStorage _box;

  static const _tokenKey = 'auth_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _userKey = 'user_data';

  Future<StorageService> init() async {
    _box = GetStorage();
    return this;
  }

  void saveToken(String token) => _box.write(_tokenKey, token);
  String? getToken() => _box.read<String>(_tokenKey);

  void saveRefreshToken(String token) => _box.write(_refreshTokenKey, token);
  String? getRefreshToken() => _box.read<String>(_refreshTokenKey);

  void saveUser(Map<String, dynamic> user) => _box.write(_userKey, user);
  Map<String, dynamic>? getUser() => _box.read<Map<String, dynamic>>(_userKey);

  // ← Always false so app starts at Login screen every time
  bool get isLoggedIn => false;

  void clearAll() => _box.erase();
}
