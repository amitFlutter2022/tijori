import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/custom_text_field.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_font.dart';
import '../../../constants/background_color_widget.dart';
import '../../../constants/create_reminder_button.dart';
import '../../../constants/phone_number_field.dart';
import '../../../constants/settings_button.dart';
import '../../../utils/image_view.dart';

class CommercialAboutWorkerFieldsScreen extends StatefulWidget {
  CommercialAboutWorkerFieldsScreen({super.key});

  @override
  State<CommercialAboutWorkerFieldsScreen> createState() =>
      _CommercialAboutWorkerFieldsScreenState();
}

class _CommercialAboutWorkerFieldsScreenState
    extends State<CommercialAboutWorkerFieldsScreen> {
  bool _agreeToTerms = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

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
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),

                      Container(
                        alignment: AlignmentGeometry.center,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        width: Get.width,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColor.c34362D),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ImageView(path: AppAssets.icFolder, width: 24),
                                SizedBox(width: 2),

                                Text('Bucket:', style: w600_18p()),
                                Text(' Workers', style: w700_18p()),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                SizedBox(width: 2),

                                Text('Type:', style: w600_18p()),
                                Text(' Workers', style: w700_18p()),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20),
                      // Add Bucket Title
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Add Workers', style: w700_28p()),

                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Color(0X0D000000),
                              shape: BoxShape.circle,
                            ),
                            child: Row(
                              children: [
                                Text('3', style: w700_18p()),
                                Text('/3', style: w400_14p()),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      // Subtitle
                      Text(
                        'Fill out below the informations about Workers',
                        style: w400_14p(),
                      ),

                      SizedBox(height: 10),

                      _buildDetailItem('Informations of the Worker'),

                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Name of Worker',
                        'Full Name',
                        isRequired: true,
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Job Title',
                        'Job title',
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Civil ID',
                        'Civil ID',
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Start Date',
                        'Add a Start date ',
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Passport Expiry date',
                        'Select Passport Expiry date',
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Driving license Expiry date',
                        'Driving license Expiry date ',
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Add a health and insurance card',
                        'Upload the file (PDF, Jpeg, Docx, RTF, Wps, Xsl...)',
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      _buildMobileFieldItem('Phone number', 'Phone number'),
                      SizedBox(height: 15),

                      _buildMobileFieldItem(
                        'WhatsApp Number',
                        'WhatsApp Number',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Notes',
                        'Write your notes here...',
                        maxLines: 4,
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Upload document',
                        'Upload the file (PDF, Jpeg, Docx, RTF, Wps, Xsl...)',
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      // Terms and Conditions Checkbox
                      Row(
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value: _agreeToTerms,
                              onChanged: (value) {
                                setState(() {
                                  _agreeToTerms = value ?? false;
                                });
                              },
                              activeColor: const Color(0xFF4ECDC4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          SizedBox(width: 10,),
                          Expanded(
                            child: Text(
                              'Add reminders for all expiry dates',
                              style: w400_14p(),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      _buildFieldItem('Reminder', 'Remind me - One Day before'),
                      SizedBox(height: 15),
                      // Terms and Conditions Checkbox
                      Row(
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value: _agreeToTerms,
                              onChanged: (value) {
                                setState(() {
                                  _agreeToTerms = value ?? false;
                                });
                              },
                              activeColor: const Color(0xFF4ECDC4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          SizedBox(width: 10,),
                          Expanded(
                            child: Text(
                              'Scan Ai Ocr Proccess to extract informations.',
                              style: w400_14p(),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0X0D000000),
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: TextButton.icon(
                            onPressed: () {},
                            icon: ImageView(path: AppAssets.icAdd, width: 18),
                            label: Text('Add Worker infos', style: w400_14p()),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),

                      AppButton.gradient(
                        text: 'Add My Appointments'.toUpperCase(),
                        onPressed: () {

                        },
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

  static Widget _buildDetailItem(String text, {bool isLink = false}) {
    return Text(text, style: w700_14p(color: AppColor.cFA3A63));
  }

  static Widget _buildFieldItem(
    String name,
    String value, {
    bool isRequired = false,
    int maxLines = 1,
  }) {
    return // Full Name Field
    CustomTextField(
      label: name,
      hint: value,

      isRequired: isRequired,
      maxLines: maxLines,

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
      transparent: false,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your full name';
        }
        return null;
      },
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

          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: content.keys.length,
            itemBuilder: (c, i) {
              return Column(
                children: [
                  SizedBox(height: 15),
                  _buildFieldItem(
                    content.keys.toList()[i],
                    content.values.toList()[i],
                  ),
                ],
              );
            },
          ),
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

class BucketCreatedDialog extends StatelessWidget {
  BucketCreatedDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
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
              child: Icon(Icons.close, size: 28, color: Colors.black87),
            ),
          ),

          SizedBox(height: 20),

          // Success Icon
          Container(
            alignment: Alignment.topCenter,
            height: 230,
            width: Get.width,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 0),
                        width: 195,
                        height: 195,
                        decoration: BoxDecoration(
                          color: AppColor.cF3FAFC,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: AlignmentGeometry.topCenter,
                  child: Container(
                    margin: EdgeInsets.only(top: 0),
                    child: ImageView(
                      path: AppAssets.icAppointmentBucketAdded,
                      width: 180,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              children: [
                TextSpan(
                  text: 'Congrats! Your trip was added to',
                  style: w400_14p(),
                ),
                TextSpan(
                  text: ' ‘Medical Appointenment August’ ',
                  style: w700_14p(),
                ),

                TextSpan(text: 'Bucket', style: w400_14p()),
              ],
            ),
          ),

          SizedBox(height: 32),

          // Continue Button
          AppButton.solid(
            text: 'Go back to My Homepage'.toUpperCase(),
            backgroundColor: AppColor.cFA3A63,
            textStyle: w400_14p(color: Colors.white),
            borderRadius: 32,
            onPressed: () {
              Get.until((r) => r.isFirst);
            },
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}
