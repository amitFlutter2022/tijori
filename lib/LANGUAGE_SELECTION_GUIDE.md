# Language Selection Implementation Guide

## Overview
Complete language selection system implemented with a bottom sheet UI, allowing users to switch between English and Arabic languages from the Settings screen.

---

## Files Created

### 1. Language Controller
**File**: `lib/controllers/language_controller.dart`

**Purpose**: Manages language state and provides methods to change app language.

**Key Features**:
- Loads saved language preference on initialization
- Changes app language using GetX `updateLocale()`
- Saves language preference to local storage
- Provides reactive state for current language
- Shows success/error snackbars after language change

**Key Methods**:
```dart
void loadSavedLanguage() // Loads language from storage
Future<void> changeLanguage(String languageCode) // Changes language
String getCurrentLanguageCode() // Returns 'en' or 'ar'
String getCurrentLanguageName() // Returns 'English' or 'العربية'
```

**State Variables**:
```dart
RxString currentLanguage = 'en'.obs; // Current language code
RxString currentLanguageName = 'English'.obs; // Display name
```

---

### 2. Language Bottom Sheet Widget
**File**: `lib/widgets/language_bottom_sheet.dart`

**Purpose**: Beautiful bottom sheet UI for language selection.

**Key Features**:
- Clean, modern design with rounded corners
- Flag emojis for visual identification (🇬🇧 and 🇸🇦)
- Selected language indicator with checkmark
- Smooth animations and transitions
- Dismissible by dragging down

**Static Method**:
```dart
LanguageBottomSheet.show() // Opens the bottom sheet
```

**UI Components**:
- Handle bar for drag indication
- Title: "Select Language" / "اختر اللغة"
- Language options with:
  - Flag icon in circular container
  - Primary language name
  - Optional subtitle for Arabic ("Arabic")
  - Check icon for selected language

---

## Files Modified

### 1. Languages File
**File**: `lib/constants/languages.dart`

**Added Translation Keys** (3 new keys):

#### English
```dart
"kSelectLanguage": "Select Language"
"kLanguageChangedSuccessfully": "Language changed successfully"
"kFailedToChangeLanguage": "Failed to change language"
```

#### Arabic
```dart
"kSelectLanguage": "اختر اللغة"
"kLanguageChangedSuccessfully": "تم تغيير اللغة بنجاح"
"kFailedToChangeLanguage": "فشل تغيير اللغة"
```

---

### 2. Settings Screen
**File**: `lib/screens/settings_screen/settings_screen.dart`

**Changes Made**:

1. **Added Imports**:
```dart
import '../../controllers/language_controller.dart';
import '../../widgets/language_bottom_sheet.dart';
```

2. **Initialized Controller**:
```dart
class _SettingsScreenState extends State<SettingsScreen> {
  final languageController = Get.put(LanguageController());
  // ...
}
```

3. **Made Language Option Clickable**:
```dart
GestureDetector(
  onTap: () {
    LanguageBottomSheet.show();
  },
  child: Container(
    // Language option container
  ),
)
```

4. **Dynamic Language Display**:
```dart
Obx(
  () => Text(
    languageController.currentLanguageName.value.toUpperCase(),
    style: w400_14p(),
  ),
)
```

---

## How It Works

### 1. User Flow

1. **User opens Settings screen**
   - Language controller initializes
   - Loads saved language from local storage
   - Displays current language (English/العربية)

2. **User taps on Language option**
   - Bottom sheet slides up from bottom
   - Shows both language options with flags
   - Current language has checkmark

3. **User selects a language**
   - Controller calls `changeLanguage()`
   - GetX updates app locale
   - Language saved to local storage
   - Bottom sheet closes automatically
   - Success snackbar appears
   - All text in app updates immediately

### 2. Technical Flow

```dart
// 1. Initialize controller (loads saved language)
LanguageController.onInit()
  └─> loadSavedLanguage()
      └─> LocalStorage.getSavedLocale()
      └─> Updates currentLanguage and currentLanguageName

// 2. User taps language option
LanguageBottomSheet.show()
  └─> Opens bottom sheet with language options

// 3. User selects language
changeLanguage('ar')
  └─> Get.updateLocale(Locale('ar', 'SA'))
  └─> LocalStorage.saveLocale('ar')
  └─> Updates currentLanguage.value = 'ar'
  └─> Updates currentLanguageName.value = 'العربية'
  └─> Shows success snackbar
  └─> Get.back() (closes bottom sheet)
```

---

## Language Options

### English
- **Code**: `en`
- **Locale**: `Locale('en', 'US')`
- **Display Name**: `English`
- **Flag**: 🇬🇧

### Arabic
- **Code**: `ar`
- **Locale**: `Locale('ar', 'SA')`
- **Display Name**: `العربية`
- **Subtitle**: `Arabic`
- **Flag**: 🇸🇦

---

## Storage

Language preference is stored using `GetStorage`:

**Storage Key**: `'selected_locale'`

**Stored Values**:
- `'en'` for English
- `'ar'` for Arabic

**Methods Used**:
```dart
// Save
LocalStorage().saveLocale('ar');

// Load
String? locale = LocalStorage().getSavedLocale();
```

---

## Integration Points

### 1. Main App
The language controller works seamlessly with the existing locale setup in `main.dart`:

```dart
// Initial locale detection
final String? localeCode = LocalStorage().getSavedLocale();

Locale initialLocale = localeCode == 'ar'
    ? const Locale('ar', 'SA')
    : localeCode == 'en'
    ? const Locale('en', 'US')
    : Get.deviceLocale ?? const Locale('en', 'US');

// GetMaterialApp
GetMaterialApp(
  locale: initialLocale,
  translations: Languages(),
  // ...
)
```

### 2. RTL Support
When language changes to Arabic:
- GetX automatically switches to RTL
- All `EdgeInsetsDirectional` adjust properly
- Text direction updates throughout app

### 3. Translations
All `.tr` extensions automatically use the new language:
```dart
// In English
'kSelectLanguage'.tr // Returns: "Select Language"

// After switching to Arabic
'kSelectLanguage'.tr // Returns: "اختر اللغة"
```

---

## Testing

### Test Scenario 1: First Time User
1. Open app (defaults to English)
2. Navigate to Settings
3. See "ENGLISH" displayed in language option
4. Tap on language option
5. Bottom sheet opens
6. Select "العربية"
7. App switches to Arabic immediately
8. All text updates (RTL applied)
9. Success message in Arabic
10. Close and reopen app
11. Verify Arabic is maintained

### Test Scenario 2: Switching Languages
1. Open Settings
2. Current language shows "العربية" (Arabic)
3. Tap language option
4. Bottom sheet shows checkmark on Arabic
5. Select "English"
6. App switches to English
7. Layout changes to LTR
8. Success message in English
9. Language persists after app restart

### Test Scenario 3: Bottom Sheet Interaction
1. Open language bottom sheet
2. Verify drag handle visible
3. Try dragging down to dismiss
4. Bottom sheet closes
5. Open again
6. Tap outside bottom sheet
7. Bottom sheet closes
8. Open again
9. Select a language
10. Bottom sheet auto-closes after selection

---

## UI Design Details

### Bottom Sheet Appearance
- **Background**: White
- **Border Radius**: 24px (top corners)
- **Handle Bar**: 40x4px, grey, rounded

### Language Option Design
- **Flag Container**: 40x40px circle
- **Selected State**: Light teal background (#4ECDC4 with 0.1 opacity)
- **Unselected State**: Light grey background
- **Font Sizes**:
  - Language name: 16px, bold
  - Subtitle: 12px, regular
- **Spacing**: 16px between icon and text
- **Check Icon**: 24px, teal (#4ECDC4)

### Interactions
- **Hover/Tap**: InkWell ripple effect
- **Animation**: Smooth slide up from bottom
- **Dismissible**: Drag down or tap outside

---

## Error Handling

The controller includes error handling:

```dart
try {
  // Change language logic
  await Get.updateLocale(newLocale);
  await localStorage.saveLocale(languageCode);
  // Show success
} catch (e) {
  // Show error snackbar
  Get.snackbar(
    'kError'.tr,
    'kFailedToChangeLanguage'.tr,
    // Error styling
  );
}
```

---

## Best Practices

### 1. Controller Initialization
The bottom sheet checks if controller is registered:
```dart
if (!Get.isRegistered<LanguageController>()) {
  Get.put(LanguageController());
}
```

### 2. Reactive UI
Using `Obx` to automatically update UI:
```dart
Obx(
  () => Text(languageController.currentLanguageName.value)
)
```

### 3. Auto-dismiss
Bottom sheet automatically closes after selection:
```dart
onTap: () {
  languageController.changeLanguage('en');
  Get.back(); // Close bottom sheet
}
```

---

## Future Enhancements

### Potential Additions:
1. **More Languages**: Add French, Spanish, etc.
2. **Language Preview**: Show sample text in selected language
3. **Confirmation Dialog**: Optional confirmation before switching
4. **Animation**: Custom transition animation for language switch
5. **Search**: If many languages, add search functionality

---

## Summary

✅ **Language Controller Created**
✅ **Bottom Sheet UI Implemented**
✅ **Settings Screen Integration Complete**
✅ **Translations Added (3 new keys)**
✅ **Local Storage Integration**
✅ **Reactive State Management**
✅ **RTL Support Maintained**
✅ **Beautiful UI with Flags**
✅ **Error Handling Included**
✅ **Ready for Production**

The language selection system is now fully functional and ready to use. Users can easily switch between English and Arabic from the Settings screen with a beautiful, intuitive bottom sheet interface.
