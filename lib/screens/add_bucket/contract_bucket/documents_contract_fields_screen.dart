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

class DocumentsContractFieldsScreen extends StatefulWidget {
  DocumentsContractFieldsScreen({super.key});

  @override
  State<DocumentsContractFieldsScreen> createState() =>
      _DocumentsContractFieldsScreenState();
}

class _DocumentsContractFieldsScreenState
    extends State<DocumentsContractFieldsScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _documentController = TextEditingController();

  String? _selectedCategory;
  bool _agreeToTerms = false;

  @override
  void initState() {
    super.initState();
    _selectedCategory = 'contract'; // Default selection
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _documentController.dispose();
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
                                Text(
                                  ' Constuction Villa Hazmi',
                                  style: w700_18p(),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                SizedBox(width: 2),

                                Text('Type:', style: w600_18p()),
                                Text(' Contract', style: w700_18p()),
                              ],
                            ),

                            SizedBox(height: 10),
                            Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                SizedBox(width: 2),

                                Text('Category:', style: w600_18p()),
                                Text(' Construction', style: w700_18p()),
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
                          Text('About documents', style: w700_28p()),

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
                        'Add more document to your contract',
                        style: w400_14p(),
                      ),

                      SizedBox(height: 20),

                      _buildAchievmentCard(
                        title: '1st Document',
                        content: {
                          'Type of document': 'Sponsorship of the Contract',
                          'Upload the document':
                              'Upload the file (PDF, Word...)',
                          'Start Date': 'Select a Start Date (Optional)',
                          'End date': 'Select an End date',
                          'Extension Date': 'Select an Extension Date',
                        },
                      ),
                      SizedBox(height: 24),

                      _buildAchievmentCard(
                        title: '2nd Document',
                        content: {
                          'Type of document': 'Sponsorship of the Contract',
                          'Upload the document':
                              'Upload the file (PDF, Word...)',
                          'Start Date': 'Select a Start Date (Optional)',
                          'End date': 'Select an End date',
                          'Extension Date': 'Select an Extension Date',
                        },
                      ),

                      SizedBox(height: 24),
                      _buildAchievmentCard(
                        title: '3rd Document',
                        content: {
                          'Type of document': 'Sponsorship of the Contract',
                          'Upload the document':
                              'Upload the file (PDF, Word...)',
                          'Start Date': 'Select a Start Date (Optional)',
                          'End date': 'Select an End date',
                          'Extension Date': 'Select an Extension Date',
                        },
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
                            label: Text('Add more document', style: w400_14p()),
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
                        margin: EdgeInsets.only(top: 32),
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
                    child: ImageView(path: AppAssets.icBucketAdded, width: 180),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          // Success Title
          Text('Bucket successfully Added', style: w700_28p()),

          SizedBox(height: 10),

          // Success Message
          Text(
            'Congrats! Your Bucket was added successfully.',
            style: w400_14p(),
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
