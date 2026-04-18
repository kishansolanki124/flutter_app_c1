import 'package:get/get.dart';

import '../../core/utils/storage_service.dart';
import '../models/auth_model.dart';
import '../models/user_model.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find();

  final _storage = StorageService.to;

  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  Future<AuthService> init() async {
    final userData = _storage.getUser();
    if (userData != null) {
      currentUser.value = UserModel.fromJson(userData);
    }
    return this;
  }

  void saveAuth(AuthModel auth) {
    if (auth.token.isNotEmpty) _storage.saveToken(auth.token);
    if (auth.refreshToken != null) {
      _storage.saveRefreshToken(auth.refreshToken!);
    }
    if (auth.user != null) {
      currentUser.value = auth.user;
      _storage.saveUser(auth.user!.toJson());
    }
  }

  void logout() {
    currentUser.value = null;
    _storage.clearAll();
  }

  bool get isLoggedIn => _storage.isLoggedIn;
}
