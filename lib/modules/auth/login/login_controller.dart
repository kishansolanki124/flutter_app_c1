import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/validators.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/services/auth_service.dart';
import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository;

  LoginController({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepository();

  final formKey = GlobalKey<FormState>();
  final mobileController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  String? validateMobile(String? v) => Validators.mobile(v);
  String? validatePassword(String? v) => Validators.password(v);

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    final result = await _authRepository.login(
      mobile: mobileController.text.trim(),
      password: passwordController.text,
    );
    isLoading.value = false;

    result.when(
      success: (auth) {
        AuthService.to.saveAuth(auth);
        Get.offAllNamed(AppRoutes.home);
      },
      failure: (error) {
        Get.snackbar(
          'Login Failed',
          error.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Colors.white,
        );
      },
    );
  }

  void goToForgotPassword() => Get.toNamed(AppRoutes.forgotPassword);

  @override
  void onClose() {
    mobileController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
