import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/custom_text_field.dart';
import 'package:tijori/routs/route_strings.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_font.dart';
import '../../../constants/background_color_widget.dart';
import '../../../constants/create_reminder_button.dart';
import '../../../constants/phone_number_field.dart';
import '../../../constants/settings_button.dart';
import '../../../utils/image_view.dart';

class AboutContractFieldsScreen extends StatefulWidget {
  AboutContractFieldsScreen({super.key});

  @override
  State<AboutContractFieldsScreen> createState() => _AboutContractFieldsScreenState();
}

class _AboutContractFieldsScreenState extends State<AboutContractFieldsScreen> {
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
                                Text(' Constuction Villa Hazmi', style: w700_18p()),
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
                          Text('About contract', style: w700_28p()),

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
                        'Fill out below the informations about the contract',
                        style: w400_14p(),
                      ),

                      SizedBox(height: 10),

                      _buildDetailItem('Details of contractor'),

                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Name of the Company',
                        'Enter the Name of company (Optional)',
                        isRequired: true,
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Representative Company Name',
                        'Enter the Representative Name (Optional)',
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      _buildMobileFieldItem(
                        'Phone number',
                        'Phone number (Optional)',
                      ),

                      SizedBox(height: 15),

                      _buildMobileFieldItem(
                        'WhatsApp number',
                        'WhatsApp number (Optional)',
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Email of the Company',
                        'Email (Optional)',
                        isRequired: false,
                      ),
                      SizedBox(height: 15),
                      _buildDetailItem('Details of contract'),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Name of the Contract',
                        'Name of the contract',
                        isRequired: true,
                      ),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Date of the Contract',
                        'Date of the contract',
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Amount of the Contract',
                        'Amount of the Contract',
                        isRequired: false,
                      ),

                      SizedBox(height: 15),
                      _buildDetailItem('Details of payments'),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Number of the payments',
                        'Enter a number',
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Method of the payment',
                        'Method of payment',
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      _buildPaymentCard(
                        title: '1st payment',
                        amount: 'Enter an amount',
                        date: 'Due date',
                        status: 'Get notified 1 Day before',
                      ),

                      SizedBox(height: 15),

                      _buildPaymentCard(
                        title: '1st payment',
                        amount: 'Enter an amount',
                        date: 'Due date',
                        status: 'Get notified 1 Day before',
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
                            label: Text('Add step payment', style: w400_14p()),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),
                      _buildDetailItem('Achievements details'),
                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Get notified',
                        'Monthly notifications',
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      _buildAchievmentCard(
                        title: '1st Phase: Land topograhy',
                        content: {
                          'Due date of payment': 'Due date',
                          'When I get notified': 'Get notified 1 Day before',
                          'Percentage of achievement': 'Enter your achievement',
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
                            label: Text('Add new phase', style: w400_14p()),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),

                      AppButton.gradient(
                        text: 'Confirm and Add'.toUpperCase(),
                        onPressed: () {
                        Get.toNamed(RouteStrings.contractDocumentsFieldsScreen);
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
