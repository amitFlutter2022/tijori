import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/custom_text_field.dart';
import 'package:tijori/constants/settings_button.dart';
import 'package:tijori/screens/add_bucket/add_category/category_name_sheet.dart';

import '../../constants/app_assets.dart';
import '../../constants/app_font.dart';
import '../../constants/background_color_widget.dart';
import '../../constants/create_reminder_button.dart';
import '../../main.dart';
import '../../utils/image_view.dart';
import 'add_bucket_controller.dart';

class AddBucketScreen extends GetView<AddBucketController> {
  AddBucketScreen({super.key}) {
    // Initialize controller if not already initialized
    Get.put(AddBucketController());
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
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColor.cFA3A63,
                      ),
                    );
                  }

                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20),
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          width: Get.width,
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColor.c34362D),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            children: [
                              ImageView(path: AppAssets.icFolder, width: 24),
                              Text('New Bucket', style: w700_18p()),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Add Bucket', style: w700_28p()),
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Color(0X0D000000),
                                shape: BoxShape.circle,
                              ),
                              child: Row(
                                children: [
                                  Text('1', style: w700_18p()),
                                  Text('/3', style: w400_14p()),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Text('Add a Bucket to manage', style: w400_14p()),
                        SizedBox(height: 15),
                        CustomTextField(
                          controller: controller.nameController,
                          label: 'Enter a Name',
                          transparent: false,
                          isRequired: true,
                          hint: "Enter Bucket's Name",
                        ),
                        SizedBox(height: 15),
                        CustomTextField(
                          controller: controller.descriptionController,
                          label: 'Informations about the Bucket',
                          transparent: false,
                          isRequired: true,
                          maxLines: 4,
                          hint: "Describe the Bucket in few words...",
                        ),
                        SizedBox(height: 15),
                        Divider(color: Color(0X0D000000), height: 1),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                'What do you want to add to this Bucket?',
                                style: w400_14p(),
                                maxLines: 2,
                              ),
                            ),
                            SizedBox(width: 8),
                            if (!MyApp.isCommercial)
                              TextButton.icon(
                                onPressed: () async {
                                  final result = await Get.bottomSheet(
                                    CategoryNameSheet(),
                                    isScrollControlled: true,
                                  );

                                  // Refresh categories if a new one was created
                                  if (result == true) {
                                    controller.fetchCategories();
                                  }
                                },
                                icon: ImageView(path: AppAssets.icAdd, width: 18),
                                label: Text('Add New Category', style: w400_14p()),
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.black87,
                                  backgroundColor: Color(0X0D000000),
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: 15),
                        _buildCategoryGrid(),
                        SizedBox(height: 15),
                        Obx(() => CustomTextField(
                          controller: controller.documentController,
                          label: MyApp.isCommercial ? 'Upload the contract' : 'Enter a document',
                          hint: controller.fileName.value.isEmpty
                              ? (MyApp.isCommercial
                                  ? 'Upload the file (PDF, Jpeg, Docx, RTF, Wps, Xsl...)'
                                  : "Upload the file (PDF, Word...)")
                              : controller.fileName.value,
                          isRequired: true,
                          readOnly: true,
                          onTap: () => controller.pickDocument(),
                          suffixIcon: ImageView(
                            path: AppAssets.icUpload,
                            width: 24,
                          ),
                        )),
                        SizedBox(height: 15),
                        AppButton.gradient(
                          text: 'Next'.toUpperCase(),
                          onPressed: controller.onNextPressed,
                          textStyle: w400_14p(color: Colors.white),
                        ),
                        SizedBox(height: 40),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryGrid() {
    return Obx(() {
      if (controller.categories.isEmpty) {
        return Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'No categories available',
              style: w400_14p(color: Colors.grey),
            ),
          ),
        );
      }

      return GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.8,
        ),
        itemCount: controller.categories.length,
        itemBuilder: (context, index) {
          final category = controller.categories[index];

          return _buildCategoryItem(category);
        },
      );
    });
  }

  Widget _buildCategoryItem(category) {
    return Obx(() {
      final isSelected = controller.selectedCategoryId.value == category.id;

      return GestureDetector(
        onTap: () {
          print('📱 Category tapped: ${category.name}');
          controller.selectCategory(category.id);
        },
        child: Container(
          padding: EdgeInsets.only(left: 20),
          alignment: AlignmentDirectional.centerStart,
          decoration: BoxDecoration(
            color: isSelected ? AppColor.cFA3A63 : Colors.white,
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
              if (category.categoryIcon != null)
                Image.network(
                  category.categoryIcon!,
                  width: 24,
                  height: 24,
                  color: isSelected ? Colors.white : null,
                  errorBuilder: (context, error, stackTrace) {
                    return ImageView(
                      path: AppAssets.icFolder,
                      width: 24,
                      color: isSelected ? Colors.white : null,
                    );
                  },
                )
              else
                ImageView(
                  path: AppAssets.icFolder,
                  width: 24,
                  color: isSelected ? Colors.white : null,
                ),
              SizedBox(height: 10),
              Text(
                category.name.toUpperCase(),
                style: w700_18p(
                  color: isSelected ? Colors.white : AppColor.c34362D,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          BackButton(),
          Spacer(),
          CreateReminderButton(),
          SizedBox(width: 10),
          SettingsButton(),
        ],
      ),
    );
  }
}
