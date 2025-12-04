import 'package:get_storage/get_storage.dart';
import '../config/api_config.dart';
import '../models/api_response.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/register_request.dart';
import 'base_api_service.dart';

class AuthService extends BaseApiService {
  final GetStorage _storage = GetStorage();

  Future<ApiResponse<LoginResponse>> login(LoginRequest request) async {
    return await handleApiCall(
      () => post(
        ApiConfig.loginEndpoint,
        data: request.toJson(),
      ),
      fromJson: (data) => LoginResponse.fromJson(data),
    );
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
      await clearAuthData();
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

  Future<void> saveAuthData({
    required String accessToken,
    required String refreshToken,
    required Map<String, dynamic> userData,
  }) async {
    await _storage.write(ApiConfig.accessTokenKey, accessToken);
    await _storage.write(ApiConfig.refreshTokenKey, refreshToken);
    await _storage.write(ApiConfig.userDataKey, userData);
  }

  Future<void> clearAuthData() async {
    await _storage.remove(ApiConfig.accessTokenKey);
    await _storage.remove(ApiConfig.refreshTokenKey);
    await _storage.remove(ApiConfig.userDataKey);
  }

  String? getAccessToken() {
    return _storage.read(ApiConfig.accessTokenKey);
  }

  String? getRefreshToken() {
    return _storage.read(ApiConfig.refreshTokenKey);
  }

  UserData? getCurrentUser() {
    final userData = _storage.read(ApiConfig.userDataKey);
    if (userData != null) {
      return UserData.fromJson(userData);
    }
    return null;
  }

  bool isLoggedIn() {
    final token = getAccessToken();
    return token != null && token.isNotEmpty;
  }
}
