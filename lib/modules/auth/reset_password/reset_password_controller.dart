import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/validators.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';

class ResetPasswordController extends GetxController {
  final AuthRepository _authRepository;
  ResetPasswordController({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepository();

  final formKey = GlobalKey<FormState>();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final isLoading = false.obs;
  final isNewPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;
  late String resetToken;

  @override
  void onInit() {
    super.onInit();
    resetToken = Get.arguments['reset_token'] as String;
  }

  void toggleNewPasswordVisibility() =>
      isNewPasswordVisible.value = !isNewPasswordVisible.value;

  void toggleConfirmPasswordVisibility() =>
      isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  String? validateNewPassword(String? v) => Validators.password(v);
  String? validateConfirmPassword(String? v) =>
      Validators.confirmPassword(v, newPasswordController.text);

  Future<void> resetPassword() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    final result = await _authRepository.resetPassword(
      resetToken: resetToken,
      newPassword: newPasswordController.text,
    );
    isLoading.value = false;

    result.when(
      success: (_) {
        Get.offAllNamed(AppRoutes.login);
        Get.snackbar(
          'Success',
          'Password reset successfully. Please login.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFF00C853),
          colorText: Colors.white,
        );
      },
      failure: (error) {
        Get.snackbar(
          'Error',
          error.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Colors.white,
        );
      },
    );
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
