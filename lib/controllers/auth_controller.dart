import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../api/config/api_config.dart';
import '../api/models/login_response.dart';

/// Global Authentication Controller
/// Manages user authentication state throughout the app
///
/// Usage:
/// - Get instance: AuthController.instance or Get.find<AuthController>()
/// - Check if logged in: AuthController.instance.isLoggedIn
/// - Get user data: AuthController.instance.user
/// - Get access token: AuthController.instance.accessToken
class AuthController extends GetxController {
  static AuthController get instance => Get.find<AuthController>();

  final GetStorage _storage = GetStorage();

  // Reactive observables
  final Rx<UserData?> _user = Rx<UserData?>(null);
  final RxString _accessToken = ''.obs;
  final RxString _refreshToken = ''.obs;
  final RxBool _isLoggedIn = false.obs;

  // Getters
  UserData? get user => _user.value;
  String get accessToken => _accessToken.value;
  String get refreshToken => _refreshToken.value;
  bool get isLoggedIn => _isLoggedIn.value;

  // Convenient getters for user information
  String? get userId => _user.value?.id;
  String? get userName => _user.value?.fullName;
  String? get userEmail => _user.value?.email;
  String? get userPhone => _user.value?.phone?.fullNumber;
  String? get userAvatar => _user.value?.avatar;
  bool get isCommercialUser => _user.value?.commercialInformation != null;
  bool get isUserVerified => _user.value?.isVerified ?? false;

  @override
  void onInit() {
    super.onInit();
    _loadAuthData();
  }

  /// Load authentication data from storage on app start
  void _loadAuthData() {
    print('📦 AuthController: Loading auth data from storage...');
    final storedAccessToken = _storage.read<String>(ApiConfig.accessTokenKey);
    final storedRefreshToken = _storage.read<String>(ApiConfig.refreshTokenKey);
    final storedUserData = _storage.read<Map<String, dynamic>>(ApiConfig.userDataKey);

    print('📦 Access Token found: ${storedAccessToken != null && storedAccessToken.isNotEmpty}');
    print('📦 Refresh Token found: ${storedRefreshToken != null && storedRefreshToken.isNotEmpty}');
    print('📦 User Data found: ${storedUserData != null}');

    if (storedAccessToken != null && storedAccessToken.isNotEmpty) {
      _accessToken.value = storedAccessToken;
      _refreshToken.value = storedRefreshToken ?? '';

      if (storedUserData != null) {
        _user.value = UserData.fromJson(storedUserData);
      }

      _isLoggedIn.value = true;
      print('✅ AuthController: User is logged in');
    } else {
      print('⚠️ AuthController: No valid token found, user is NOT logged in');
    }
  }

  /// Save authentication data after login/registration
  /// Call this method after successful login or OTP verification
  Future<void> saveAuthData({
    required String accessToken,
    required String refreshToken,
    required UserData userData,
  }) async {
    print('💾 AuthController: Saving auth data...');
    print('💾 Access Token length: ${accessToken.length}');
    print('💾 Refresh Token length: ${refreshToken.length}');
    print('💾 User ID: ${userData.id}');

    // Save to storage
    await _storage.write(ApiConfig.accessTokenKey, accessToken);
    await _storage.write(ApiConfig.refreshTokenKey, refreshToken);
    await _storage.write(ApiConfig.userDataKey, userData.toJson());

    // Update reactive variables
    _accessToken.value = accessToken;
    _refreshToken.value = refreshToken;
    _user.value = userData;
    _isLoggedIn.value = true;

    print('✅ AuthController: Auth data saved successfully');
    print('✅ Storage key used: ${ApiConfig.accessTokenKey}');
  }

  /// Save authentication data from LoginResponse object
  Future<void> saveAuthDataFromResponse(LoginResponse response) async {
    await saveAuthData(
      accessToken: response.accessToken,
      refreshToken: response.refreshToken,
      userData: response.user,
    );
  }

  /// Update user data only (without changing tokens)
  Future<void> updateUserData(UserData userData) async {
    await _storage.write(ApiConfig.userDataKey, userData.toJson());
    _user.value = userData;
  }

  /// Update access token (useful for token refresh)
  Future<void> updateAccessToken(String newAccessToken) async {
    await _storage.write(ApiConfig.accessTokenKey, newAccessToken);
    _accessToken.value = newAccessToken;
  }

  /// Clear all authentication data (logout)
  Future<void> clearAuthData() async {
    await _storage.remove(ApiConfig.accessTokenKey);
    await _storage.remove(ApiConfig.refreshTokenKey);
    await _storage.remove(ApiConfig.userDataKey);

    _accessToken.value = '';
    _refreshToken.value = '';
    _user.value = null;
    _isLoggedIn.value = false;
  }

  /// Check if user has a specific role
  bool hasRole(String roleName) {
    return _user.value?.role?.name?.toLowerCase() == roleName.toLowerCase();
  }

  /// Get full user name or email as fallback
  String getDisplayName() {
    return _user.value?.fullName ?? _user.value?.email ?? 'User';
  }

  /// Get formatted phone number
  String? getFormattedPhone() {
    final phone = _user.value?.phone;
    if (phone == null) return null;
    return '${phone.countryCode} ${phone.number}';
  }

  /// Check if user is commercial and has complete information
  bool hasCompleteCommercialInfo() {
    final commercialInfo = _user.value?.commercialInformation;
    if (commercialInfo == null) return false;

    return commercialInfo.companyName != null &&
           commercialInfo.commercialRegNum != null &&
           commercialInfo.licenseNumber != null;
  }
}
