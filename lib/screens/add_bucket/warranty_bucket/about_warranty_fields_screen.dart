import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/custom_text_field.dart';
import 'package:tijori/screens/add_bucket/warranty_bucket/warranty_bucket_controller.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_font.dart';
import '../../../constants/background_color_widget.dart';
import '../../../constants/create_reminder_button.dart';
import '../../../constants/phone_number_field.dart';
import '../../../constants/settings_button.dart';
import '../../../utils/image_view.dart';

// Import data classes from controller
export 'warranty_bucket_controller.dart' show CoveringAreaData;

class AboutWarrantyFieldsScreen extends GetView<WarrantyBucketController> {
  AboutWarrantyFieldsScreen({super.key}) {
    Get.put(WarrantyBucketController());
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
                                Text(' ${controller.bucketName}', style: w700_18p()),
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
                                Text(' ${controller.subCategoryName}', style: w700_18p()),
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
                      CustomTextField(
                        label: 'Name of Brand',
                        hint: 'Enter the Name of Brand',
                        controller: controller.brandNameController,
                        isRequired: true,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Brand name is required';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Price',
                        hint: 'Enter a Price',
                        controller: controller.priceController,
                        isRequired: false,
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        validator: (value) {
                          if (value != null && value.trim().isNotEmpty) {
                            final price = double.tryParse(value.trim());
                            if (price == null || price < 0) {
                              return 'Please enter a valid price';
                            }
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Serial Number',
                        hint: 'Serial number (Optional)',
                        controller: controller.serialNumberController,
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Seller Name',
                        hint: 'Enter the Seller Name',
                        controller: controller.sellerNameController,
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      PhoneNumberField(
                        label: 'Seller Phone Number',
                        hint: 'Seller Number',
                        controller: controller.sellerPhoneController,
                        isRequired: false,
                        transparent: false,
                      ),
                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Start date of the warranty',
                        hint: 'Select a Start date',
                        controller: controller.startDateController,
                        readOnly: true,
                        onTap: () => _selectDate(
                          context,
                          controller.startDateController,
                          allowPastDates: true,
                        ),
                        suffixIcon: Icon(Icons.calendar_today, size: 20),
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Expiry date of the warranty',
                        hint: 'Select an Expiry date',
                        controller: controller.expiryDateController,
                        readOnly: true,
                        onTap: () => _selectDate(
                          context,
                          controller.expiryDateController,
                          allowPastDates: false,
                        ),
                        suffixIcon: Icon(Icons.calendar_today, size: 20),
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Purchase location',
                        hint: 'Purchase location',
                        controller: controller.purchaseLocationController,
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Country of manufacture',
                        hint: 'Select a Country of manufacture',
                        controller: controller.countryOfManufactureController,
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Store location',
                        hint: 'Store location link',
                        controller: controller.storeLocationController,
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      // Expiry reminder checkbox
                      Obx(() => GestureDetector(
                        onTap: () {
                          controller.addExpiryReminder.value = !controller.addExpiryReminder.value;
                        },
                        child: Row(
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
                              child: controller.addExpiryReminder.value
                                  ? Container(
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: AppColor.cFA3A63,
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                    )
                                  : SizedBox.shrink(),
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Add reminder for expiry date',
                              style: w400_14p(),
                            ),
                          ],
                        ),
                      )),
                      SizedBox(height: 15),

                      Obx(() => controller.addExpiryReminder.value
                          ? CustomTextField(
                              label: '',
                              hint: 'One Week before',
                              controller: controller.expiryReminderController,
                              isRequired: false,
                            )
                          : SizedBox.shrink()),

                      SizedBox(height: 15),

                      _buildDetailItem('Warranty covering'),
                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Covering areas',
                        hint: 'Number of covering areas',
                        controller: controller.coveringAreasController,
                        isRequired: false,
                        keyboardType: TextInputType.number,
                      ),
                      SizedBox(height: 15),

                      // Dynamic covering areas
                      Obx(() => Column(
                        children: List.generate(
                          controller.coveringAreasList.length,
                          (index) {
                            final area = controller.coveringAreasList[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: _buildCoveringAreaCard(
                                areaData: area,
                                index: index,
                              ),
                            );
                          },
                        ),
                      )),

                      SizedBox(height: 15),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0X0D000000),
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: TextButton.icon(
                            onPressed: () => controller.addCoveringArea(),
                            icon: ImageView(path: AppAssets.icAdd, width: 18),
                            label: Text('Add more', style: w400_14p()),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),

                      Obx(() => AppButton.gradient(
                        text: controller.isLoading.value
                            ? 'CREATING...'
                            : 'add my bucket'.toUpperCase(),
                        onPressed: controller.isLoading.value
                            ? () {}
                            : () => controller.createWarrantyBucket(),
                        textStyle: w400_14p(color: Colors.white),
                      )),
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

  Widget _buildCoveringAreaCard({
    required CoveringAreaData areaData,
    required int index,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Covering Area ${index + 1}', style: w600_14p()),
              // Only show delete button if it's not the first area (index 0)
              if (index > 0)
                IconButton(
                  icon: Icon(Icons.delete_outline, color: Colors.red, size: 20),
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  onPressed: () => controller.removeCoveringArea(index),
                ),
            ],
          ),
          SizedBox(height: 15),
          CustomTextField(
            label: '',
            hint: 'Choose an option',
            controller: areaData.optionController,
            isRequired: false,
          ),
        ],
      ),
    );
  }

  static Widget _buildDetailItem(String text, {bool isLink = false}) {
    return Text(text, style: w700_14p(color: AppColor.cFA3A63));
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

  // Helper function to show date picker
  Future<void> _selectDate(
    BuildContext context,
    TextEditingController controller, {
    bool allowPastDates = false,
  }) async {
    final DateTime now = DateTime.now();
    final DateTime initialDate = allowPastDates ? now : now.add(Duration(days: 1));
    final DateTime firstDate = allowPastDates ? DateTime(1900) : now;
    final DateTime lastDate = DateTime(2100);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.cFA3A63,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      // Format the date as YYYY-MM-DD
      controller.text = '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
    }
  }
}
