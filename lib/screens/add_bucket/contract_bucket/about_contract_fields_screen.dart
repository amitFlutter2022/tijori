import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/custom_text_field.dart';
import 'package:tijori/routs/route_strings.dart';
import 'package:tijori/screens/add_bucket/contract_bucket/contract_bucket_controller.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_font.dart';
import '../../../constants/background_color_widget.dart';
import '../../../constants/create_reminder_button.dart';
import '../../../constants/phone_number_field.dart';
import '../../../constants/settings_button.dart';
import '../../../utils/image_view.dart';

// Import data classes from controller
export 'contract_bucket_controller.dart' show PaymentDetailsData, AchievementPhaseData;

class AboutContractFieldsScreen extends GetView<ContractBucketController> {
  AboutContractFieldsScreen({super.key}) {
    Get.put(ContractBucketController());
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
                                Text(controller.bucketName, style: w700_18p()),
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
                                Text(
                                  ' ${controller.subCategoryName}',
                                  style: w700_18p(),
                                ),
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
                      CustomTextField(
                        label: 'Name of the Company',
                        hint: 'Enter the Name of company',
                        controller: controller.companyNameController,
                        isRequired: true,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Company name is required';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Representative Company Name',
                        hint: 'Enter the Representative Name (Optional)',
                        controller: controller.representativeNameController,
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      PhoneNumberField(
                        label: 'Phone number',
                        hint: 'Phone number (Optional)',
                        controller: controller.contractorPhoneController,
                        isRequired: false,
                        transparent: false,
                      ),

                      SizedBox(height: 15),

                      PhoneNumberField(
                        label: 'WhatsApp number',
                        hint: 'WhatsApp number (Optional)',
                        controller: controller.contractorWhatsAppController,
                        isRequired: false,
                        transparent: false,
                      ),
                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Email of the Company',
                        hint: 'Email (Optional)',
                        controller: controller.contractorEmailController,
                        isRequired: false,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value != null && value.trim().isNotEmpty) {
                            // Basic email validation
                            final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                            if (!emailRegex.hasMatch(value.trim())) {
                              return 'Please enter a valid email';
                            }
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      _buildDetailItem('Details of contract'),
                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Name of the Contract',
                        hint: 'Name of the contract',
                        controller: controller.contractNameController,
                        isRequired: true,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Contract name is required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Date of the Contract',
                        hint: 'Select date',
                        controller: controller.contractDateController,
                        isRequired: false,

                        readOnly: true,
                        onTap: () => _selectDate(
                          context,
                          controller.contractDateController,
                          allowPastDates: true,
                        ),
                        suffixIcon: Icon(Icons.calendar_today, size: 20),
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Amount of the Contract',
                        hint: 'Enter amount',
                        controller: controller.contractAmountController,
                        isRequired: false,
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        validator: (value) {
                          if (value != null && value.trim().isNotEmpty) {
                            final amount = double.tryParse(value.trim());
                            if (amount == null || amount <= 0) {
                              return 'Please enter a valid amount';
                            }
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 15),
                      _buildDetailItem('Details of payments'),
                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Number of the payments',
                        hint: 'Enter a number',
                        controller: controller.numberOfPaymentsController,
                        isRequired: false,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value != null && value.trim().isNotEmpty) {
                            final number = int.tryParse(value.trim());
                            if (number == null || number <= 0) {
                              return 'Please enter a valid number';
                            }
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Method of the payment',
                        hint: 'Method of payment',
                        controller: controller.paymentMethodController,
                        isRequired: false,
                      ),

                      SizedBox(height: 15),

                      // Dynamic payment cards (controlled by "Number of payments" field)
                      Obx(() => Column(
                        children: List.generate(
                          controller.paymentDetailsList.length,
                          (index) {
                            final payment = controller.paymentDetailsList[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: _buildPaymentCard(
                                title: '${_getOrdinal(index + 1)} payment',
                                paymentData: payment,
                                index: index,
                              ),
                            );
                          },
                        ),
                      )),

                      SizedBox(height: 15),
                      _buildDetailItem('Achievements details'),
                      SizedBox(height: 15),
                      CustomTextField(
                        label: 'Get notified',
                        hint: 'Monthly notifications',
                        controller: controller.achievementsNotificationController,
                        isRequired: false,
                      ),
                      SizedBox(height: 15),

                      // Dynamic achievement phases
                      Obx(() => Column(
                        children: List.generate(
                          controller.achievementPhasesList.length,
                          (index) {
                            final phase = controller.achievementPhasesList[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: _buildAchievmentCard(
                                title: '${_getOrdinal(index + 1)} Phase: Land topography',
                                phaseData: phase,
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
                            onPressed: () => controller.addAchievementPhase(),
                            icon: ImageView(path: AppAssets.icAdd, width: 18),
                            label: Text('Add new phase', style: w400_14p()),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),

                      AppButton.gradient(
                        text: 'Confirm and Add'.toUpperCase(),
                        onPressed: () => controller.navigateToDocumentsScreen(),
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

  Widget _buildAchievmentCard({
    required String title,
    required AchievementPhaseData phaseData,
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
              Text(title, style: w600_14p()),
              // Only show delete button if it's not the first phase (index 0)
              if (index > 0)
                IconButton(
                  icon: Icon(Icons.delete_outline, color: Colors.red, size: 20),
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  onPressed: () => controller.removeAchievementPhase(index),
                ),
            ],
          ),
          SizedBox(height: 15),
          CustomTextField(
            label: 'Due date',
            hint: 'Select due date',
            controller: phaseData.dueDateController,
            readOnly: true,
            onTap: () => _selectDate(
              Get.context!,
              phaseData.dueDateController,
              allowPastDates: false,
            ),
            suffixIcon: Icon(Icons.calendar_today, size: 20),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Due date is required';
              }
              return null;
            },
          ),
          SizedBox(height: 15),
          CustomTextField(
            label: 'When I get notified',
            hint: 'Get notified 1 week before',
            controller: phaseData.notificationController,
          ),
          SizedBox(height: 15),
          CustomTextField(
            label: 'Percentage of achievement',
            hint: 'Enter percentage (0-100)',
            controller: phaseData.percentageController,
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Percentage is required';
              }
              final percentage = int.tryParse(value.trim());
              if (percentage == null || percentage < 0 || percentage > 100) {
                return 'Please enter a valid percentage (0-100)';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  static Widget _buildDetailItem(String text, {bool isLink = false}) {
    return Text(text, style: w700_14p(color: AppColor.cFA3A63));
  }

  Widget _buildPaymentCard({
    required String title,
    required PaymentDetailsData paymentData,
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
          Text(title, style: w600_14p()),
          SizedBox(height: 15),
          CustomTextField(
            label: 'Amount of the payment',
            hint: 'Enter an amount',
            controller: paymentData.amountController,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Amount is required';
              }
              final amount = double.tryParse(value.trim());
              if (amount == null || amount <= 0) {
                return 'Please enter a valid amount';
              }
              return null;
            },
          ),
          SizedBox(height: 15),
          CustomTextField(
            label: 'Due date of payment',
            hint: 'Select due date',
            controller: paymentData.dueDateController,
            readOnly: true,
            onTap: () => _selectDate(
              Get.context!,
              paymentData.dueDateController,
              allowPastDates: false,
            ),
            suffixIcon: Icon(Icons.calendar_today, size: 20),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Due date is required';
              }
              return null;
            },
          ),
          SizedBox(height: 15),
          CustomTextField(
            label: 'When I get notified',
            hint: 'Get notified 1 Day before',
            controller: paymentData.notificationController,
          ),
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

  // Helper function to convert numbers to ordinal strings (1st, 2nd, 3rd, etc.)
  String _getOrdinal(int number) {
    if (number >= 11 && number <= 13) return '${number}th';
    switch (number % 10) {
      case 1:
        return '${number}st';
      case 2:
        return '${number}nd';
      case 3:
        return '${number}rd';
      default:
        return '${number}th';
    }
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
