import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/local_storage.dart';

class LanguageController extends GetxController {
  final localStorage = LocalStorage();

  final RxString currentLanguage = 'en'.obs;
  final RxString currentLanguageName = 'English'.obs;

  @override
  void onInit() {
    super.onInit();
    loadSavedLanguage();
  }

  void loadSavedLanguage() {
    final savedLocale = localStorage.getSavedLocale();
    if (savedLocale != null) {
      currentLanguage.value = savedLocale;
      currentLanguageName.value = savedLocale == 'ar' ? 'العربية' : 'English';
    } else {
      currentLanguage.value = 'en';
      currentLanguageName.value = 'English';
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    try {
      Locale newLocale;
      String languageName;

      if (languageCode == 'ar') {
        newLocale = const Locale('ar', 'SA');
        languageName = 'العربية';
      } else {
        newLocale = const Locale('en', 'US');
        languageName = 'English';
      }

      // Update GetX locale
      await Get.updateLocale(newLocale);

      // Save to local storage
      await localStorage.saveLocale(languageCode);

      // Update controller state
      currentLanguage.value = languageCode;
      currentLanguageName.value = languageName;

      // Show success message
      Get.snackbar(
        'kSuccess'.tr,
        'kLanguageChangedSuccessfully'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'kError'.tr,
        'kFailedToChangeLanguage'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
    }
  }

  String getCurrentLanguageCode() {
    return currentLanguage.value;
  }

  String getCurrentLanguageName() {
    return currentLanguageName.value;
  }
}
