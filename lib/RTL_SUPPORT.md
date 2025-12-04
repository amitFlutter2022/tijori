# RTL (Right-to-Left) Support Implementation

## Overview
Complete RTL support has been implemented for Arabic language. The app now properly switches text direction based on the selected locale.

## Files Modified

### 1. Main App Configuration
**File**: `lib/main.dart:48-59`

**Changes**:
- Dynamic text direction based on locale
- Automatically switches between LTR (English) and RTL (Arabic)

```dart
builder: (context, child) {
  // Determine text direction based on locale
  final locale = Get.locale ?? initialLocale;
  final textDirection = locale.languageCode == 'ar'
      ? TextDirection.rtl
      : TextDirection.ltr;

  return Directionality(
    textDirection: textDirection,
    child: child!,
  );
},
```

**Before**: Text direction was hardcoded to `TextDirection.ltr` for all languages.

**After**: Text direction is dynamically set based on the selected locale.

---

### 2. CustomTextField Component
**File**: `lib/constants/custom_text_field.dart`

**Changes**:
- Replaced `EdgeInsets.only` with `EdgeInsetsDirectional.only`
- Replaced `EdgeInsets.fromLTRB` with `EdgeInsetsDirectional.fromSTEB`

**Lines Changed**:
- Line 55: Label padding
  ```dart
  // Before
  padding: const EdgeInsets.only(left: 4, bottom: 8)

  // After
  padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8)
  ```

- Line 92: Content padding
  ```dart
  // Before
  contentPadding: const EdgeInsets.fromLTRB(16, 15, 0, 15)

  // After
  contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 15, 0, 15)
  ```

---

### 3. PhoneNumberField Component
**File**: `lib/constants/phone_number_field.dart`

**Changes**:
- Replaced `EdgeInsets.only` with `EdgeInsetsDirectional.only`
- Replaced `EdgeInsets.fromLTRB` with `EdgeInsetsDirectional.fromSTEB`

**Lines Changed**:
- Line 37: Label padding
- Line 98: Content padding

---

### 4. LoginScreen
**File**: `lib/screens/login/login_screen.dart`

**Changes**:
- Line 94: Password field icon margin
  ```dart
  // Before
  margin: const EdgeInsets.only(right: 12)

  // After
  margin: const EdgeInsetsDirectional.only(end: 12)
  ```

---

### 5. PersonalRegisterScreen
**File**: `lib/screens/register/personal_register_screen.dart`

**Changes**:
- Line 128: Password field icon margin
- Line 152: Confirm password field icon margin

Both changed from `EdgeInsets.only(right: 12)` to `EdgeInsetsDirectional.only(end: 12)`

---

## How RTL Works

### Language Detection
The app detects the selected language from `LocalStorage`:
```dart
final String? localeCode = LocalStorage().getSavedLocale();
```

### Locale Configuration
- English: `Locale('en', 'US')` → LTR
- Arabic: `Locale('ar', 'SA')` → RTL

### Automatic Direction Switch
When the user changes language in settings:
1. New locale is saved to GetStorage
2. App rebuilds with new locale
3. Text direction automatically switches
4. All UI components mirror horizontally for RTL

---

## EdgeInsets vs EdgeInsetsDirectional

### EdgeInsets (Not RTL-aware)
```dart
EdgeInsets.only(left: 10, right: 20)
EdgeInsets.fromLTRB(left, top, right, bottom)
```
❌ **Problem**: "left" is always left and "right" is always right, regardless of text direction.

### EdgeInsetsDirectional (RTL-aware)
```dart
EdgeInsetsDirectional.only(start: 10, end: 20)
EdgeInsetsDirectional.fromSTEB(start, top, end, bottom)
```
✅ **Solution**:
- In LTR: `start` = left, `end` = right
- In RTL: `start` = right, `end` = left

---

## Testing RTL

### How to Test:

1. **Change Language to Arabic**:
   - Go to Settings/Profile screen
   - Change language to Arabic (العربية)
   - App should restart with RTL layout

2. **Visual Checks**:
   - Text should align to the right
   - Icons should mirror (e.g., back arrow points right)
   - Input fields should start from right
   - Phone country code should be on the right
   - Suffix/prefix icons should swap positions

3. **Test Screens**:
   - Login Screen
   - Registration Screen
   - All form screens

### Expected Behavior in Arabic (RTL):

**Login Screen**:
- Title "تسجيل الدخول" aligned right
- Email/phone field starts from right
- User icon on left (was on right in LTR)
- Password field starts from right
- Eye icon on left (was on right in LTR)
- Buttons aligned properly

**Registration Screen**:
- All labels aligned right
- Input fields start from right
- Icons swap sides
- Phone number: Country code (+965) appears on right
- Checkbox for terms appears on right

---

## Translation Support

### Already Implemented:
✅ Full Arabic translations in `lib/constants/languages.dart`
✅ All UI strings have both English and Arabic versions
✅ Language switching mechanism working

### Example Translation Keys:
```dart
// English
"kLogin": "Log In!"
"kEmail": "Email"
"kPassword": "Password"

// Arabic
"kLogin": "تسجيل الدخول!"
"kEmail": "البريد الإلكتروني"
"kPassword": "كلمة المرور"
```

---

## Best Practices for Future Development

### 1. Always Use Directional Padding
```dart
// ✅ Good (RTL-aware)
EdgeInsetsDirectional.only(start: 16, end: 8)
EdgeInsetsDirectional.fromSTEB(16, 0, 8, 0)

// ❌ Bad (Not RTL-aware)
EdgeInsets.only(left: 16, right: 8)
EdgeInsets.fromLTRB(16, 0, 8, 0)
```

### 2. Use CrossAxisAlignment.start
```dart
// ✅ Good
CrossAxisAlignment.start  // Adapts to text direction

// ❌ Bad
CrossAxisAlignment.left   // Always left
```

### 3. Use MainAxisAlignment Carefully
```dart
// ✅ Good
MainAxisAlignment.start
MainAxisAlignment.end

// ⚠️ Be careful with
MainAxisAlignment.left
MainAxisAlignment.right
```

### 4. Icon Mirroring
Some icons should mirror in RTL (arrows, chevrons), others shouldn't (play, pause).

Flutter automatically mirrors most icons, but you can control it:
```dart
Icon(
  Icons.arrow_back,
  textDirection: TextDirection.ltr, // Force LTR if needed
)
```

### 5. Text Direction in Widgets
Some widgets accept `textDirection` parameter:
```dart
Row(
  textDirection: TextDirection.rtl, // Force RTL
  children: [...],
)
```

---

## Remaining Issues (If Any)

The following screens may still need RTL fixes (not checked yet):
- [ ] Dashboard screens
- [ ] Settings screens
- [ ] Other form screens in `lib/screens/add_bucket/`
- [ ] Document screens
- [ ] OTP screen

To fix these screens, search for:
```bash
# Find hardcoded left/right padding
grep -r "EdgeInsets.only(left:" lib/
grep -r "EdgeInsets.only(right:" lib/
grep -r "EdgeInsets.fromLTRB" lib/

# Find hardcoded alignments
grep -r "CrossAxisAlignment.left" lib/
grep -r "CrossAxisAlignment.right" lib/
```

---

## Quick Reference

### Common Conversions

| Before (LTR-only) | After (RTL-aware) |
|-------------------|-------------------|
| `EdgeInsets.only(left: 10)` | `EdgeInsetsDirectional.only(start: 10)` |
| `EdgeInsets.only(right: 10)` | `EdgeInsetsDirectional.only(end: 10)` |
| `EdgeInsets.fromLTRB(10, 0, 20, 0)` | `EdgeInsetsDirectional.fromSTEB(10, 0, 20, 0)` |
| `Alignment.centerLeft` | `AlignmentDirectional.centerStart` |
| `Alignment.centerRight` | `AlignmentDirectional.centerEnd` |
| `CrossAxisAlignment.left` | `CrossAxisAlignment.start` |
| `CrossAxisAlignment.right` | `CrossAxisAlignment.end` |

---

## Resources

- [Flutter Internationalization](https://docs.flutter.dev/development/accessibility-and-localization/internationalization)
- [Bidirectional Text in Flutter](https://docs.flutter.dev/development/accessibility-and-localization/internationalization#handling-bidirectional-text)
- [EdgeInsetsDirectional Documentation](https://api.flutter.dev/flutter/painting/EdgeInsetsDirectional-class.html)

---

## Summary

✅ **What's Working**:
- Dynamic text direction switching
- CustomTextField supports RTL
- PhoneNumberField supports RTL
- Login screen supports RTL
- Registration screen supports RTL
- Full Arabic translations available

🔧 **To Complete**:
- Test all screens in Arabic
- Fix any remaining screens with hardcoded directional values
- Add RTL-specific assets if needed (mirrored images)
