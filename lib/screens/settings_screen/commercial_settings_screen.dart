import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/routs/route_strings.dart';

import '../../constants/app_assets.dart';
import '../../utils/image_view.dart';

class CommercialSettingsScreen extends StatefulWidget {
  CommercialSettingsScreen({super.key});

  @override
  State<CommercialSettingsScreen> createState() =>
      _CommercialSettingsScreenState();
}

class _CommercialSettingsScreenState extends State<CommercialSettingsScreen> {
  @override
  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height,
      width: Get.width,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0XFF31C4EB), // Light cyan at bottom
            Color(0XFF0D9D99),
            // AppColor.cBDEBF4,
          ],
          stops: [0.5, 1],
        ),
      ),

      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: 100),
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.all(20),
                          child: Row(
                            children: [
                              ImageView(
                                path: AppAssets.icCompaniesList,
                                width: 24,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Companies and Branches',
                                  style: w700_14p(color: Colors.white),
                                ),
                              ),

                              RotatedBox(
                                quarterTurns: 135,
                                child: ImageView(
                                  path: AppAssets.icDown,
                                  width: 24,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          padding: EdgeInsets.all(20),
                          child: Row(
                            children: [
                              ImageView(
                                path: AppAssets.icWorkersList,
                                width: 24,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'List of Workers',
                                  style: w700_14p(color: Colors.white),
                                ),
                              ),

                              RotatedBox(
                                quarterTurns: 135,
                                child: ImageView(
                                  path: AppAssets.icDown,
                                  width: 24,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          padding: EdgeInsets.all(20),
                          child: Row(
                            children: [
                              ImageView(
                                path: AppAssets.icAppointmentsList,
                                width: 24,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'My Appointments',
                                  style: w700_14p(color: Colors.white),
                                ),
                              ),

                              RotatedBox(
                                quarterTurns: 135,
                                child: ImageView(
                                  path: AppAssets.icDown,
                                  width: 24,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),


                        Container(
                          padding: EdgeInsets.all(20),
                          child: Row(
                            children: [
                              ImageView(
                                path: AppAssets.icInvoicesList,
                                width: 24,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'My Invoices',
                                  style: w700_14p(color: Colors.white),
                                ),
                              ),

                              RotatedBox(
                                quarterTurns: 135,
                                child: ImageView(
                                  path: AppAssets.icDown,
                                  width: 24,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 80),

                        AppButton.solid(
                          backgroundColor: Colors.white.withOpacity(0.5),
                          borderRadius: 100,
                          textStyle: w400_14p(),
                          text: 'Logout'.toUpperCase(),
                          onPressed: () {
                            Get.offAllNamed(RouteStrings.welcomeScreen);
                          },
                        ),
                        SizedBox(height: 10),

                        AppButton.solid(
                          backgroundColor: Colors.white.withOpacity(0.5),
                          borderRadius: 100,
                          textStyle: w400_14p(),
                          text: 'Delete account'.toUpperCase(),
                          onPressed: () {},
                        ),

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
          // Profile Image
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage('assets/images/profile.jpg'),
                fit: BoxFit.cover,
              ),
              border: Border.all(color: Colors.grey[300]!, width: 2),
            ),
            // Placeholder if image not found
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                color: Colors.grey[300],
                child: Icon(Icons.person, color: Colors.white, size: 24),
              ),
            ),
          ),

          SizedBox(width: 12),

          // Welcome Text
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome', style: w400_14p(color: Colors.white)),
              Text('Abderahman', style: w700_14p(color: Colors.white)),
            ],
          ),

          Spacer(),

          // Create Reminder Button
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.25),
              borderRadius: BorderRadius.circular(32),
            ),
            child: TextButton.icon(
              onPressed: () {},
              icon: ImageView(path: AppAssets.icReminderWhite, width: 18),
              label: Text(
                'Create reminder',
                style: w400_14p(color: Colors.white),
              ),
            ),
          ),
          SizedBox(width: 10),
          // Menu Button
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: ImageView(path: AppAssets.icMenuWhite, width: 52),
          ),
        ],
      ),
    );
  }
}
