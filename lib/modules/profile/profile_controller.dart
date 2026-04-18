import 'package:get/get.dart';

import '../../data/models/user_model.dart';
import '../../data/services/auth_service.dart';

class ProfileController extends GetxController {
  UserModel? get user => AuthService.to.currentUser.value;

  String get name => user?.name ?? '-';
  String get mobile => user?.mobile ?? '-';
  String get email => user?.email ?? '-';
  String get vehicleNumber => user?.vehicleNumber ?? '-';
}
