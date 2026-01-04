import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../api/models/register_request.dart';
import '../../../api/services/auth_service.dart';
import '../../../routs/route_strings.dart';

class PersonalRegisterController extends GetxController {
  final authService = AuthService();
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Focus nodes for keyboard navigation
  final nameFocusNode = FocusNode();
  final phoneFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  final isLoading = false.obs;
  final showPassword = false.obs;
  final showConfirmPassword = false.obs;
  final agreeToTerms = false.obs;

  // Country code is always +965
  final String countryCode = '+965';

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameFocusNode.dispose();
    phoneFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    showPassword.value = !showPassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    showConfirmPassword.value = !showConfirmPassword.value;
  }

  void toggleAgreeToTerms() {
    agreeToTerms.value = !agreeToTerms.value;
  }

  String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return 'kPleaseEnterYourFullName'.tr;
    }
    if (value.trim().length < 2) {
      return 'kFullNameMustBeAtLeast2Characters'.tr;
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'kPleaseEnterYourPhoneNumber'.tr;
    }

    // Remove any spaces or special characters
    final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');

    if (digitsOnly.length != 8) {
      return 'kPhoneNumberMustBeExactly8Digits'.tr;
    }

    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'kPleaseEnterYourEmailAddress'.tr;
    }

    // Email regex pattern
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value.trim())) {
      return 'kPleaseEnterAValidEmailAddress'.tr;
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'kPleaseEnterAPassword'.tr;
    }

    // Check for spaces
    if (value.contains(' ')) {
      return 'kPasswordShouldNotContainSpaces'.tr;
    }

    // Check minimum length
    if (value.length < 8) {
      return 'kPasswordMustBeAtLeast8Characters'.tr;
    }

    // Check for uppercase letter
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'kPasswordMustContain1Uppercase'.tr;
    }

    // Check for lowercase letter
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'kPasswordMustContain1Lowercase'.tr;
    }

    // Check for digit
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'kPasswordMustContain1Number'.tr;
    }

    // Check for special character
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'kPasswordMustContain1SpecialChar'.tr;
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'kPleaseConfirmYourPassword'.tr;
    }

    if (value != passwordController.text) {
      return 'kPasswordsDoNotMatch'.tr;
    }

    return null;
  }

  Future<void> register() async {
    // Validate form
    if (!formKey.currentState!.validate()) {
      return;
    }

    // Check terms and conditions
    if (!agreeToTerms.value) {
      Get.snackbar(
        'kTermsRequired'.tr,
        'kPleaseAcceptTermsAndConditions'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 3),
      );
      return;
    }

    isLoading.value = true;

    try {
      // Remove any spaces or special characters from phone number
      final cleanPhoneNumber = phoneController.text.replaceAll(
        RegExp(r'[^\d]'),
        '',
      );

      final request = RegisterRequest(
        fullName: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        phone: PhoneRequest(countryCode: countryCode, number: cleanPhoneNumber),
        isCommercial: false,
      );

      final response = await authService.register(request);

      if (response.success) {
        // Show success message
        Get.snackbar(
          'kSuccess'.tr,
          response.message ?? 'kRegistrationSuccessful'.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          duration: const Duration(seconds: 2),
        );

        // Prepare user data for OTP verification
        final userData = {
          'fullName': nameController.text.trim(),
          'email': emailController.text.trim(),
          'password': passwordController.text,
          'phone': {
            'country_code': countryCode,
            'number': cleanPhoneNumber,
          },
          'isCommercial': false,
        };

        // Navigate to OTP screen
        Get.toNamed(
          RouteStrings.otpScreen,
          arguments: {
            'isMobile': true,
            'source': 'personalRegister',
            'email': emailController.text.trim(),
            'phone': '$countryCode$cleanPhoneNumber',
            'userData': userData,
          },
        );
      } else {
        // Show error message
        Get.snackbar(
          'kError'.tr,
          response.message ?? 'kRegistrationFailed'.tr,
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
