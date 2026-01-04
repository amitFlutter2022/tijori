import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_assets.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/routs/route_strings.dart';
import 'package:tijori/utils/image_view.dart';

import '../../constants/background_color_widget.dart';
import '../../controllers/auth_controller.dart';
import '../../main.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  void _checkAuthAndNavigate() async {
    // Wait for splash animation
    await Future.delayed(Duration(seconds: 2));

    // Get auth controller
    final authController = AuthController.instance;

    // Check if user is logged in
    if (authController.isLoggedIn) {
      // Update MyApp.isCommercial based on user data
      MyApp.isCommercial = authController.isCommercialUser;

      // Navigate to dashboard
      Get.offAllNamed(RouteStrings.dashboardScreen);
    } else {
      // Navigate to onboarding/welcome screen
      Get.offNamed(RouteStrings.onboardingScreen);
    }
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: Colors.white,

      body: BackgroundColorWidget(

        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('العربية', style: w400_14p()),
                    SizedBox(width: 10),
                    ImageView(
                      path: AppAssets.kuwaitFlag,
                      width: 24,
                      height: 24,
                    ),
                  ],
                ),
              ),
              Center(child: ImageView(path: AppAssets.logo, width: 200)),
            ],
          ),
        ),
      ),
    );
  }
}
