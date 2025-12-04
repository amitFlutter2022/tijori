import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/routs/route_strings.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_font.dart';
import '../../../constants/background_color_widget.dart';
import '../../../utils/image_view.dart';

class ChooseWarrantyCategoryScreen extends StatefulWidget {
  ChooseWarrantyCategoryScreen({super.key});

  @override
  State<ChooseWarrantyCategoryScreen> createState() =>
      _ChooseWarrantyCategoryScreenState();
}

class _ChooseWarrantyCategoryScreenState
    extends State<ChooseWarrantyCategoryScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _documentController = TextEditingController();

  String? _selectedCategory;
  bool _agreeToTerms = false;

  final List<CategoryItem> _categories = [
    CategoryItem(
      id: 'Watches',
      title: 'Watches',
      icon: AppAssets.icBucketContract,
      color: Color(0xFFFF4D7D),
    ),
    CategoryItem(
      id: 'Jewelaries',
      title: 'Jewelaries',
      icon: AppAssets.icBucketWarranties,
      color: Colors.white,
    ),
    CategoryItem(
      id: 'Bags',
      title: 'Bags',
      icon: AppAssets.icBucketInsurance,
      color: Colors.white,
    ),

    CategoryItem(
      id: 'Others',
      title: 'Others',
      icon: AppAssets.icBucketMyTrips,
      color: Colors.white,
    ),
  ];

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
                          ],
                        ),
                      ),

                      SizedBox(height: 20),
                      // Add Bucket Title
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Category of Warranty', style: w700_28p()),

                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Color(0X0D000000),
                              shape: BoxShape.circle,
                            ),
                            child: Row(
                              children: [
                                Text('2', style: w700_18p()),
                                Text('/3', style: w400_14p()),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      // Subtitle
                      Text(
                        'Choose from below type of your contract',
                        style: w400_14p(),
                      ),

                      SizedBox(height: 15),

                      // What do you want to add to this Bucket?

                      // Category Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.8,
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
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Column(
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
                                  SizedBox(height: 10),
                                  Text(
                                    category.title,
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

                      Text(
                        'This type of warranty is for all kind of original watchs.',
                        style: w400_14p().copyWith(height: 1.6),
                      ),

                      SizedBox(height: 10),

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
                          const SizedBox(width: 12),
                          Expanded(
                            child: GestureDetector(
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
                          ),
                        ],
                      ),

                      SizedBox(height: 10),

                      // Next Button
                      AppButton.gradient(
                        text: 'Add the contract'.toUpperCase(),
                        onPressed: () {
                          Get.toNamed(RouteStrings.aboutWarrantyFieldsScreen);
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
