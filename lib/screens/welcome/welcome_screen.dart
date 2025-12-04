import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/background_color_widget.dart';
import 'package:tijori/screens/welcome/register_bottom_sheet.dart';

import '../../constants/app_assets.dart';
import '../../constants/app_color.dart';
import '../../constants/app_font.dart';
import '../../routs/route_strings.dart';
import '../../utils/image_view.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundColorWidget(
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 35),
            child: Column(
              children: [
                Row(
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
                Spacer(),
                ImageView(path: AppAssets.logo, width: 200),
                SizedBox(height: 60),
                Text('All in one place!', style: w700_28p()),
                SizedBox(height: 10),

                Text('Get Access to your App', style: w400_14p()),
                SizedBox(height: 50),

                AppButton.gradient(
                  text: 'Register'.toUpperCase(),
                  textStyle: w400_14p(color: Colors.white),
                  onPressed: () {
                    RegisterUserBottomSheetHelper.show();
                  },
                ),
                SizedBox(height: 10),
                AppButton.solid(
                  text: 'Log In'.toUpperCase(),
                  textStyle: w400_14p(color: Colors.white),
                  backgroundColor: AppColor.c34362D,
                  onPressed: () {
                    Get.offNamed(RouteStrings.signINScreen);
                  },
                ),
                SizedBox(height: 10),
                AppButton.solid(
                  text: 'Enter as a guest'.toUpperCase(),
                  textStyle: w400_14p(color: AppColor.c34362D),
                  backgroundColor: AppColor.c80FFFFFF,
                  onPressed: () {
                    Get.offAllNamed(RouteStrings.dashboardScreen);
                  },
                ),

                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
