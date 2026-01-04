# Auth Quick Reference - Copy & Paste Examples

## 🚀 Quick Start

### Import the helper
```dart
import 'utils/auth_helper.dart';
```

---

## 📋 Common Use Cases

### 1. Check if user is logged in
```dart
if (isLoggedIn) {
  // User is authenticated
} else {
  // User needs to login
}
```

### 2. Get current user's name
```dart
Text('Welcome, $currentUserName')
```

### 3. Get current user's email
```dart
Text(currentUserEmail ?? 'No email')
```

### 4. Get access token for API calls
```dart
dio.options.headers['Authorization'] = 'Bearer $accessToken';
```

### 5. Show user avatar
```dart
CircleAvatar(
  backgroundImage: currentUserAvatar != null
    ? NetworkImage(currentUserAvatar!)
    : null,
)
```

### 6. Check if commercial user
```dart
if (isCommercialUser) {
  // Show commercial features
} else {
  // Show personal features
}
```

### 7. Logout user
```dart
import 'api/services/auth_service.dart';

final authService = AuthService();
await authService.logout();
Get.offAllNamed('/login');
```

### 8. Display user info
```dart
Column(
  children: [
    Text('ID: $currentUserId'),
    Text('Name: $currentUserName'),
    Text('Email: $currentUserEmail'),
    Text('Phone: $currentUserPhone'),
    Text('Verified: ${isUserVerified ? "Yes" : "No"}'),
  ],
)
```

### 9. Reactive UI (auto-updates)
```dart
import 'package:get/get.dart';
import 'controllers/auth_controller.dart';

Obx(() {
  final auth = AuthController.instance;
  if (auth.isLoggedIn) {
    return Text('Logged in as: ${auth.userName}');
  }
  return Text('Not logged in');
})
```

### 10. Protect a screen
```dart
class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (!isLoggedIn) {
      // Redirect to login
      Future.microtask(() => Get.offAllNamed('/login'));
      return SizedBox();
    }

    return Scaffold(
      appBar: AppBar(title: Text('Protected Screen')),
      body: Text('Welcome $currentUserName'),
    );
  }
}
```

---

## 🔑 All Available Variables

| Variable | Type | Description |
|----------|------|-------------|
| `isLoggedIn` | `bool` | Is user authenticated? |
| `currentUser` | `UserData?` | Complete user object |
| `accessToken` | `String` | JWT access token |
| `refreshToken` | `String` | JWT refresh token |
| `currentUserId` | `String?` | User's ID |
| `currentUserName` | `String?` | User's full name |
| `currentUserEmail` | `String?` | User's email |
| `currentUserPhone` | `String?` | User's phone |
| `currentUserAvatar` | `String?` | Avatar URL |
| `isCommercialUser` | `bool` | Is commercial account? |
| `isUserVerified` | `bool` | Is user verified? |
| `displayName` | `String` | Name or email fallback |
| `formattedPhone` | `String?` | Phone with country code |

---

## 🛠️ Helper Methods

### `hasRole(String roleName)`
```dart
if (hasRole('admin')) {
  // Show admin panel
}
```

### `hasCompleteCommercialInfo`
```dart
if (hasCompleteCommercialInfo) {
  // Show full commercial dashboard
} else {
  // Prompt to complete profile
}
```

---

## 💾 Advanced: Direct Controller Access

```dart
import 'controllers/auth_controller.dart';

final authController = AuthController.instance;

// Update user data after editing profile
await authController.updateUserData(updatedUser);

// Update access token after refresh
await authController.updateAccessToken(newToken);

// Clear all auth data
await authController.clearAuthData();

// Save complete auth data (after login)
await authController.saveAuthData(
  accessToken: 'token...',
  refreshToken: 'refresh...',
  userData: userDataObject,
);
```

---

## 📱 Platform-Specific Examples

### Making authenticated API call
```dart
import 'package:dio/dio.dart';
import 'utils/auth_helper.dart';

final response = await dio.get(
  'https://api.example.com/profile',
  options: Options(
    headers: {'Authorization': 'Bearer $accessToken'},
  ),
);
```

### Conditional navigation
```dart
import 'utils/auth_helper.dart';

ElevatedButton(
  onPressed: () {
    if (isLoggedIn) {
      Get.toNamed('/dashboard');
    } else {
      Get.toNamed('/login');
    }
  },
  child: Text('Continue'),
)
```

### Show different UI based on user type
```dart
import 'utils/auth_helper.dart';

Widget build(BuildContext context) {
  if (!isLoggedIn) return LoginScreen();
  if (isCommercialUser) return CommercialDashboard();
  return PersonalDashboard();
}
```

---

## ⚠️ Important Notes

1. ✅ Always check `isLoggedIn` before accessing user data
2. ✅ Use `??` operator for nullable fields (e.g., `currentUserName ?? 'Guest'`)
3. ✅ Import `utils/auth_helper.dart` for easiest access
4. ✅ AuthController is initialized automatically in `main.dart`
5. ✅ Auth data persists across app restarts

---

## 🎯 Remember

- **Login**: Auth data is saved automatically ✅
- **Logout**: Call `authService.logout()` ✅
- **Access data**: Import `auth_helper.dart` ✅
- **Reactive UI**: Use `Obx()` with `AuthController.instance` ✅

That's it! Happy coding! 🚀
