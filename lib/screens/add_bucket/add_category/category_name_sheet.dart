import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/custom_text_field.dart';
import 'package:tijori/routs/route_strings.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_button.dart';
import '../../../constants/app_color.dart';
import '../../../constants/app_font.dart';
import '../../../utils/image_view.dart';

class CategoryNameSheet extends StatelessWidget {
  CategoryNameSheet({super.key});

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

          CustomTextField(label: '',hint: 'Name the new category',),
          SizedBox(height: 40),

          // Continue Button
          AppButton.solid(
            text: 'Add New Category'.toUpperCase(),
            backgroundColor: AppColor.cFA3A63,
            textStyle: w400_14p(color: Colors.white),
            borderRadius: 32,
            onPressed: () {
              Get.toNamed(RouteStrings.categoryFormScreen);
             },
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}
