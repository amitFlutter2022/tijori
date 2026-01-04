# Authentication Setup Guide

This guide explains how to use the authentication system in the Tijori app.

## Table of Contents
1. [Initial Setup](#initial-setup)
2. [Accessing Auth Data](#accessing-auth-data)
3. [Login Flow](#login-flow)
4. [Logout](#logout)
5. [Protected Routes](#protected-routes)
6. [Examples](#examples)

---

## Initial Setup

### 1. Initialize AuthController in main.dart

Make sure to initialize the `AuthController` when your app starts:

```dart
import 'package:get/get.dart';
import 'controllers/auth_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  // Initialize AuthController globally
  Get.put(AuthController());

  runApp(MyApp());
}
```

### 2. The AuthController is now ready to use throughout your app!

---

## Accessing Auth Data

There are **two ways** to access authentication data:

### Method 1: Using AuthController directly

```dart
import 'package:get/get.dart';
import 'controllers/auth_controller.dart';

// Get the controller
final authController = Get.find<AuthController>();

// Or use the instance getter
final authController = AuthController.instance;

// Check if logged in
if (authController.isLoggedIn) {
  print('User is logged in');
}

// Get user data
final user = authController.user;
print('User name: ${user?.fullName}');
```

### Method 2: Using Auth Helper (Recommended - Easiest!)

```dart
import 'utils/auth_helper.dart';

// Simple boolean check
if (isLoggedIn) {
  print('User is logged in');
}

// Get user information
print('User name: $currentUserName');
print('User email: $currentUserEmail');
print('User phone: $currentUserPhone');
print('Access token: $accessToken');
print('User ID: $currentUserId');

// Check user type
if (isCommercialUser) {
  print('This is a commercial account');
}

// Get display name (name or email as fallback)
print('Display name: $displayName');
```

---

## Available Auth Data

### Basic Information
- `isLoggedIn` - Boolean indicating if user is authenticated
- `currentUser` - Complete user data object
- `accessToken` - JWT access token for API calls
- `refreshToken` - JWT refresh token
- `currentUserId` - User's unique ID
- `currentUserName` - User's full name
- `currentUserEmail` - User's email address
- `currentUserPhone` - User's phone number
- `currentUserAvatar` - User's avatar URL

### User Status
- `isUserVerified` - Boolean indicating if user's email/phone is verified
- `isCommercialUser` - Boolean indicating if user is a commercial account
- `hasCompleteCommercialInfo` - Boolean indicating if commercial user has complete info

### Helper Methods
- `displayName` - Returns user's name or email as fallback
- `formattedPhone` - Returns formatted phone number (with country code)
- `hasRole(String roleName)` - Check if user has a specific role

---

## Login Flow

The login flow automatically saves authentication data:

```dart
import 'api/services/auth_service.dart';
import 'api/models/login_request.dart';

final authService = AuthService();

// Login
final response = await authService.login(
  LoginRequest(
    email: 'user@example.com',
    password: 'password123',
  ),
);

if (response.success) {
  // Auth data is automatically saved!
  // You can now access it using auth helpers
  print('Logged in as: $currentUserName');

  // Navigate to home
  Get.offAllNamed('/dashboard');
}
```

### Registration + OTP Flow

When user registers and verifies OTP:

```dart
// After OTP verification succeeds, the controller automatically:
// 1. Saves access token
// 2. Saves refresh token
// 3. Saves user data
// 4. Updates isLoggedIn to true

// You don't need to do anything manually!
```

---

## Logout

To logout and clear all auth data:

### Option 1: Using AuthService (Calls API)
```dart
import 'api/services/auth_service.dart';

final authService = AuthService();
await authService.logout();

// This will:
// 1. Call the logout API
// 2. Clear all stored auth data
// 3. Navigate user to login screen
```

### Option 2: Just Clear Local Data (No API Call)
```dart
import 'utils/auth_helper.dart';

await authController.clearAuthData();

// Manually navigate
Get.offAllNamed('/login');
```

---

## Protected Routes

Create a middleware to protect routes that require authentication:

```dart
// lib/middlewares/auth_middleware.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/auth_helper.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // If user is not logged in, redirect to login
    if (!isLoggedIn) {
      return const RouteSettings(name: '/login');
    }
    return null;
  }
}
```

Use in routes:

```dart
GetPage(
  name: '/dashboard',
  page: () => DashboardScreen(),
  middlewares: [AuthMiddleware()],
),
```

---

## Examples

### Example 1: Show user info in AppBar

```dart
import 'package:flutter/material.dart';
import 'utils/auth_helper.dart';

AppBar(
  title: Text('Welcome, $displayName'),
  actions: [
    if (currentUserAvatar != null)
      CircleAvatar(
        backgroundImage: NetworkImage(currentUserAvatar!),
      ),
  ],
)
```

### Example 2: Conditional UI based on user type

```dart
import 'utils/auth_helper.dart';

if (isCommercialUser) {
  // Show commercial dashboard
  return CommercialDashboard();
} else {
  // Show personal dashboard
  return PersonalDashboard();
}
```

### Example 3: Making authenticated API calls

```dart
import 'package:dio/dio.dart';
import 'utils/auth_helper.dart';

final dio = Dio();

// Add token to request headers
final response = await dio.get(
  'https://api.example.com/user/profile',
  options: Options(
    headers: {
      'Authorization': 'Bearer $accessToken',
    },
  ),
);
```

### Example 4: Update user data after profile edit

```dart
import 'utils/auth_helper.dart';
import 'api/models/login_response.dart';

// After updating user profile via API
final updatedUser = UserData.fromJson(response.data['user']);
await authController.updateUserData(updatedUser);

// The UI will automatically update if using Obx/GetBuilder
```

### Example 5: Reactive UI with GetX

```dart
import 'package:get/get.dart';
import 'controllers/auth_controller.dart';

// Automatically rebuild when auth state changes
Obx(() {
  if (AuthController.instance.isLoggedIn) {
    return Text('Logged in as: ${AuthController.instance.userName}');
  } else {
    return Text('Please login');
  }
})
```

---

## Best Practices

1. **Use auth_helper.dart** for quick access to auth data in UI
2. **Use AuthController** when you need reactive updates (with Obx)
3. **Always check `isLoggedIn`** before accessing user data
4. **Use middleware** to protect routes
5. **Clear auth data** on logout
6. **Update tokens** when refreshed

---

## Troubleshooting

### Q: Auth data is not persisting after app restart
**A:** Make sure `GetStorage.init()` is called before `Get.put(AuthController())`

### Q: Auth data is empty after login
**A:** Check if the API response format matches `LoginResponse` model

### Q: Can't access AuthController
**A:** Make sure you initialized it in main.dart with `Get.put(AuthController())`

### Q: How to refresh access token?
**A:** Use `authController.updateAccessToken(newToken)` after calling refresh token API

---

## Summary

✅ **Easy to use**: Just import `auth_helper.dart` and use variables like `isLoggedIn`, `currentUserName`
✅ **Automatic**: Login/logout automatically saves/clears data
✅ **Reactive**: Use with Obx for automatic UI updates
✅ **Type-safe**: All user data is properly typed
✅ **Persistent**: Data survives app restarts

Happy coding! 🚀
