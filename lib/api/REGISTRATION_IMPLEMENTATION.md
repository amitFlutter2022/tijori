# Personal Registration API Implementation

## Overview
Complete registration implementation for personal accounts using Dio and GetX with comprehensive validation.

## Files Created/Modified

### 1. Models
- **lib/api/models/register_request.dart** - Request model with:
  - `fullName` - User's full name
  - `email` - User's email address
  - `password` - User's password
  - `phone` - Phone object with country_code and number
  - `isCommercial` - Always false for personal registration

- **lib/api/models/register_response.dart** - Response model with:
  - `success` - Boolean status
  - `statusCode` - HTTP status code
  - `message` - Success/Error message

### 2. Service
- **lib/api/services/auth_service.dart** - Updated register method to use RegisterRequest model

### 3. Controller
- **lib/screens/register/personal_register_controller.dart** - GetX controller with:
  - All form field controllers
  - Observable states for loading, password visibility, terms acceptance
  - Comprehensive validation methods
  - Registration API call with success/error handling

### 4. UI
- **lib/screens/register/personal_register_screen.dart** - Converted to StatelessWidget using GetX
  - Real-time validation
  - Password visibility toggles
  - Terms and conditions checkbox
  - Loading indicator
  - Success/Error snackbars

## API Request Format
```json
{
  "fullName": "test user",
  "email": "test@gmail.com",
  "password": "Password@123",
  "phone": {
    "country_code": "+965",
    "number": "12345678"
  },
  "isCommercial": false
}
```

## Success Response Format
```json
{
  "success": true,
  "statusCode": 200,
  "message": "Registration initiated successfully. OTP sent to your phone +96512345678."
}
```

## Error Response Format
```json
{
  "success": false,
  "statusCode": 400,
  "message": "Email already exists"
}
```

## Validation Rules

### 1. Full Name
- **Required**: Yes
- **Min Length**: 2 characters
- **Error Messages**:
  - "Please enter your full name"
  - "Full name must be at least 2 characters"

### 2. Phone Number
- **Required**: Yes
- **Length**: Exactly 8 digits
- **Country Code**: Fixed as +965
- **Format**: Numbers only (cleaned automatically)
- **Error Messages**:
  - "Please enter your phone number"
  - "Phone number must be exactly 8 digits"

### 3. Email
- **Required**: Yes
- **Format**: Valid email pattern
- **Regex**: `^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$`
- **Error Messages**:
  - "Please enter your email"
  - "Please enter a valid email"

### 4. Password
- **Required**: Yes
- **Min Length**: 8 characters
- **Must Contain**:
  - At least 1 uppercase letter (A-Z)
  - At least 1 lowercase letter (a-z)
  - At least 1 number (0-9)
  - At least 1 special character (!@#$%^&*(),.?":{}|<>)
- **Must NOT Contain**: Spaces
- **Error Messages**:
  - "Please enter a password"
  - "Password should not contain spaces"
  - "Password must be at least 8 characters"
  - "Password must contain at least 1 uppercase letter"
  - "Password must contain at least 1 lowercase letter"
  - "Password must contain at least 1 number"
  - "Password must contain at least 1 special character"

### 5. Confirm Password
- **Required**: Yes
- **Must Match**: Password field
- **Error Messages**:
  - "Please confirm your password"
  - "Passwords do not match"

### 6. Terms and Conditions
- **Required**: Yes (must be checked)
- **Validation**: Checked before API call
- **Error Message**: "Please accept the terms and conditions" (shown in snackbar)

## Features

### 1. Smart Field Validation
- Real-time validation on submit
- Clear, specific error messages
- Field-level validation functions

### 2. Password Security
- Comprehensive password strength validation
- Show/hide password toggle for both fields
- No spaces allowed
- Must meet all complexity requirements

### 3. Phone Number Handling
- Fixed country code: +965
- Automatic cleaning of phone input (removes non-digits)
- Exact 8-digit validation
- Formatted for API request

### 4. Loading State
- Shows CircularProgressIndicator during API call
- Disables form during loading

### 5. Success Handling
- Shows success message in snackbar
- Navigates to OTP screen with:
  - `isMobile: true`
  - `isForgotPassword: false`
  - `email`: User's email
  - `phone`: Full phone with country code

### 6. Error Handling
- Shows error message from API in snackbar
- Snackbar appears at bottom of screen
- Red background for errors, green for success
- Auto-dismiss after 2-3 seconds

### 7. Terms Validation
- Must be checked before registration
- Shows error snackbar if not checked
- Toggle by clicking checkbox or text

## Controller Methods

### Validation Methods
```dart
String? validateFullName(String? value)
String? validatePhone(String? value)
String? validateEmail(String? value)
String? validatePassword(String? value)
String? validateConfirmPassword(String? value)
```

### Toggle Methods
```dart
void togglePasswordVisibility()
void toggleConfirmPasswordVisibility()
void toggleAgreeToTerms()
```

### API Method
```dart
Future<void> register()
```

## Usage Example

### Test Registration:
1. Navigate to Personal Registration Screen
2. Enter full name (min 2 characters)
3. Enter phone number (exactly 8 digits)
4. Enter valid email
5. Enter password meeting all requirements (e.g., "Password@123")
6. Confirm password (must match)
7. Check terms and conditions checkbox
8. Tap "REGISTER" button
9. On success: Navigate to OTP screen
10. On error: Show error message in snackbar

## Password Examples

### Valid Passwords:
- `Password@123`
- `MyPass#456`
- `Secure$Pass1`
- `Test@Word9`

### Invalid Passwords:
- `password` - Missing uppercase, number, and special character
- `PASSWORD123` - Missing lowercase and special character
- `Password123` - Missing special character
- `Pass@1` - Too short (less than 8 characters)
- `Pass word@123` - Contains space

## Navigation Flow

1. **Registration Screen** → Fill form and submit
2. **API Call** → Success/Error
3. **On Success** → Navigate to OTP Screen with:
   - Email
   - Phone number with country code
   - Mobile verification flag
4. **On Error** → Show error, stay on registration screen

## Testing

### Test Data:
```dart
// Valid test data
Full Name: "Test User"
Phone: "12345678"
Email: "test@example.com"
Password: "Password@123"
Confirm Password: "Password@123"
Terms: Checked
```

### Expected Results:
- Success: OTP sent message, navigate to OTP screen
- Email exists: "Email already exists" error
- Invalid data: Specific validation error messages

## Notes

- Country code is hardcoded to +965 (Kuwait)
- Phone number must be exactly 8 digits
- Password validation is comprehensive and strict
- Terms must be checked or registration will be blocked
- All validation happens before API call
- Phone number is automatically cleaned (spaces/dashes removed)
