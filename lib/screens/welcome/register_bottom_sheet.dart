import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_assets.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/main.dart';
import 'package:tijori/utils/image_view.dart';

import '../../routs/route_strings.dart';

// Bottom Sheet Widget
class RegisterUserBottomSheet extends StatelessWidget {
  const RegisterUserBottomSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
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
          // Close button
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                padding: const EdgeInsets.all(4),
                child: const Icon(Icons.close, size: 24, color: Colors.black),
              ),
            ),
          ),
          const SizedBox(height: 10),

          Stack(
            children: [
              Positioned(
                top: 4,
                left: 0,
                right: 0,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.cF3FAFC,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                children: [
                  ImageView(path: AppAssets.icRegister, width: 162),
                  SizedBox(height: 10),
                  Text('Register User', style: w700_28p()),
                ],
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Subtitle
          Text('Choose how you want to use the App', style: w400_14p()),

          const SizedBox(height: 32),

          // Buttons Row
          Row(
            children: [
              Expanded(
                child: AppButton.gradient(
                  text: 'Personal user'.toUpperCase(),
                  onPressed: () {
                    MyApp.isCommercial = false;
                    Get.offNamed(RouteStrings.personalRegisterScreen);
                  },
                  textStyle: w400_14p(color: Colors.white),
                  borderRadius: 32,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: AppButton.solid(
                  text: 'Commercial user'.toUpperCase(),
                  onPressed: () {
                    MyApp.isCommercial = true;
                    Get.offNamed(RouteStrings.commercialRegisterScreen1);
                  },
                  backgroundColor: AppColor.c34362D,
                  textStyle: w400_14p(color: Colors.white),
                  borderRadius: 32,
                ),
              ),
            ],
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}

// Helper class to show the bottom sheet
class RegisterUserBottomSheetHelper {
  static void show() {
    Get.bottomSheet(
      const RegisterUserBottomSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
    );
  }

  // Alternative with more customization
  static void showCustom({bool isDismissible = true, bool enableDrag = true}) {
    Get.bottomSheet(
      const RegisterUserBottomSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
    );
  }
}

// Alternative implementation with custom styling
class RegisterUserBottomSheetCustom extends StatelessWidget {
  final VoidCallback? onPersonalUser;
  final VoidCallback? onCommercialUser;

  const RegisterUserBottomSheetCustom({
    Key? key,
    this.onPersonalUser,
    this.onCommercialUser,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 20,
        bottom: MediaQuery.of(context).padding.bottom + 20,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag indicator
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Close button
          Align(
            alignment: Alignment.topRight,
            child: InkWell(
              onTap: () => Get.back(),
              borderRadius: BorderRadius.circular(20),
              child: const Padding(
                padding: EdgeInsets.all(8),
                child: Icon(Icons.close, size: 24, color: Colors.grey),
              ),
            ),
          ),

          // User icon with plus badge
          SizedBox(
            width: 100,
            height: 100,
            child: Stack(
              children: [
                Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF4ECDC4),
                        width: 3,
                      ),
                    ),
                    child: const Icon(
                      Icons.person_outline_rounded,
                      size: 50,
                      color: Color(0xFF4ECDC4),
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 5,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFFF6B6B),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Center(
                      child: Icon(Icons.add, color: Colors.white, size: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Title
          const Text(
            'Register User',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
              letterSpacing: -0.5,
            ),
          ),

          const SizedBox(height: 8),

          // Subtitle
          Text(
            'Choose how you want to use the App',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.grey[600],
              height: 1.3,
            ),
          ),

          const SizedBox(height: 32),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: _buildButton(
                  title: 'PERSONAL USER',
                  onPressed:
                      onPersonalUser ??
                      () {
                        // Navigate to personal user flow
                      },
                  backgroundColor: const Color(0xFF4ECDC4),
                  textColor: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildButton(
                  title: 'COMMERCIAL USER',
                  onPressed:
                      onCommercialUser ??
                      () {
                        // Navigate to commercial user flow
                      },
                  backgroundColor: const Color(0xFF2C3E5F),
                  textColor: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildButton({
    required String title,
    required VoidCallback onPressed,
    required Color backgroundColor,
    required Color textColor,
  }) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              color: textColor,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
