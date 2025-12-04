import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/phone_number_field.dart';

import '../../constants/app_assets.dart';
import '../../constants/app_font.dart';
import '../../constants/background_color_widget.dart';
import '../../constants/create_reminder_button.dart';
import '../../constants/custom_text_field.dart';
import '../../constants/settings_button.dart';
import '../../utils/image_view.dart';

class ContractDetailScreen extends StatelessWidget {
  ContractDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BackgroundColorWidget(
      colors: [Color(0XFFF5F5F5), Color(0XFFBDEBF5)],

      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              // Contract Header Card
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: Get.width,
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: BoxBorder.all(color: Colors.grey, width: 1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ImageView(path: AppAssets.icFolder, width: 24),
                                SizedBox(width: 10),
                                Text('Bucket: ', style: w600_18p()),

                                Text(
                                  'Construction Villa Hazmi',
                                  style: w700_18p(),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Type: ', style: w600_18p()),

                                Text('Contract', style: w700_18p()),
                              ],
                            ),
                            SizedBox(height: 8),

                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Category: ', style: w600_18p()),

                                Text('Construction', style: w700_18p()),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 24),

                      // About contract
                      _buildSectionHeader('About contract'),
                      SizedBox(height: 10),
                      _buildDetailItem('Details of contractor', isLink: true),

                      SizedBox(height: 15),

                      _buildFieldItem('Name of the Company', 'Domna'),
                      SizedBox(height: 15),

                      _buildFieldItem('Representative Company Name', 'Hazmi'),

                      SizedBox(height: 15),

                      _buildMobileFieldItem('Phone number', '56897845'),
                      SizedBox(height: 15),

                      _buildMobileFieldItem('WhatsApp number', '56897845'),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Email of the Company',
                        'h.awad@gmail.com',
                      ),

                      SizedBox(height: 15),

                      // Details of contract
                      _buildDetailItem('Details of contract'),
                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Name of the Company',
                        'Contract Villa Hazmi',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem('Date of the Company', '12 July 2025'),
                      SizedBox(height: 15),

                      _buildFieldItem('Amount of the Company', '100.000'),
                      SizedBox(height: 15),

                      _buildDetailItem('Details of payments'),
                      SizedBox(height: 15),

                      _buildFieldItem('Number of the payments', '2'),
                      SizedBox(height: 15),
                      _buildFieldItem('Method of the payment', 'Bank transfer'),

                      SizedBox(height: 25),

                      _buildPaymentCard(
                        title: '1st payment',
                        amount: '50.000   Kd',
                        date: '01 September 2010',
                        status: 'Get notified 5 years before',
                      ),

                      SizedBox(height: 12),
                      _buildPaymentCard(
                        title: '2nd payment',
                        amount: '50.000',
                        date: '01 December 2010',
                        status: 'Get notified 5 years before',
                      ),

                      SizedBox(height: 12),
                      _buildPaymentCard(
                        title: '3rd payment',
                        amount: '30.000',
                        date: '01 February 2020',
                        status: 'Get notified 5 years before',
                      ),

                      SizedBox(height: 12),
                      _buildPaymentCard(
                        title: '4th payment',
                        amount: '30.000   Kd',
                        date: '01 March 2010',
                        status: 'Not notified 5 years before',
                      ),

                      SizedBox(height: 12),
                      _buildPaymentCard(
                        title: '5th payment',
                        amount: '30.000   Kd',
                        date: '01 April 2010',
                        status: 'Not notified 5 years before',
                      ),

                      SizedBox(height: 15),

                      // Administrative details
                      _buildDetailItem('Achievements details'),

                      SizedBox(height: 15),
                      _buildFieldItem('Get notified', 'Monthly notifications'),

                      SizedBox(height: 30),

                      _buildAchievmentCard(
                        title: 'Due date of payment',
                        content: {
                          'Due date of payment': '15 August 2025',
                          'When I get notified': 'Get notified 1 Day before',
                          'Percentage of achievement': '50',
                        },
                      ),
                      SizedBox(height: 15),

                      // Action Buttons
                      AppButton.gradient(
                        text: 'EDIT',
                        onPressed: () {},
                        textStyle: w400_14p(color: Colors.white),
                      ),
                      SizedBox(height: 15),
                      AppButton.gradient(
                        text: ''.toUpperCase(),
                        onPressed: () {},
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ImageView(
                                path: AppAssets.icShare,
                                color: Colors.white,
                                width: 24,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'SHARE AS PDF',
                                style: w400_14p(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        textStyle: w400_14p(color: Colors.white),
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildSectionHeader(String title) {
    return Text(title, style: w700_28p());
  }

  static Widget _buildDetailItem(String text, {bool isLink = false}) {
    return Text(text, style: w700_14p(color: AppColor.cFA3A63));
  }

  static Widget _buildFieldItem(String name, String value) {
    return // Full Name Field
    CustomTextField(
      label: name,
      readOnly: true,
      transparent: true,
      // hint: ,
      controller: TextEditingController(text: value),
      isRequired: false,

      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your full name';
        }
        return null;
      },
    );
  }

  static Widget _buildMobileFieldItem(String name, String value) {
    return // Full Name Field
    PhoneNumberField(
      label: name,
      // hint: ,
      controller: TextEditingController(text: value),

      isRequired: false,
      transparent: true,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your full name';
        }
        return null;
      },
    );
  }

  static Widget _buildPaymentCard({
    required String title,
    required String amount,
    required String date,
    required String status,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      width: Get.width,
      decoration: BoxDecoration(
        border: BoxBorder.all(width: 1, color: Color(0X0d000000)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: w600_14p()),
          SizedBox(height: 15),
          _buildFieldItem('Amount of the payment', amount),
          SizedBox(height: 15),

          _buildFieldItem('Due date of payment', date),
          SizedBox(height: 15),

          _buildFieldItem('When I get notified', status),
        ],
      ),
    );
  }

  static Widget _buildAchievmentCard({
    required String title,
    required Map<String, String> content,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      width: Get.width,
      decoration: BoxDecoration(
        border: BoxBorder.all(width: 1, color: Color(0X0d000000)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: w600_14p()),
          SizedBox(height: 15),

          _buildFieldItem(content.keys.toList()[0], content.values.toList()[0]),
          SizedBox(height: 15),
          _buildFieldItem(content.keys.toList()[1], content.values.toList()[1]),
          SizedBox(height: 15),
          _buildFieldItem(content.keys.toList()[2], content.values.toList()[2]),
          SizedBox(height: 15),
        ],
      ),
    );
  }


  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          // Profile Image
          BackButton(),
          Spacer(),

          // Create Reminder Button
          CreateReminderButton(),
          SizedBox(width: 10),
          // Menu Button
          SettingsButton(),
        ],
      ),
    );
  }
}
