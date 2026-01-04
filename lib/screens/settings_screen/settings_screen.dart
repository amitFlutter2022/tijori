import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/constants/create_reminder_button.dart';

import '../../constants/app_assets.dart';
import '../../constants/background_color_widget.dart';
import '../../controllers/language_controller.dart';
import '../../routs/route_strings.dart';
import '../../utils/image_view.dart';
import '../../widgets/language_bottom_sheet.dart';

class SettingsScreen extends StatefulWidget {
  SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final languageController = Get.put(LanguageController());

  @override
  Widget build(BuildContext context) {
    return BackgroundColorWidget(
      // colors: [Color(0XFFF5F5F5), Color(0XFFBDEBF5)],
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Container(
                              color: Colors.grey[300],
                              child: Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 90,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Center(
                          child: Text('Said Abderahman', style: w700_18p()),
                        ),
                        SizedBox(height: 10),
                        Center(
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                              children: [
                                TextSpan(
                                  text: 'Phone number: ',
                                  style: w400_14p(),
                                ),
                                TextSpan(
                                  text: '+965 356 6689',
                                  style: w700_14p(),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Center(
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                              children: [
                                TextSpan(text: 'Email: ', style: w400_14p()),
                                TextSpan(
                                  text: 's.abderahman@yahoo.ae',
                                  style: w700_14p(),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 35),
                          child: AppButton.solid(
                            text: 'Change password'.toUpperCase(),
                            backgroundColor: Colors.white,
                            elevation: 1,
                            textStyle: w400_14p(),
                            onPressed: () {},
                          ),
                        ),

                        SizedBox(height: 20),

                        Text('Settings', style: w700_28p()),

                        SizedBox(height: 10),

                        GestureDetector(
                          onTap: () {
                            LanguageBottomSheet.show();
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0, 1),
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 1,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                ImageView(path: AppAssets.icLanguage, width: 24),
                                SizedBox(width: 6),
                                Text('Language'.toUpperCase(), style: w700_18p()),
                                SizedBox(width: 10),
                                Obx(
                                  () => Text(
                                    languageController.currentLanguageName.value.toUpperCase(),
                                    style: w400_14p(),
                                  ),
                                ),
                                Spacer(),
                                RotatedBox(
                                  quarterTurns: 135,
                                  child: ImageView(
                                    path: AppAssets.icDown,
                                    width: 24,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 1),
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 1,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              ImageView(
                                path: AppAssets.icNotifications,
                                width: 24,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Notifications'.toUpperCase(),
                                style: w700_18p(),
                              ),
                              SizedBox(width: 10),
                              Text('All'.toUpperCase(), style: w400_14p()),
                              Spacer(),
                              RotatedBox(
                                quarterTurns: 135,

                                child: ImageView(
                                  path: AppAssets.icDown,
                                  width: 24,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 1),
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 1,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              ImageView(
                                path: AppAssets.icPrivacyPolicy,
                                width: 24,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Privacy Policy'.toUpperCase(),
                                style: w700_18p(),
                              ),

                              Spacer(),
                              RotatedBox(
                                quarterTurns: 135,

                                child: ImageView(
                                  path: AppAssets.icDown,
                                  width: 24,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        Text('Support', style: w700_28p(),),
                        SizedBox(height: 10),

                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 1),
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 1,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              ImageView(
                                path: AppAssets.icWhoWeAre,
                                width: 24,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Who we are?'.toUpperCase(),
                                style: w700_18p(),
                              ),

                              Spacer(),
                              RotatedBox(
                                quarterTurns: 135,

                                child: ImageView(
                                  path: AppAssets.icDown,
                                  width: 24,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),

                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 1),
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 1,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              ImageView(
                                path: AppAssets.icContactUs,
                                width: 24,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Contact us'.toUpperCase(),
                                style: w700_18p(),
                              ),

                              Spacer(),
                              RotatedBox(
                                quarterTurns: 135,

                                child: ImageView(
                                  path: AppAssets.icDown,
                                  width: 24,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 20),


                        AppButton.solid(
                            backgroundColor: Colors.white.withOpacity(0.5),
                            borderRadius: 100,
                            textStyle: w400_14p(),
                            text: 'Logout'.toUpperCase(), onPressed: (){

                          Get.offAllNamed(RouteStrings.welcomeScreen);

                        }),
                        SizedBox(height: 10),

                        AppButton.solid(
                            backgroundColor: AppColor.cFA3A63,
                            borderRadius: 100,
                            textStyle: w400_14p(color: Colors.white),
                            text: 'Delete account'.toUpperCase(), onPressed: (){}),

                        

                        SizedBox(height: 40),




                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          CreateReminderButton(),
          Spacer(),
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: ImageView(path: AppAssets.icMenu, width: 52),
          ),
        ],
      ),
    );
  }
}
