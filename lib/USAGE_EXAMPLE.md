# Real-World Usage Examples

## Example 1: Simple Profile Screen

```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'utils/auth_helper.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Check if user is logged in
    if (!isLoggedIn) {
      return Center(child: Text('Please login first'));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Show avatar
            if (currentUserAvatar != null)
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(currentUserAvatar!),
                ),
              ),

            SizedBox(height: 20),

            // Show user info
            Text('Name: $displayName', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Email: ${currentUserEmail ?? "Not provided"}'),
            SizedBox(height: 8),
            Text('Phone: ${formattedPhone ?? "Not provided"}'),
            SizedBox(height: 8),

            // Show verification badge
            if (isUserVerified)
              Chip(
                label: Text('Verified'),
                backgroundColor: Colors.green[100],
              ),

            SizedBox(height: 20),

            // Show account type
            if (isCommercialUser)
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Commercial Account',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      Text('Company: ${currentUser?.commercialInformation?.companyName ?? "N/A"}'),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
```

---

## Example 2: Dashboard with Conditional Features

```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'utils/auth_helper.dart';
import 'api/services/auth_service.dart';

class DashboardScreen extends StatelessWidget {
  final authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          // Logout button
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await authService.logout();
              Get.offAllNamed('/login');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Welcome message
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Welcome back, $displayName!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          // Show different features based on user type
          if (isCommercialUser) ...[
            _buildCommercialFeatures(),
          ] else ...[
            _buildPersonalFeatures(),
          ],

          // Admin features (if user has admin role)
          if (hasRole('admin'))
            ListTile(
              leading: Icon(Icons.admin_panel_settings),
              title: Text('Admin Panel'),
              onTap: () => Get.toNamed('/admin'),
            ),
        ],
      ),
    );
  }

  Widget _buildCommercialFeatures() {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.business),
          title: Text('Company Management'),
          onTap: () {},
        ),
        ListTile(
          leading: Icon(Icons.people),
          title: Text('Employee Management'),
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildPersonalFeatures() {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.person),
          title: Text('Personal Documents'),
          onTap: () {},
        ),
        ListTile(
          leading: Icon(Icons.favorite),
          title: Text('Favorites'),
          onTap: () {},
        ),
      ],
    );
  }
}
```

---

## Example 3: Authenticated API Call

```dart
import 'package:dio/dio.dart';
import 'utils/auth_helper.dart';

class UserRepository {
  final dio = Dio();

  Future<Map<String, dynamic>> getUserProfile() async {
    // Add auth token to request
    final response = await dio.get(
      'https://api.example.com/user/profile',
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      ),
    );

    return response.data;
  }

  Future<void> updateProfile(Map<String, dynamic> data) async {
    await dio.put(
      'https://api.example.com/user/profile',
      data: data,
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      ),
    );
  }
}
```

---

## Example 4: Reactive UI with GetX

```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/auth_controller.dart';

class LiveUserInfoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // This will automatically rebuild when auth state changes
      final auth = AuthController.instance;

      if (!auth.isLoggedIn) {
        return Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text('Not logged in'),
          ),
        );
      }

      return Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                auth.userName ?? 'User',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(auth.userEmail ?? ''),
              SizedBox(height: 4),
              if (auth.isUserVerified)
                Icon(Icons.verified, color: Colors.green, size: 20),
            ],
          ),
        ),
      );
    });
  }
}
```

---

## Example 5: Protected Route Middleware

```dart
// lib/middlewares/auth_middleware.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'utils/auth_helper.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    // Redirect to login if not authenticated
    if (!isLoggedIn) {
      Get.snackbar(
        'Authentication Required',
        'Please login to continue',
        snackPosition: SnackPosition.BOTTOM,
      );
      return RouteSettings(name: '/login');
    }

    // Check if commercial user trying to access commercial routes
    if (route?.startsWith('/commercial') == true && !isCommercialUser) {
      Get.snackbar(
        'Access Denied',
        'This feature is only for commercial accounts',
        snackPosition: SnackPosition.BOTTOM,
      );
      return RouteSettings(name: '/dashboard');
    }

    return null; // Continue to the route
  }
}

// Usage in routes.dart
GetPage(
  name: '/dashboard',
  page: () => DashboardScreen(),
  middlewares: [AuthMiddleware()],
),
```

---

## Example 6: Login Controller

```dart
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'api/services/auth_service.dart';
import 'api/models/login_request.dart';
import 'utils/auth_helper.dart';

class LoginController extends GetxController {
  final authService = AuthService();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;

  Future<void> login() async {
    isLoading.value = true;

    try {
      final response = await authService.login(
        LoginRequest(
          email: emailController.text.trim(),
          password: passwordController.text,
        ),
      );

      if (response.success) {
        // Auth data is automatically saved by AuthService!
        Get.snackbar('Success', 'Logged in successfully');

        // Navigate based on user type
        if (isCommercialUser) {
          Get.offAllNamed('/commercial-dashboard');
        } else {
          Get.offAllNamed('/dashboard');
        }
      } else {
        Get.snackbar('Error', response.message ?? 'Login failed');
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
```

---

## Example 7: Settings Screen with Logout

```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'utils/auth_helper.dart';
import 'api/services/auth_service.dart';

class SettingsScreen extends StatelessWidget {
  final authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: ListView(
        children: [
          // User info header
          ListTile(
            leading: CircleAvatar(
              backgroundImage: currentUserAvatar != null
                  ? NetworkImage(currentUserAvatar!)
                  : null,
              child: currentUserAvatar == null
                  ? Icon(Icons.person)
                  : null,
            ),
            title: Text(displayName),
            subtitle: Text(currentUserEmail ?? ''),
          ),

          Divider(),

          // Account type
          ListTile(
            leading: Icon(Icons.account_circle),
            title: Text('Account Type'),
            subtitle: Text(isCommercialUser ? 'Commercial' : 'Personal'),
          ),

          // Verification status
          ListTile(
            leading: Icon(
              isUserVerified ? Icons.verified : Icons.error,
              color: isUserVerified ? Colors.green : Colors.orange,
            ),
            title: Text('Verification Status'),
            subtitle: Text(isUserVerified ? 'Verified' : 'Not Verified'),
          ),

          Divider(),

          // Edit profile
          ListTile(
            leading: Icon(Icons.edit),
            title: Text('Edit Profile'),
            onTap: () => Get.toNamed('/edit-profile'),
          ),

          // Change password
          ListTile(
            leading: Icon(Icons.lock),
            title: Text('Change Password'),
            onTap: () => Get.toNamed('/change-password'),
          ),

          Divider(),

          // Logout button
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () async {
              // Show confirmation dialog
              final confirm = await Get.dialog<bool>(
                AlertDialog(
                  title: Text('Logout'),
                  content: Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(result: false),
                      child: Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Get.back(result: true),
                      child: Text('Logout'),
                    ),
                  ],
                ),
              );

              if (confirm == true) {
                await authService.logout();
                Get.offAllNamed('/login');
              }
            },
          ),
        ],
      ),
    );
  }
}
```

---

These examples show real-world usage of the auth system. Copy and adapt them as needed! 🚀
