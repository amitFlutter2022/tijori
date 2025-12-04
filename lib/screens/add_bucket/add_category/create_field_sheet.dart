import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/custom_text_field.dart';
import 'package:tijori/routs/route_strings.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_button.dart';
import '../../../constants/app_color.dart';
import '../../../constants/app_font.dart';
import '../../../utils/image_view.dart';

class CreateFieldSheet extends StatelessWidget {
  CreateFieldSheet({super.key});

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



          SizedBox(height: 10),

          // Success Title
          Text('Create New Field', style: w700_28p()),

          SizedBox(height: 40),


          CustomTextField(label: 'Label',hint: 'Name the new category',isRequired: true,),
          SizedBox(height: 40),


          CustomTextField(label: 'Type of the field',hint: 'Select an option (text, select box, date...)',isRequired: true,),

          SizedBox(height: 40),

          // Continue Button
          AppButton.solid(
            text: 'Add New Category'.toUpperCase(),
            backgroundColor: AppColor.cFA3A63,
            textStyle: w400_14p(color: Colors.white),
            borderRadius: 32,
            onPressed: () {
Get.back();             },
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}
