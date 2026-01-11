import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/custom_text_field.dart';
import 'package:tijori/screens/add_bucket/contract_bucket/contract_bucket_controller.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/app_font.dart';
import '../../../constants/background_color_widget.dart';
import '../../../constants/create_reminder_button.dart';
import '../../../constants/settings_button.dart';
import '../../../utils/image_view.dart';

// Import DocumentData from controller
export 'contract_bucket_controller.dart' show DocumentData;

class DocumentsContractFieldsScreen extends GetView<ContractBucketController> {
  DocumentsContractFieldsScreen({super.key});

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
                                Text(' Contract', style: w700_18p()),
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
                          Text('About documents', style: w700_28p()),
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
                        'Add more document to your contract',
                        style: w400_14p(),
                      ),

                      SizedBox(height: 20),

                      // Remarks field
                      CustomTextField(
                        label: 'Remarks',
                        hint: 'Enter remarks about the documents (Optional)',
                        controller: controller.documentsRemarksController,
                        maxLines: 3,
                        isRequired: false,
                      ),

                      SizedBox(height: 20),

                      // Dynamic document cards
                      Obx(() => Column(
                        children: List.generate(
                          controller.documentsList.length,
                          (index) {
                            final doc = controller.documentsList[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 24),
                              child: _buildDocumentCard(
                                title: '${_getOrdinal(index + 1)} Document',
                                documentData: doc,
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
                            onPressed: () => controller.addDocument(),
                            icon: ImageView(path: AppAssets.icAdd, width: 18),
                            label: Text('Add more document', style: w400_14p()),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),

                      Obx(() => AppButton.gradient(
                        text: controller.isLoading.value
                          ? 'CREATING...'
                          : 'add my bucket'.toUpperCase(),
                        onPressed: controller.isLoading.value
                          ? (){}
                          : () => controller.createContractBucket(),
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

  Widget _buildDocumentCard({
    required String title,
    required DocumentData documentData,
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
              // Only show delete button if it's not the first document (index 0)
              if (index > 0)
                IconButton(
                  icon: Icon(Icons.delete_outline, color: Colors.red, size: 20),
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  onPressed: () => controller.removeDocument(index),
                ),
            ],
          ),
          SizedBox(height: 15),

          CustomTextField(
            label: 'Type of document',
            hint: 'Enter document type',
            controller: documentData.typeController,
            isRequired: true,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Document type is required';
              }
              return null;
            },
          ),

          SizedBox(height: 15),

          // File upload field
          Obx(() => CustomTextField(
            label: 'Upload the document',
            hint: documentData.fileName.value.isEmpty
              ? 'Select file (PDF, Word...)'
              : documentData.fileName.value,
            readOnly: true,
            onTap: () => _pickDocument(documentData),
            suffixIcon: Icon(Icons.upload_file, size: 20),
            isRequired: false,
          )),

          SizedBox(height: 15),

          CustomTextField(
            label: 'Start Date',
            hint: 'Select start date (Optional)',
            controller: documentData.startDateController,
            readOnly: true,
            onTap: () => _selectDate(
              Get.context!,
              documentData.startDateController,
              allowPastDates: true,
            ),
            suffixIcon: Icon(Icons.calendar_today, size: 20),
            isRequired: false,
          ),

          SizedBox(height: 15),

          CustomTextField(
            label: 'End date',
            hint: 'Select end date',
            controller: documentData.endDateController,
            readOnly: true,
            onTap: () => _selectDate(
              Get.context!,
              documentData.endDateController,
              allowPastDates: false,
            ),
            suffixIcon: Icon(Icons.calendar_today, size: 20),
            isRequired: true,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'End date is required';
              }
              // Validate end date is after start date
              if (documentData.startDateController.text.trim().isNotEmpty) {
                final startDate = DateTime.tryParse(documentData.startDateController.text.trim());
                final endDate = DateTime.tryParse(value.trim());
                if (startDate != null && endDate != null && endDate.isBefore(startDate)) {
                  return 'End date must be after start date';
                }
              }
              return null;
            },
          ),

          SizedBox(height: 15),

          CustomTextField(
            label: 'Extension Date',
            hint: 'Select extension date (Optional)',
            controller: documentData.extensionDateController,
            readOnly: true,
            onTap: () => _selectDate(
              Get.context!,
              documentData.extensionDateController,
              allowPastDates: false,
            ),
            suffixIcon: Icon(Icons.calendar_today, size: 20),
            isRequired: false,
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
          BackButton(),
          Spacer(),
          CreateReminderButton(),
          SizedBox(width: 10),
          SettingsButton(),
        ],
      ),
    );
  }

  // Helper function to convert numbers to ordinal strings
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

  // Helper function to pick document file
  Future<void> _pickDocument(DocumentData documentData) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx'],
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final fileName = result.files.single.name;

        // Store file and filename
        documentData.file = file;
        documentData.fileName.value = fileName;

        print('📄 Document selected: $fileName');
        print('📄 File path: ${file.path}');
      }
    } catch (e) {
      print('❌ Error picking document: $e');
      Get.snackbar(
        'Error',
        'Failed to pick document',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 3),
      );
    }
  }
}
