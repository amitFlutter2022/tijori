enum Environment { uat, prod }

class ApiConfig {
  // Current Environment
  static const Environment currentEnvironment = Environment.uat;

  // Base URLs
  static const String uatBaseUrl = 'https://tijori-api.vkapsprojects.com/api/v1';
  static const String prodBaseUrl = 'https://tijori-api.vkapsprojects.com/api/v1';

  // Get current base URL based on environment
  static String get baseUrl {
    switch (currentEnvironment) {
      case Environment.uat:
        return uatBaseUrl;
      case Environment.prod:
        return prodBaseUrl;
    }
  }

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Headers
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // API Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String logoutEndpoint = '/auth/logout';
  static const String refreshTokenEndpoint = '/auth/refresh';
  static const String forgotPasswordEndpoint = '/auth/forgot-password';
  static const String resetPasswordEndpoint = '/auth/reset-password';
  static const String verifyOtpEndpoint = '/auth/verify-otp';
  static const String sendOtpEmailEndpoint = '/auth/send-otp-email';
  static const String sendOtpPhoneEndpoint = '/auth/send-otp-phone';

  // Category Endpoints
  static const String myCategoriesEndpoint = '/categories/my-categories';
  static const String createCategoryEndpoint = '/categories/create-category';

  // Subcategory Endpoints
  static String subcategoriesByCategoryEndpoint(String categoryId) => '/subcategories/category/$categoryId';

  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';

  // Enable/Disable logging
  static const bool enableLogging = true;
}
