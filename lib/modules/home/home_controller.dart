import 'package:get/get.dart';

import '../../data/services/auth_service.dart';
import '../../routes/app_routes.dart';

class HomeController extends GetxController {
  final AuthService _authService = AuthService.to;

  String get userName => _authService.currentUser.value?.name ?? 'EV Owner';

  void goToProfile() => Get.toNamed(AppRoutes.profile);

  void goToSettings() => Get.toNamed(AppRoutes.settings);

  void logout() {
    Get.defaultDialog(
      title: 'Logout',
      middleText: 'Are you sure you want to logout?',
      textConfirm: 'Logout',
      textCancel: 'Cancel',
      onConfirm: () {
        _authService.logout();
        Get.offAllNamed(AppRoutes.login);
      },
    );
  }
}
