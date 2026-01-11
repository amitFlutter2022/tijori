import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/routs/route_strings.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_font.dart';
import '../../../constants/background_color_widget.dart';
import '../../../utils/image_view.dart';
import 'choose_warranty_category_controller.dart';

class ChooseWarrantyCategoryScreen extends GetView<ChooseWarrantyCategoryController> {
  ChooseWarrantyCategoryScreen({super.key}) {
    Get.put(ChooseWarrantyCategoryController());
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
                                  Text('Type:', style: w600_18p()),
                                  Text(' ${controller.categoryName}', style: w700_18p()),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Category of ${controller.categoryName}', style: w700_28p()),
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
                        Text(
                          'Choose from below type of your ${controller.categoryName.toLowerCase()}',
                          style: w400_14p(),
                        ),
                        SizedBox(height: 15),
                        _buildSubcategoryGrid(),
                        SizedBox(height: 15),
                        Obx(() {
                          final selectedSubcategory = controller.subcategories.firstWhereOrNull(
                            (sub) => sub.id == controller.selectedSubcategoryId.value,
                          );

                          if (selectedSubcategory?.description != null) {
                            return Text(
                              selectedSubcategory!.description!,
                              style: w400_14p().copyWith(height: 1.6),
                            );
                          }
                          return SizedBox.shrink();
                        }),
                        SizedBox(height: 10),
                        AppButton.gradient(
                          text: 'Add the ${controller.categoryName.toLowerCase()}'.toUpperCase(),
                          onPressed: () {
                            if (controller.selectedSubcategoryId.value.isEmpty) {
                              Get.snackbar(
                                'kError'.tr,
                                'Please select a subcategory',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.red.shade100,
                                colorText: Colors.red.shade900,
                                margin: const EdgeInsets.all(16),
                                borderRadius: 8,
                                duration: const Duration(seconds: 2),
                              );
                              return;
                            }

                            Map<String,dynamic> arguments={
                              'categoryId': controller.categoryId,
                              'categoryName': controller.categoryName,
                              'bucketName': controller.bucketName,
                              'bucketDescription': controller.bucketDescription,
                              'uploadedFile': controller.uploadedFile,
                              'uploadedFileName': controller.uploadedFileName,
                              'subCategoryName': controller.selectedSubcategoryName,
                              'subCategoryId': controller.selectedSubcategoryId,
                            };

                            Get.toNamed(RouteStrings.aboutWarrantyFieldsScreen, arguments: arguments);
                          },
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

  Widget _buildSubcategoryGrid() {
    return Obx(() {
      if (controller.subcategories.isEmpty) {
        return Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'No subcategories available',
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
        itemCount: controller.subcategories.length,
        itemBuilder: (context, index) {
          final subcategory = controller.subcategories[index];

          return Obx(() {
            final isSelected = controller.selectedSubcategoryId.value == subcategory.id;

            return GestureDetector(
              onTap: () {
                controller.selectSubcategory(subcategory.id, subcategory.name);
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
                    ImageView(
                      path: isSelected
                          ? AppAssets.icCircleCheckSelected
                          : AppAssets.icCircleCheck,
                      width: 24,
                    ),
                    SizedBox(height: 10),
                    Text(
                      subcategory.name.toUpperCase(),
                      style: w700_18p(
                        color: isSelected ? Colors.white : AppColor.c34362D,
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
        },
      );
    });
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          ImageView(path: AppAssets.icBack, width: 52),
          Spacer(),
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
          ImageView(path: AppAssets.icMenu, width: 52),
        ],
      ),
    );
  }
}
