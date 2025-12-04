import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../api/models/login_request.dart';
import '../../api/services/auth_service.dart';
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
      return 'Please enter Phone Number or Email';
    }

    final trimmedValue = value.trim();

    // Check if it's an email
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    final isEmail = emailRegex.hasMatch(trimmedValue);

    // Check if it's a phone number (contains only digits, +, -, spaces, parentheses)
    final phoneRegex = RegExp(r'^[\d\+\-\s\(\)]+$');
    final isPhone = phoneRegex.hasMatch(trimmedValue);

    if (!isEmail && !isPhone) {
      return 'Please enter a valid email or phone number';
    }

    // If it looks like a phone number, validate it has at least 10 digits
    if (isPhone) {
      final digitsOnly = trimmedValue.replaceAll(RegExp(r'[^\d]'), '');
      if (digitsOnly.length < 10) {
        return 'Phone number must be at least 10 digits';
      }
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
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
        // Save auth data
        await authService.saveAuthData(
          accessToken: response.data!.accessToken,
          refreshToken: response.data!.refreshToken,
          userData: response.data!.user.toJson(),
        );

        // Navigate to home screen
        Get.offAllNamed(RouteStrings.dashboardScreen);

        // Show success message
        Get.snackbar(
          'Success',
          response.message ?? 'Login successful',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          duration: const Duration(seconds: 2),
        );
      } else {
        // Show error message
        Get.snackbar(
          'Error',
          response.message ?? 'Login failed',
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
        'Error',
        'An unexpected error occurred',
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
