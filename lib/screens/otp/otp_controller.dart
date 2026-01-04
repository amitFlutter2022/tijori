import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../api/models/api_response.dart';
import '../../api/models/login_response.dart';
import '../../api/services/auth_service.dart';
import '../../controllers/auth_controller.dart';
import '../../main.dart';
import '../../routs/route_strings.dart';

enum OtpScreenSource {
  personalRegister,
  commercialRegister,
  forgotPassword,
  login,
}

class OtpController extends GetxController {
  final authService = AuthService();
  final formKey = GlobalKey<FormState>();
  AuthController get authController => Get.find<AuthController>();

  final otpController = TextEditingController();
  final isLoading = false.obs;

  // Arguments from previous screen
  late bool isMobileOtp;
  late OtpScreenSource source;
  String? email;
  String? phone;
  Map<String, dynamic>? userData;

  @override
  void onInit() {
    super.onInit();
    _extractArguments();
  }

  @override
  void onClose() {
    otpController.dispose();
    super.onClose();
  }

  void _extractArguments() {
    final args = Get.arguments as Map<String, dynamic>?;

    if (args == null) {
      // Default values if no arguments
      isMobileOtp = true;
      source = OtpScreenSource.login;
      return;
    }

    isMobileOtp = args['isMobile'] ?? true;
    email = args['email'];
    phone = args['phone'];
    userData = args['userData'];

    // Determine source based on arguments
    if (args['source'] != null) {
      final sourceString = args['source'] as String;
      switch (sourceString) {
        case 'personalRegister':
          source = OtpScreenSource.personalRegister;
          break;
        case 'commercialRegister':
          source = OtpScreenSource.commercialRegister;
          break;
        case 'forgotPassword':
          source = OtpScreenSource.forgotPassword;
          break;
        default:
          source = OtpScreenSource.login;
      }
    } else if (args['isForgotPassword'] == true) {
      source = OtpScreenSource.forgotPassword;
    } else {
      source = OtpScreenSource.login;
    }
  }

  String getDisplayContact() {
    if (isMobileOtp) {
      return phone ?? '+965 45** **9';
    } else {
      return email ?? 'ab...@...il.com';
    }
  }

  String? validateOtp(String? value) {
    if (value == null || value.length != 4) {
      return 'kEnterValidOTP'.tr;
    }
    return null;
  }

  Future<void> verifyOtp() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    isLoading.value = true;

    try {
      switch (source) {
        case OtpScreenSource.personalRegister:
        case OtpScreenSource.commercialRegister:
          await _verifyRegistrationOtp();
          break;
        case OtpScreenSource.forgotPassword:
          await _verifyForgotPasswordOtp();
          break;
        case OtpScreenSource.login:
          await _verifyLoginOtp();
          break;
      }
    } catch (e) {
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

  Future<void> _verifyRegistrationOtp() async {
    if (userData == null) {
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
      return;
    }

    final response = await authService.verifyRegistrationOtp(
      userData: userData!,
      otp: otpController.text,
    );

    if (response.success) {
      // Save auth data if response contains tokens and user data
      if (response.data != null) {
        final data = response.data!;

        // Check if response contains authentication data
        if (data.containsKey('access_token') &&
            data.containsKey('refresh_token') &&
            data.containsKey('user')) {
          final loginResponse = LoginResponse.fromJson(data);
          await authController.saveAuthDataFromResponse(loginResponse);

          // Update MyApp.isCommercial based on user data
          MyApp.isCommercial = authController.isCommercialUser;
        }
      }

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

      // Navigate to dashboard/home screen
      Get.offAllNamed(RouteStrings.dashboardScreen);
    } else {
      Get.snackbar(
        'kError'.tr,
        response.message ?? 'kVerificationFailed'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 3),
      );
    }
  }

  Future<void> _verifyForgotPasswordOtp() async {
    if (email == null) {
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
      return;
    }

    final response = await authService.verifyOtp(
      email: email!,
      otp: otpController.text,
    );

    if (response.success) {
      Get.snackbar(
        'kSuccess'.tr,
        response.message ?? 'kOTPVerifiedSuccessfully'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );

      // Navigate to password changed screen
      Get.offAllNamed(RouteStrings.passwordChangedScreen);
    } else {
      Get.snackbar(
        'kError'.tr,
        response.message ?? 'kVerificationFailed'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 3),
      );
    }
  }

  Future<void> _verifyLoginOtp() async {
    // For login OTP verification
    // This can be implemented based on your specific requirements
    Get.offAllNamed(RouteStrings.accountCreatedScreen);
  }

  Future<void> switchOtpMethod() async {
    // Validate that we have the required data
    if (isMobileOtp && email == null) {
      Get.snackbar(
        'kError'.tr,
        'kEmailNotAvailable'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 3),
      );
      return;
    }

    if (!isMobileOtp && phone == null) {
      Get.snackbar(
        'kError'.tr,
        'kPhoneNotAvailable'.tr,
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
      late ApiResponse<Map<String, dynamic>> response;

      if (isMobileOtp) {
        // Currently on mobile, switch to email
        response = await authService.sendOtpByEmail(email: email!);
      } else {
        // Currently on email, switch to phone
        response = await authService.sendOtpByPhone(phone: phone!);
      }

      if (response.success) {
        // Show success message
        Get.snackbar(
          'kSuccess'.tr,
          response.message ?? 'kOTPSentSuccessfully'.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          duration: const Duration(seconds: 2),
        );

        // Clear the current OTP
        otpController.clear();

        // Navigate to OTP screen with switched method
        Get.offNamed(
          RouteStrings.otpScreen,
          arguments: {
            'isMobile': !isMobileOtp,
            'source': source.toString().split('.').last,
            'email': email,
            'phone': phone,
            'userData': userData,
          },
        );
      } else {
        Get.snackbar(
          'kError'.tr,
          response.message ?? 'kFailedToSendOTP'.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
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
