import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../controllers/auth_controller.dart';
import '../config/api_config.dart';
import '../models/api_response.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/register_request.dart';
import 'base_api_service.dart';

class AuthService extends BaseApiService {
  final GetStorage _storage = GetStorage();
  AuthController get _authController => Get.find<AuthController>();

  Future<ApiResponse<LoginResponse>> login(LoginRequest request) async {
    print('🔐 AuthService: Attempting login...');

    final response = await handleApiCall(
      () => post(
        ApiConfig.loginEndpoint,
        data: request.toJson(),
      ),
      fromJson: (data) {
        print('🔐 Login Response Data: $data');
        return LoginResponse.fromJson(data);
      },
    );

    print('🔐 Login Success: ${response.success}');
    print('🔐 Login Message: ${response.message}');

    // Save auth data if login successful
    if (response.success && response.data != null) {
      print('🔐 Saving auth data from login response...');
      await _authController.saveAuthDataFromResponse(response.data!);
    } else {
      print('⚠️ Login failed or no data returned');
    }

    return response;
  }

  Future<ApiResponse<Map<String, dynamic>>> register(
      RegisterRequest request) async {
    return await handleApiCall(
      () => post(
        ApiConfig.registerEndpoint,
        data: request.toJson(),
      ),
    );
  }

  Future<ApiResponse<void>> logout() async {
    final response = await handleApiCall(
      () => post(ApiConfig.logoutEndpoint),
    );

    if (response.success) {
      await _authController.clearAuthData();
    }

    return response;
  }

  Future<ApiResponse<Map<String, dynamic>>> forgotPassword({
    required String email,
  }) async {
    return await handleApiCall(
      () => post(
        ApiConfig.forgotPasswordEndpoint,
        data: {'email': email},
      ),
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> resetPassword({
    required String email,
    required String otp,
    required String password,
    required String confirmPassword,
  }) async {
    return await handleApiCall(
      () => post(
        ApiConfig.resetPasswordEndpoint,
        data: {
          'email': email,
          'otp': otp,
          'password': password,
          'password_confirmation': confirmPassword,
        },
      ),
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    return await handleApiCall(
      () => post(
        ApiConfig.verifyOtpEndpoint,
        data: {
          'email': email,
          'otp': otp,
        },
      ),
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> verifyRegistrationOtp({
    required Map<String, dynamic> userData,
    required String otp,
  }) async {
    return await handleApiCall(
      () => post(
        ApiConfig.verifyOtpEndpoint,
        data: {
          'userData': userData,
          'otp': otp,
        },
      ),
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> sendOtpByEmail({
    required String email,
  }) async {
    return await handleApiCall(
      () => post(
        ApiConfig.sendOtpEmailEndpoint,
        data: {
          'email': email,
        },
      ),
    );
  }

  Future<ApiResponse<Map<String, dynamic>>> sendOtpByPhone({
    required String phone,
  }) async {
    return await handleApiCall(
      () => post(
        ApiConfig.sendOtpPhoneEndpoint,
        data: {
          'phone': phone,
        },
      ),
    );
  }

  // Legacy methods - use AuthController instead
  String? getAccessToken() => _authController.accessToken;
  String? getRefreshToken() => _authController.refreshToken;
  UserData? getCurrentUser() => _authController.user;
  bool isLoggedIn() => _authController.isLoggedIn;
}
