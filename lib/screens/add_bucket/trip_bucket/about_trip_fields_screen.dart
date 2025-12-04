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

class AboutTripFieldsScreen extends StatefulWidget {
  AboutTripFieldsScreen({super.key});

  @override
  State<AboutTripFieldsScreen> createState() => _AboutTripFieldsScreenState();
}

class _AboutTripFieldsScreenState extends State<AboutTripFieldsScreen> {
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
                                Text(' Summer trip 2025', style: w700_18p()),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                SizedBox(width: 2),

                                Text('Type:', style: w600_18p()),
                                Text(' My trips', style: w700_18p()),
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
                          Text('About the Trip', style: w700_28p()),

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
                        'Fill out below the informations about the Trip',
                        style: w400_14p(),
                      ),

                      SizedBox(height: 10),

                      _buildDetailItem('Details of the trip'),

                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Name the trip',
                        'Add a Name to the trip',
                        isRequired: true,
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Number of traveler',
                        'E.g. 1 person',
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem('Type of travel', 'International'),

                      SizedBox(height: 15),

                      _buildAchievmentCard(
                        title: 'Add Entry permission documents',
                        content: {
                          'Requiered document': 'Visa Entry',
                          'Upload permission document':
                              'Required document (PDF, Docx...)',
                          'Upload insurance document':
                              'Required document (PDF, Docx...)',
                        },
                      ),
                      SizedBox(height: 6),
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
                            label: Text('Add traveler', style: w400_14p()),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Start Date of the Trip',
                        'Select a Start date',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem('Return Date', 'Select a Return date'),

                      SizedBox(height: 15),

                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Durattion of the trip',
                                style: w600_14p(),
                              ),
                            ),
                            Spacer(),
                            Text(
                              '08',
                              style: w700_18p(color: AppColor.cFA3A63),
                            ),

                            SizedBox(width: 4),
                            Text(
                              'Days',
                              style: w600_14p(
                                color: Colors.black.withOpacity(0.2),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Upload Invoice',
                        'Invoice of the trip (e.g. Travel agency Invoice)',
                      ),
                      SizedBox(height: 15),

                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _agreeToTerms = !_agreeToTerms;
                          });
                        },
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                            children: [
                              TextSpan(
                                text:
                                    'Scan Ai Ocr Proccess to extract informations.',
                                style: w400_14p(),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 15),

                      _buildDetailItem('Transportation'),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Type of transportation',
                        'Choose an option (Flight, Boat, Car...)',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem('Ticket', 'Upload Ticket'),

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
                            label: Text('Add more ticket', style: w400_14p()),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),
                      _buildDetailItem('Accommodation'),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Type of Accomodation',
                        'Choose an option (Hotel, Motel, Aibnb...)',
                      ),
                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Reservation Invoice',
                        'Upload reservation invoice',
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
                            label: Text(
                              'Add more reservations',
                              style: w400_14p(),
                            ),
                          ),
                        ),
                      ),

                      _buildDetailItem('Car rental'),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Start date of rent',
                        'Start date rental',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem('End date of rent', 'End date rental'),
                      SizedBox(height: 15),

                      _buildFieldItem('Insurance', 'Car Insurance'),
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
                            label: Text(
                              'Add more Car rental',
                              style: w400_14p(),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),
                      _buildDetailItem('Clubs reservation'),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Type of Club',
                        'Choose an option (Entertainement, Sport, Games...)',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Reservation Invoice',
                        'Upload reservation invoice',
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
                            label: Text(
                              'Add more Clubs reservations',
                              style: w400_14p(),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      _buildDetailItem('Matches reservation'),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Type of Sport',
                        'Choose an option (Football, Tennis, hand Ball...)',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem('Reservation Invoice', 'Upload Ticket'),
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
                            label: Text(
                              'Add more Matches reservations',
                              style: w400_14p(),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),

                      AppButton.solid(
                        text: 'Add new reservation'.toUpperCase(),
                        onPressed: () {},
                        textStyle: w400_14p(),
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Add reminder',
                        'Remind me - One Day before',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Notes',
                        'Write some notes to memorize your appointment...',
                        maxLines: 4,
                      ),
                      SizedBox(height: 15),

                      AppButton.gradient(
                        text: 'add my bucket'.toUpperCase(),
                        onPressed: () {
                          Get.bottomSheet(
                            BucketCreatedDialog(),
                            isScrollControlled: true,
                          );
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
                    margin: EdgeInsets.only(top: 12),
                    child: ImageView(
                      path: AppAssets.icTripBucketAdded,
                      width: 180,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          // Success Title
          Text('Trip successfull Added', style: w700_28p()),

          SizedBox(height: 10),

          // Success Message
          RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
              children: [
                TextSpan(
                  text:
                  'Congrats! Your trip was added to',
                  style: w400_14p(),
                ),
                TextSpan(
                  text:
                  ' ‘Summer trip 2025’ ',
                  style: w700_14p(),
                ),

                TextSpan(
                  text:
                  'Bucket',
                  style: w400_14p(),
                ),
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
