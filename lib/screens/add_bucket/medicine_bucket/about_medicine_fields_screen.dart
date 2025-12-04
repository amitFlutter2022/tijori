import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/custom_text_field.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_font.dart';
import '../../../constants/background_color_widget.dart';
import '../../../constants/create_reminder_button.dart';
import '../../../constants/settings_button.dart';
import '../../../utils/image_view.dart';

class AboutMedicineFieldsScreen extends StatefulWidget {
  AboutMedicineFieldsScreen({super.key});

  @override
  State<AboutMedicineFieldsScreen> createState() =>
      _AboutMedicineFieldsScreenState();
}

class _AboutMedicineFieldsScreenState extends State<AboutMedicineFieldsScreen> {
  bool _agreeToTerms = false;

  final List<CategoryItem> _categories = [
    CategoryItem(
      id: 'Daily',
      title: 'Daily',
      icon: AppAssets.icBucketContract,
      color: Color(0xFFFF4D7D),
    ),
    CategoryItem(
      id: 'Weekly',
      title: 'Weekly',
      icon: AppAssets.icBucketWarranties,
      color: Colors.white,
    ),
    CategoryItem(
      id: 'Monthly',
      title: 'Monthly',
      icon: AppAssets.icBucketInsurance,
      color: Colors.white,
    ),
    CategoryItem(
      id: 'Annual',
      title: 'Annual',
      icon: AppAssets.icBucketPersonalDocuments,
      color: Colors.white,
    ),

  ];



String _selectedCategory='';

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
                                Text(' My Diabetes', style: w700_18p()),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                SizedBox(width: 2),

                                Text('Type:', style: w600_18p()),
                                Text(' My Medicines', style: w700_18p()),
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
                          Text('About the Medicine', style: w700_28p()),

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
                        'Fill out below the informations about the medicine',
                        style: w400_14p(),
                      ),

                      SizedBox(height: 10),

                      _buildDetailItem('Details of My Medicine'),

                      SizedBox(height: 15),
                      _buildMainTitle('My medicines'),
                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Name the Midecine',
                        'Medecine name',
                        isRequired: true,
                      ),
                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Add reminder',
                        'Remind me - One Day before',
                      ),

                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Notes',
                        'Write some notes about your Medicine...',
                        maxLines: 4,
                      ),

                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Medical receipt document',
                        'Upload documents (PDF, Docx...)',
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
                              'Add multiple records',
                              style: w400_14p(),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),

                      SizedBox(height: 15),

                      AppButton.gradient(
                        text: 'Add My Medicines'.toUpperCase(),
                        onPressed: () {},
                        textStyle: w400_14p(color: Colors.white),
                      ),
                      SizedBox(height: 15),
                      _buildMainTitle('Patient Name'),

                      SizedBox(height: 15),

                      _buildDetailItem('Details of Patient'),

                      SizedBox(height: 15),

                      _buildFieldItem('Name the Patient', 'Patient name'),

                      SizedBox(height: 15),
                      _buildFieldItem('Date of Birth', 'Date of Birth'),
                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Notes',
                        'Write some notes about your Medicine...',
                        maxLines: 4,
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
                              'Add multiple records',
                              style: w400_14p(),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),

                      AppButton.gradient(
                        text: 'Add to Patient Name'.toUpperCase(),
                        onPressed: () {},
                        textStyle: w400_14p(color: Colors.white),
                      ),

                      SizedBox(height: 15),
                      _buildMainTitle('Medicine Name'),
                      SizedBox(height: 15),
                      _buildDetailItem('Details of Medicine'),
                      SizedBox(height: 15),

                      _buildFieldItem(
                        'Photo of Medicine',
                        'Upload Photo (jpg, png...)',
                      ),

                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Start date of Medicine',
                        'Start date Medicine',
                      ),
                      SizedBox(height: 15),
                      _buildFieldItem(
                        'End date of Medicine',
                        'End date Medicine',
                      ),
                      SizedBox(height: 15),

                      Text('When to use', style: w400_12p(color: Colors.black.withOpacity(0.2)),),
                      SizedBox(height: 5),


                      GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 2.9,
                        ),
                        itemCount: _categories.length,
                        itemBuilder: (context, index) {
                          final category = _categories[index];
                          final isSelected = _selectedCategory == category.id;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedCategory = category.id;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.only(left: 20),
                              alignment: AlignmentDirectional.centerStart,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColor.cFA3A63
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(60),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  ImageView(
                                    path: isSelected
                                        ? AppAssets.icCircleCheckSelected
                                        : AppAssets.icCircleCheck,
                                    width: 24,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    category.title.toUpperCase(),
                                    style: w700_18p(
                                      color: isSelected
                                          ? Colors.white
                                          : AppColor.c34362D,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),




                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Dosage (if exist)',
                        'Dosage of Medicine',
                      ),
                      SizedBox(height: 15),
                      _buildFieldItem(
                        'Notes',
                        'Write some notes about your Medicine...',
                        maxLines: 4,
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
                              'Add multiple records',
                              style: w400_14p(),
                            ),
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

  Widget _buildMainTitle(String title) {
    return Container(
      padding: EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          ImageView(path: AppAssets.icCircleCheck, width: 24),
          SizedBox(width: 10),
          Expanded(child: Text(title, style: w700_18p())),

          RotatedBox(
              quarterTurns: 90,
              child: ImageView(path: AppAssets.icDown, width: 24,)),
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
                      path: AppAssets.icMedicineBucketAdded,
height: 195,                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          // Success Title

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
                  'Congrats! Your Medicine was added to',
                  style: w400_14p(),
                ),
                TextSpan(
                  text:
                  ' ‘My Diabets’ ',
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



class CategoryItem {
  final String id;
  final String title;
  final String icon;
  final Color color;

  CategoryItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
  });
}



