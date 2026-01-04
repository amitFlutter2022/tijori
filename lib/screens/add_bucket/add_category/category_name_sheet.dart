import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/custom_text_field.dart';
import 'package:tijori/routs/route_strings.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_button.dart';
import '../../../constants/app_color.dart';
import '../../../constants/app_font.dart';
import '../../../utils/image_view.dart';
import 'category_name_controller.dart';

class CategoryNameSheet extends GetView<CategoryNameController> {
  CategoryNameSheet({super.key}) {
    Get.put(CategoryNameController());
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: SingleChildScrollView(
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
            height: 200,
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
                    margin: EdgeInsets.only(top: 10),
                    child: ImageView(path: AppAssets.addCategory, width: 175),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          // Success Title
          Text('Add a New Category', style: w700_28p()),

          SizedBox(height: 10),

          // Success Message
          Text(
            'Add a New Category to your list and manage better your Buckets',
            style: w400_14p(),
          ),

          SizedBox(height: 40),

          // Category Name Field
          CustomTextField(
            controller: controller.nameController,
            label: '',
            hint: 'Name the new category',
          ),

          SizedBox(height: 20),

          // Category Icon Picker
          _buildIconPicker(),

          SizedBox(height: 40),

          // Continue Button
          Obx(() => AppButton.solid(
                text: controller.isLoading.value
                    ? 'CREATING...'
                    : 'Add New Category'.toUpperCase(),
                backgroundColor: AppColor.cFA3A63,
                textStyle: w400_14p(color: Colors.white),
                borderRadius: 32,
                onPressed: controller.isLoading.value
                    ? (){}
                    : controller.createCategory,
              )),

          SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildIconPicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category Icon',
          style: w700_14p(),
        ),
        SizedBox(height: 10),
        Obx(() {
          final hasImage = controller.selectedImage.value != null;

          return GestureDetector(
            onTap: controller.pickImage,
            child: Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: hasImage ? Colors.white : Color(0X0D000000),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: hasImage ? AppColor.cFA3A63 : Color(0X1A000000),
                  width: 2,
                ),
              ),
              child: hasImage
                  ? Stack(
                      children: [
                        // Display selected image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.file(
                            controller.selectedImage.value!,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        // Remove button
                        Positioned(
                          top: 8,
                          right: 8,
                          child: GestureDetector(
                            onTap: controller.removeImage,
                            child: Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.image_outlined,
                          size: 40,
                          color: AppColor.cFA3A63,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Tap to select icon',
                          style: w400_14p(color: Colors.black54),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'PNG, JPG (max 1MB)',
                          style: w400_12p(color: Colors.black38),
                        ),
                      ],
                    ),
            ),
          );
        }),
      ],
    );
  }
}

TextStyle w400_12p({Color? color}) {
  return TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: color ?? Colors.black,
  );
}
