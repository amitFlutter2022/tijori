import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../api/models/login_request.dart';
import '../../api/services/auth_service.dart';
import '../../controllers/auth_controller.dart';
import '../../main.dart';
import '../../routs/route_strings.dart';

class LoginController extends GetxController {
  final authService = AuthService();
  final formKey = GlobalKey<FormState>();

  final emailOrPhoneController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final showPassword = false.obs;

  @override
  void onClose() {
    emailOrPhoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    showPassword.value = !showPassword.value;
  }

  String? validateEmailOrPhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'kPleaseEnterPhoneNumberOrEmail'.tr;
    }

    final trimmedValue = value.trim();

    // Check if it's an email
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    final isEmail = emailRegex.hasMatch(trimmedValue);

    // Check if it's a phone number (contains only digits, +, -, spaces, parentheses)
    final phoneRegex = RegExp(r'^[\d\+\-\s\(\)]+$');
    final isPhone = phoneRegex.hasMatch(trimmedValue);

    if (!isEmail && !isPhone) {
      return 'kPleaseEnterAValidEmailOrPhone'.tr;
    }

    // If it looks like a phone number, validate it has at least 10 digits
    if (isPhone) {
      final digitsOnly = trimmedValue.replaceAll(RegExp(r'[^\d]'), '');
      if (digitsOnly.length < 8) {
        return 'kPasswordMustBeAtLeast8Characters'.tr;
      }
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'kPleaseEnterAPassword'.tr;
    }
    if (value.length < 6) {
      return 'kPasswordMustBeAtLeast6Characters'.tr;
    }
    return null;
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    isLoading.value = true;

    try {
      final request = LoginRequest(
        emailOrPhone: emailOrPhoneController.text.trim(),
        password: passwordController.text,
      );

      final response = await authService.login(request);

      if (response.success && response.data != null) {
        // Auth data is automatically saved by authService.login()

        // Update MyApp.isCommercial based on user data
        final authController = AuthController.instance;
        MyApp.isCommercial = authController.isCommercialUser;

        // Show success message
        Get.snackbar(
          'kSuccess'.tr,
          response.message ?? 'kLoginSuccessful'.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          duration: const Duration(seconds: 2),
        );

        // Navigate to home screen
        Get.offAllNamed(RouteStrings.dashboardScreen);
      } else {
        // Show error message
        Get.snackbar(
          'kError'.tr,
          response.message ?? 'kLoginFailed'.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      // Show error message
      Get.snackbar(
        'kError'.tr,
        'kAnUnexpectedErrorOccurred'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
