import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nimbus/controller/auth_controller.dart';

import '../constants/app_colors.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  AuthController controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.SplashScreenBg,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             const Text(
              "Nimbus",
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 44, color: AppColors.SplashScreenPrimaryText),
            ),
            const Text(
              "Weather & city guide",
              style: TextStyle(color: AppColors.SplashScreensSecondaryText, fontSize: 16, fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              "Checking your session...",
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: AppColors.SplashScreensSessionText),
            ),
            const SizedBox(
              height: 20,
            ),
            Obx(() {
              if (controller.isLoading.value) {
                // Loading State
                return CircularProgressIndicator(
                  strokeWidth: 4,
                  backgroundColor: AppColors.SplashScreenPrimaryText.withValues(alpha: 0.25),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.SplashScreenPrimaryText,
                  ),
                );
              }

              if (controller.errorMessage.value.isNotEmpty) {
                // Error State
                return Column(
                  children: [
                    Text(
                      controller.errorMessage.value,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 15),

                    ElevatedButton.icon(
                      onPressed: () {
                        controller.statusCheck();
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                );
              }

              return const SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }
}
