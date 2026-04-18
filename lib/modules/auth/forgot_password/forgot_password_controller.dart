import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/validators.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';

class ForgotPasswordController extends GetxController {
  final AuthRepository _authRepository;
  ForgotPasswordController({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepository();

  final formKey = GlobalKey<FormState>();
  final mobileController = TextEditingController();
  final isLoading = false.obs;

  String? validateMobile(String? v) => Validators.mobile(v);

  Future<void> sendOtp() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    final result = await _authRepository.sendOtp(mobileController.text.trim());
    isLoading.value = false;

    result.when(
      success: (_) {
        Get.toNamed(
          AppRoutes.verifyOtp,
          arguments: {'mobile': mobileController.text.trim()},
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
    mobileController.dispose();
    super.onClose();
  }
}
