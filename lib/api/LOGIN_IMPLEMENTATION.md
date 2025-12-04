# Login API Implementation

## Overview
Complete login implementation using Dio and GetX with proper validation for email/phone input.

## Files Created/Modified

### 1. API Configuration
- **lib/api/config/api_config.dart** - Added UAT/PROD environment support
  - UAT URL: `https://tijori-api.vkapsprojects.com/api/v1`
  - PROD URL: `https://tijori-api.vkapsprojects.com/api/v1`
  - Login Endpoint: `/auth/login`

### 2. Models
- **lib/api/models/login_request.dart** - Request model with `emailOrPhone` and `password`
- **lib/api/models/login_response.dart** - Complete response models including:
  - LoginResponse
  - UserData
  - PhoneData
  - RoleData
  - CommercialInformation
  - CompanyDocuments
  - DocumentData

### 3. Service
- **lib/api/services/auth_service.dart** - Updated login method to use new models

### 4. Controller
- **lib/screens/login/login_controller.dart** - GetX controller with:
  - Email/Phone validation (supports both formats)
  - Password validation (minimum 6 characters)
  - Loading state management
  - Success/Error handling with snackbars
  - Navigation to dashboard on success

### 5. UI
- **lib/screens/login/login_screen.dart** - Converted to StatelessWidget using GetX
  - Real-time validation
  - Loading indicator during API call
  - Password visibility toggle
  - Success/Error snackbars at bottom of screen

### 6. Initialization
- **lib/main.dart** - Added GetStorage initialization

## API Request Format
```json
{
  "emailOrPhone": "govindrajput89@gmail.com",
  "password": "your_password"
}
```

## Success Response Format
```json
{
  "success": true,
  "statusCode": 200,
  "message": "Login successful",
  "data": {
    "access_token": "...",
    "refresh_token": "...",
    "user": {
      "_id": "...",
      "fullName": "...",
      "email": "...",
      "phone": {
        "country_code": "...",
        "number": "..."
      },
      "role": {
        "_id": "...",
        "name": "..."
      },
      "commercialInformation": { ... }
    }
  }
}
```

## Error Response Format
```json
{
  "success": false,
  "statusCode": 401,
  "message": "Invalid credentials"
}
```

## Features

### 1. Smart Email/Phone Validation
The validator accepts both email and phone number formats:
- Email: Validates using regex pattern
- Phone: Validates using digit pattern (minimum 10 digits)
- Shows appropriate error messages

### 2. Secure Password Handling
- Minimum 6 characters validation
- Show/hide password toggle
- Obscured text input

### 3. Loading State
- Shows CircularProgressIndicator during API call
- Disables form during loading

### 4. Success Handling
- Saves access token, refresh token, and user data to GetStorage
- Navigates to dashboard using `Get.offAllNamed()`
- Shows success snackbar at bottom

### 5. Error Handling
- Shows error message from API in snackbar
- Snackbar appears at bottom of screen
- Red background for errors, green for success
- Auto-dismiss after 2-3 seconds

## Usage

### Run the app:
```bash
flutter pub get
flutter run
```

### Test Login:
1. Navigate to Login Screen
2. Enter email or phone number in first field
3. Enter password (minimum 6 characters)
4. Tap "SIGN IN" button
5. On success: Navigate to dashboard
6. On error: Show error message in snackbar

## Environment Switching

To switch between UAT and PROD, update in `lib/api/config/api_config.dart:5`:

```dart
static const Environment currentEnvironment = Environment.uat; // or Environment.prod
```

## Token Management

Tokens are automatically:
- Saved to GetStorage on successful login
- Added to headers for all API requests (via AuthInterceptor)
- Refreshed on 401 responses
- Cleared on logout

## Next Steps

1. Test with actual backend API
2. Implement logout functionality
3. Add biometric authentication (optional)
4. Implement remember me functionality
5. Add social login (Apple, Google)
