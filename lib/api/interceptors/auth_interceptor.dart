import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import '../config/api_config.dart';

class AuthInterceptor extends Interceptor {
  final GetStorage _storage = GetStorage();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add access token to headers if available
    final token = _storage.read(ApiConfig.accessTokenKey);

    // Debug logging
    print('🔑 AuthInterceptor: Token exists: ${token != null && token.isNotEmpty}');
    if (token != null && token.isNotEmpty) {
      print('🔑 AuthInterceptor: Token value: ${token.substring(0, 20)}...');
      options.headers['Authorization'] = 'Bearer $token';
      print('🔑 AuthInterceptor: Authorization header added');
    } else {
      print('⚠️ AuthInterceptor: No token found in storage');
      print('⚠️ Storage key used: ${ApiConfig.accessTokenKey}');
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Handle token refresh or logout
      final refreshToken = _storage.read(ApiConfig.refreshTokenKey);

      if (refreshToken != null && refreshToken.isNotEmpty) {
        try {
          // Try to refresh token
          final newToken = await _refreshToken(refreshToken);

          if (newToken != null) {
            // Retry the original request with new token
            err.requestOptions.headers['Authorization'] = 'Bearer $newToken';
            final response = await Dio().fetch(err.requestOptions);
            return handler.resolve(response);
          }
        } catch (e) {
          // Refresh failed, logout user
          _logout();
        }
      } else {
        _logout();
      }
    }

    super.onError(err, handler);
  }

  Future<String?> _refreshToken(String refreshToken) async {
    try {
      final dio = Dio();
      final response = await dio.post(
        '${ApiConfig.baseUrl}${ApiConfig.refreshTokenEndpoint}',
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        final newAccessToken = response.data['access_token'];
        final newRefreshToken = response.data['refresh_token'];

        // Save new tokens
        await _storage.write(ApiConfig.accessTokenKey, newAccessToken);
        await _storage.write(ApiConfig.refreshTokenKey, newRefreshToken);

        return newAccessToken;
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  void _logout() {
    // Clear all stored data
    _storage.remove(ApiConfig.accessTokenKey);
    _storage.remove(ApiConfig.refreshTokenKey);
    _storage.remove(ApiConfig.userDataKey);

    // Navigate to login screen - implement your navigation logic here
    // Get.offAllNamed('/login');
  }
}
