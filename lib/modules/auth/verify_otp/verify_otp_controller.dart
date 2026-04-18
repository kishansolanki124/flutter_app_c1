import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';

class VerifyOtpController extends GetxController {
  final AuthRepository _authRepository;
  VerifyOtpController({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepository();

  late String mobile;
  final otpController = TextEditingController();
  final isLoading = false.obs;
  final otpValue = ''.obs;

  // Resend timer
  final secondsRemaining = 60.obs;
  final canResend = false.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    mobile = Get.arguments['mobile'] as String;
    _startTimer();
  }

  void _startTimer() {
    secondsRemaining.value = 60;
    canResend.value = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        canResend.value = true;
        timer.cancel();
      }
    });
  }

  Future<void> resendOtp() async {
    if (!canResend.value) return;
    // Call sendOtp again
    _startTimer();
    Get.snackbar(
      'OTP Sent',
      'A new OTP has been sent to $mobile',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> verifyOtp() async {
    if (otpValue.value.length != 6) {
      Get.snackbar(
        'Error',
        'Please enter the 6-digit OTP',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;
    final result = await _authRepository.verifyOtp(
      mobile: mobile,
      otp: otpValue.value,
    );
    isLoading.value = false;

    result.when(
      success: (resetToken) {
        Get.toNamed(
          AppRoutes.resetPassword,
          arguments: {'reset_token': resetToken},
        );
      },
      failure: (error) {
        Get.snackbar(
          'Invalid OTP',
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
    _timer?.cancel();
    otpController.dispose();
    super.onClose();
  }
}
