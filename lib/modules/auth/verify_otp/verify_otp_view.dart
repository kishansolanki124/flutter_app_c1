import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import 'verify_otp_controller.dart';

class VerifyOtpView extends GetView<VerifyOtpController> {
  const VerifyOtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 24),
            const Icon(Icons.sms_outlined, size: 64, color: Color(0xFF00C853)),
            const SizedBox(height: 24),
            Text(
              'Enter OTP',
              style: Get.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Obx(
              () => Text(
                'We sent a 6-digit OTP to ${controller.mobile}',
                style: Get.textTheme.bodyMedium?.copyWith(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 40),
            Pinput(
              length: 6,
              controller: controller.otpController,
              onChanged: (val) => controller.otpValue.value = val,
              defaultPinTheme: PinTheme(
                width: 52,
                height: 56,
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              focusedPinTheme: PinTheme(
                width: 52,
                height: 56,
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF00C853), width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Resend
            Obx(
              () =>
                  controller.canResend.value
                      ? TextButton(
                        onPressed: controller.resendOtp,
                        child: const Text('Resend OTP'),
                      )
                      : Text(
                        'Resend OTP in ${controller.secondsRemaining.value}s',
                        style: const TextStyle(color: Colors.grey),
                      ),
            ),
            const SizedBox(height: 32),
            Obx(
              () => ElevatedButton(
                onPressed:
                    controller.isLoading.value ? null : controller.verifyOtp,
                child:
                    controller.isLoading.value
                        ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                        : const Text('Verify OTP'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
