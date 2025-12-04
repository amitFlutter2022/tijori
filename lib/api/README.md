# API Implementation Guide

This directory contains a complete API implementation using Dio for the Tijori Flutter project.

## Structure

```
api/
├── config/
│   └── api_config.dart          # API configuration and constants
├── interceptors/
│   ├── auth_interceptor.dart    # Token management and refresh
│   └── connectivity_interceptor.dart  # Network connectivity check
├── exceptions/
│   └── api_exception.dart       # Custom exception handling
├── models/
│   ├── api_response.dart        # Generic API response wrapper
│   └── user_model.dart          # Example user model
├── services/
│   ├── base_api_service.dart    # Base service with common methods
│   └── auth_service.dart        # Example authentication service
└── dio_client.dart              # Dio client singleton
```

## Setup

### 1. Install Dependencies

First, run:
```bash
flutter pub get
```

### 2. Initialize GetStorage

In your `main.dart`, initialize GetStorage before running the app:

```dart
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(MyApp());
}
```

### 3. Configure API Base URL

Update the base URL in `lib/api/config/api_config.dart`:

```dart
static const String baseUrl = 'https://your-api-url.com/api';
```

## Usage Examples

### Using Auth Service

```dart
import 'package:tijori/api/services/auth_service.dart';

final authService = AuthService();

// Login
final response = await authService.login(
  email: 'user@example.com',
  password: 'password123',
);

if (response.success) {
  // Save tokens
  await authService.saveAuthData(
    accessToken: response.data['access_token'],
    refreshToken: response.data['refresh_token'],
    userData: response.data['user'],
  );

  // Navigate to home
  Get.offAllNamed('/home');
} else {
  // Show error
  Get.snackbar('Error', response.message ?? 'Login failed');
}

// Register
final registerResponse = await authService.register(
  name: 'John Doe',
  email: 'john@example.com',
  phone: '+1234567890',
  password: 'password123',
  accountType: 'personal', // or 'commercial'
);

// Check if logged in
bool isLoggedIn = authService.isLoggedIn();

// Get current user
UserModel? user = authService.getCurrentUser();

// Logout
await authService.logout();
```

### Creating Custom Services

Create a new service by extending `BaseApiService`:

```dart
import '../config/api_config.dart';
import '../models/api_response.dart';
import 'base_api_service.dart';

class BucketService extends BaseApiService {
  // Get all buckets
  Future<ApiResponse<List<BucketModel>>> getBuckets() async {
    return await handleApiCallList(
      () => get('/buckets'),
      fromJson: (json) => BucketModel.fromJson(json),
    );
  }

  // Get single bucket
  Future<ApiResponse<BucketModel>> getBucket(int id) async {
    return await handleApiCall(
      () => get('/buckets/$id'),
      fromJson: (data) => BucketModel.fromJson(data),
    );
  }

  // Create bucket
  Future<ApiResponse<BucketModel>> createBucket(Map<String, dynamic> data) async {
    return await handleApiCall(
      () => post('/buckets', data: data),
      fromJson: (data) => BucketModel.fromJson(data),
    );
  }

  // Update bucket
  Future<ApiResponse<BucketModel>> updateBucket(int id, Map<String, dynamic> data) async {
    return await handleApiCall(
      () => put('/buckets/$id', data: data),
      fromJson: (data) => BucketModel.fromJson(data),
    );
  }

  // Delete bucket
  Future<ApiResponse<void>> deleteBucket(int id) async {
    return await handleApiCall(
      () => delete('/buckets/$id'),
    );
  }

  // Upload file
  Future<ApiResponse<Map<String, dynamic>>> uploadDocument(
    String filePath,
    int bucketId,
  ) async {
    final formData = FormData.fromMap({
      'bucket_id': bucketId,
      'file': await MultipartFile.fromFile(filePath),
    });

    return await handleApiCall(
      () => upload('/documents/upload', formData),
    );
  }
}
```

### Using with GetX Controller

```dart
import 'package:get/get.dart';
import 'package:tijori/api/services/auth_service.dart';

class LoginController extends GetxController {
  final authService = AuthService();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields');
      return;
    }

    isLoading.value = true;

    try {
      final response = await authService.login(
        email: emailController.text,
        password: passwordController.text,
      );

      if (response.success && response.data != null) {
        await authService.saveAuthData(
          accessToken: response.data!['access_token'],
          refreshToken: response.data!['refresh_token'],
          userData: response.data!['user'],
        );

        Get.offAllNamed('/home');
      } else {
        Get.snackbar('Error', response.message ?? 'Login failed');
      }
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

## Features

### 1. Automatic Token Management
- Access tokens are automatically added to request headers
- Automatic token refresh on 401 responses
- Automatic logout on refresh failure

### 2. Network Connectivity Check
- Checks internet connectivity before making requests
- Returns appropriate error if no connection

### 3. Error Handling
- Comprehensive error handling for all HTTP status codes
- Custom exception with user-friendly messages
- Proper error extraction from API responses

### 4. Logging
- Pretty formatted request/response logs in debug mode
- Can be disabled in production by setting `enableLogging = false`

### 5. Type-Safe Responses
- Generic `ApiResponse<T>` wrapper for all API calls
- Type-safe model parsing
- Support for both single objects and lists

### 6. File Upload/Download
- Built-in support for file uploads with progress tracking
- File download with progress tracking

## API Response Format

The API is expected to return responses in this format:

```json
{
  "success": true,
  "message": "Operation successful",
  "data": {
    // Your data here
  }
}
```

For errors:
```json
{
  "success": false,
  "message": "Error message",
  "errors": {
    "field": ["Error details"]
  }
}
```

## Best Practices

1. Always check `response.success` before accessing data
2. Handle loading states in UI
3. Show appropriate error messages to users
4. Use type-safe models for all API responses
5. Keep API endpoints in `ApiConfig` for easy maintenance
6. Create separate services for different features
7. Use `handleApiCall` or `handleApiCallList` for consistent error handling

## Troubleshooting

### SSL Certificate Issues
If you encounter certificate issues in development, you can temporarily disable SSL verification (NOT recommended for production):

```dart
// In dio_client.dart
(_dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
  (HttpClient client) {
    client.badCertificateCallback =
      (X509Certificate cert, String host, int port) => true;
    return client;
  };
```

### CORS Issues
CORS issues are typically handled on the backend. Ensure your API has proper CORS headers.

### Token Refresh Loop
If you experience a token refresh loop, check:
1. The refresh token endpoint URL is correct
2. The refresh token is being saved properly
3. The backend is returning new tokens correctly
