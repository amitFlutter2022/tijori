import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_font.dart';
import '../controllers/language_controller.dart';

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final languageController = Get.find<LanguageController>();

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Title
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              'kSelectLanguage'.tr,
              style: w700_20p(),
            ),
          ),

          const Divider(height: 1),

          // Language Options
          Obx(
            () => _buildLanguageOption(
              context: context,
              languageCode: 'en',
              languageName: 'English',
              isSelected: languageController.currentLanguage.value == 'en',
              onTap: () {
                languageController.changeLanguage('en');
                Get.back();
              },
            ),
          ),

          const Divider(height: 1, indent: 20, endIndent: 20),

          Obx(
            () => _buildLanguageOption(
              context: context,
              languageCode: 'ar',
              languageName: 'العربية',
              subtitle: 'Arabic',
              isSelected: languageController.currentLanguage.value == 'ar',
              onTap: () {
                languageController.changeLanguage('ar');
                Get.back();
              },
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required String languageCode,
    required String languageName,
    String? subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            // Language flag/icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF4ECDC4).withOpacity(0.1)
                    : Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  languageCode == 'en' ? '🇬🇧' : '🇸🇦',
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),

            const SizedBox(width: 16),

            // Language name
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    languageName,
                    style: w700_16p().copyWith(
                      color: isSelected
                          ? const Color(0xFF4ECDC4)
                          : Colors.black87,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: w400_12p().copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                ],
              ),
            ),

            // Selected indicator
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF4ECDC4),
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  static void show() {
    // Initialize controller if not already done
    if (!Get.isRegistered<LanguageController>()) {
      Get.put(LanguageController());
    }

    Get.bottomSheet(
      const LanguageBottomSheet(),
      backgroundColor: Colors.transparent,
      isDismissible: true,
      enableDrag: true,
      isScrollControlled: false,
    );
  }
}
