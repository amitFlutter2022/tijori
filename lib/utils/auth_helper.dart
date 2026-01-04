import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../api/models/login_response.dart';

/// Convenient helper methods to access authentication data
/// from anywhere in the app without importing AuthController
///
/// Usage Examples:
/// ```dart
/// if (isLoggedIn) {
///   print('User is logged in');
///   print('User name: $currentUserName');
///   print('Access token: $accessToken');
/// }
/// ```

/// Get AuthController instance
AuthController get authController => AuthController.instance;

/// Check if user is logged in
bool get isLoggedIn => authController.isLoggedIn;

/// Get current user data
UserData? get currentUser => authController.user;

/// Get access token
String get accessToken => authController.accessToken;

/// Get refresh token
String get refreshToken => authController.refreshToken;

/// Get user ID
String? get currentUserId => authController.userId;

/// Get user name
String? get currentUserName => authController.userName;

/// Get user email
String? get currentUserEmail => authController.userEmail;

/// Get user phone
String? get currentUserPhone => authController.userPhone;

/// Get user avatar URL
String? get currentUserAvatar => authController.userAvatar;

/// Check if user is commercial
bool get isCommercialUser => authController.isCommercialUser;

/// Check if user is verified
bool get isUserVerified => authController.isUserVerified;

/// Get display name (full name or email as fallback)
String get displayName => authController.getDisplayName();

/// Get formatted phone number
String? get formattedPhone => authController.getFormattedPhone();

/// Check if user has specific role
bool hasRole(String roleName) => authController.hasRole(roleName);

/// Check if commercial user has complete information
bool get hasCompleteCommercialInfo => authController.hasCompleteCommercialInfo();
