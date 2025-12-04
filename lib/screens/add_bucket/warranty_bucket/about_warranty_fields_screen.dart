import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/custom_text_field.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_font.dart';
import '../../../constants/background_color_widget.dart';
import '../../../constants/phone_number_field.dart';
import '../../../utils/image_view.dart';

class AboutWarrantyFieldsScreen extends StatefulWidget {
  AboutWarrantyFieldsScreen({super.key});

  @override
  State<AboutWarrantyFieldsScreen> createState() =>
      _AboutWarrantyFieldsScreenState();
}

class _AboutWarrantyFieldsScreenState extends State<AboutWarrantyFieldsScreen> {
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
                                Text(' Values assets', style: w700_18p()),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                SizedBox(width: 2),

                                Text('Type:', style: w600_18p()),
                                Text(' Warranty', style: w700_18p()),
                              ],
                            ),

                            SizedBox(height: 10),
                            Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                SizedBox(width: 2),

                                Text('Category:', style: w600_18p()),
                                Text(' Watch', style: w700_18p()),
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
                          Text('About Warranty', style: w700_28p()),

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
                        'Fill out below the informations about the warranty',
                        style: w400_14p(),
                      ),

                      SizedBox(height: 10),

                      _buildDetailItem('Details of warranty'),

                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Name of Brand',
                        'Enter the Name of Brand',
                        isRequired: true,
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Price',
                        'Enter a Price',
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Serial Number',
                        'Serial number (Optional)',
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem('Seller Name', 'Enter the Seller Name'),
                      SizedBox(height: 15),

                      _buildMobileFieldItem(
                        'Seller Phone Number',
                        'Seller Number',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Start date of the warranty',
                        'Select a Start date',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Expiry date of the warranty',
                        'Select an Expiry date',
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem('Purchase location', 'Purchase location'),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Country of manufacture',
                        'Select a Country of manufacture',
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem('Store location', 'Store location link'),

                      SizedBox(height: 15),

                      Row(
                        children: [
                          Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: AppColor.c34362D,
                                width: 1,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: AppColor.cFA3A63,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Add reminder for expiry date',
                            style: w400_14p(),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),

                      CustomTextField(
                        label: '',
                        hint: 'Onw Week before',

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your full name';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 15),

                      _buildDetailItem('Warranty covering'),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Covering areas',
                        'Number of covering areas',
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        '',
                        'Choose an option',
                        isRequired: false,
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
                            label: Text('Add more', style: w400_14p()),
                          ),
                        ),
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
  }) {
    return // Full Name Field
    CustomTextField(
      label: name,
      hint: value,

      isRequired: isRequired,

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

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          // Profile Image
          ImageView(path: AppAssets.icBack, width: 52),

          Spacer(),

          // Create Reminder Button
          Container(
            decoration: BoxDecoration(
              color: Color(0XFFFBFBFB),
              borderRadius: BorderRadius.circular(32),
            ),
            child: TextButton.icon(
              onPressed: () {},
              icon: ImageView(path: AppAssets.icNotification, width: 18),
              label: Text('Create reminder', style: w400_14p()),
            ),
          ),
          SizedBox(width: 10),
          // Menu Button
          ImageView(path: AppAssets.icMenu, width: 52),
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
                        margin: EdgeInsets.only(top: 16),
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
                      path: AppAssets.icWarrantyBucketAdded,
                      width: 180,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          // Success Title
          Text('Warranty successfull Added', style: w700_28p()),

          SizedBox(height: 10),

          RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              children: [
                TextSpan(
                  text: 'Congrats! Your warranty was added to',
                  style: w400_14p(),
                ),
                TextSpan(text: ' ‘Values assets’ ', style: w700_14p()),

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
