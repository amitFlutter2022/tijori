import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../api/services/bucket_service.dart';

class WarrantyBucketController extends GetxController {
  final bucketService = BucketService();

  // ========== Data from previous screens ==========
  String bucketName = '';
  String bucketDescription = '';
  String categoryId = '';
  String categoryName = '';
  String subCategoryId = '';
  String subCategoryName = '';
  File? uploadedFile;
  String uploadedFileName = '';

  // ========== Details of Warranty ==========
  final brandNameController = TextEditingController();
  final priceController = TextEditingController();
  final serialNumberController = TextEditingController();
  final sellerNameController = TextEditingController();
  final sellerPhoneController = TextEditingController();
  final sellerPhoneCountryCode = '+965'.obs;

  final startDateController = TextEditingController();
  final expiryDateController = TextEditingController();
  final purchaseLocationController = TextEditingController();
  final countryOfManufactureController = TextEditingController();
  final storeLocationController = TextEditingController();

  // ========== Expiry Reminder ==========
  final addExpiryReminder = true.obs;
  final expiryReminderController = TextEditingController(text: 'One Week before');

  // ========== Warranty Covering ==========
  final coveringAreasController = TextEditingController();
  final coveringAreasList = <CoveringAreaData>[].obs;

  // ========== UI State ==========
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Get arguments from previous screen (ChooseWarrantyCategoryScreen)
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      bucketName = args['bucketName'] ?? '';
      bucketDescription = args['bucketDescription'] ?? '';
      categoryId = args['categoryId'] ?? '';
      categoryName = args['categoryName'] ?? '';
      subCategoryId = args['subCategoryId'].value ?? '';
      subCategoryName = args['subCategoryName'].value ?? '';
      uploadedFile = args['uploadedFile'];
      uploadedFileName = args['uploadedFileName'] ?? '';

      print('📜 WarrantyBucketController initialized');
      print('📜 Bucket Name: $bucketName');
      print('📜 Category: $categoryName');
      print('📜 SubCategory: $subCategoryName');
      print('📜 Uploaded File: $uploadedFileName');
    }

    // Initialize with one covering area
    addCoveringArea();
  }

  @override
  void onClose() {
    // Dispose warranty controllers
    brandNameController.dispose();
    priceController.dispose();
    serialNumberController.dispose();
    sellerNameController.dispose();
    sellerPhoneController.dispose();
    startDateController.dispose();
    expiryDateController.dispose();
    purchaseLocationController.dispose();
    countryOfManufactureController.dispose();
    storeLocationController.dispose();
    expiryReminderController.dispose();
    coveringAreasController.dispose();

    // Dispose covering area controllers
    for (var area in coveringAreasList) {
      area.dispose();
    }

    super.onClose();
  }

  // ========== Covering Areas Methods ==========
  void addCoveringArea() {
    coveringAreasList.add(CoveringAreaData());
  }

  void removeCoveringArea(int index) {
    if (coveringAreasList.length > 1) {
      coveringAreasList[index].dispose();
      coveringAreasList.removeAt(index);
    }
  }

  // ========== Validation Methods ==========
  bool validateWarrantyForm() {
    // Validate required fields (marked with red asterisk)
    if (brandNameController.text.trim().isEmpty) {
      _showError('Please enter the brand name');
      return false;
    }

    // Validate covering areas if any
    for (int i = 0; i < coveringAreasList.length; i++) {
      final area = coveringAreasList[i];
      if (area.optionController.text.trim().isEmpty) {
        _showError('Please enter option for covering area ${i + 1}');
        return false;
      }
    }

    return true;
  }

  void _showError(String message) {
    Get.snackbar(
      'Validation Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade100,
      colorText: Colors.red.shade900,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      duration: const Duration(seconds: 3),
    );
  }

  void _showSuccess(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade100,
      colorText: Colors.green.shade900,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
      duration: const Duration(seconds: 3),
    );
  }

  // ========== API Call Method ==========
  Future<void> createWarrantyBucket() async {
    if (!validateWarrantyForm()) {
      return;
    }

    isLoading.value = true;

    try {
      print('🚀 Creating warranty bucket...');

      // Prepare covering areas
      final List<WarrantyCoveringArea> coveringAreas = coveringAreasList.map((area) {
        return WarrantyCoveringArea(
          area: area.optionController.text.trim(),
        );
      }).toList();

      print('📦 ========== API REQUEST DATA ==========');
      print('📦 Bucket Name: $bucketName');
      print('📦 Bucket Description: $bucketDescription');
      print('📦 Category ID: $categoryId');
      print('📦 SubCategory ID: $subCategoryId');
      print('📦 Brand Name: ${brandNameController.text.trim()}');
      print('📦 Price: ${priceController.text.trim()}');
      print('📦 Serial Number: ${serialNumberController.text.trim()}');
      print('📦 Seller Name: ${sellerNameController.text.trim()}');
      print('📦 Start Date: ${startDateController.text.trim()}');
      print('📦 Expiry Date: ${expiryDateController.text.trim()}');
      print('📦 Number of Covering Areas: ${coveringAreas.length}');
      print('📦 Covering Areas:');
      for (int i = 0; i < coveringAreas.length; i++) {
        print('   ${i + 1}. ${coveringAreas[i].area}');
      }
      print('📦 Uploaded File: $uploadedFileName');
      print('📦 =====================================');

      // Call the API
      final response = await bucketService.createWarrantyBucket(
        name: bucketName,
        description: bucketDescription,
        categoryId: categoryId,
        subCategoryId: subCategoryId,
        isScanOcr: false,
        uploadedFile: uploadedFile,

        // About Warranty - Details of Warranty
        nameOfBrand: brandNameController.text.trim(),
        price: double.tryParse(priceController.text.trim()) ?? 0.0,
        serialNumber: serialNumberController.text.trim(),
        sellerName: sellerNameController.text.trim(),
        sellerPhoneCountryCode: sellerPhoneCountryCode.value,
        sellerPhoneNumber: sellerPhoneController.text.trim(),
        startDateOfWarranty: startDateController.text.trim(),
        expiryDateOfWarranty: expiryDateController.text.trim(),
        purchaseLocation: purchaseLocationController.text.trim(),
        countryOfManufacture: countryOfManufactureController.text.trim(),
        storeLocationLink: storeLocationController.text.trim(),
        remindForExpiry: addExpiryReminder.value,
        reminderTimeframe: addExpiryReminder.value ? expiryReminderController.text.trim() : '',

        // About Warranty - Warranty Covering
        coveringAreas: coveringAreas,
      );

      if (response.success) {
        print('✅ Warranty bucket created successfully');
        _showSuccess(response.message ?? 'Warranty bucket created successfully');

        // Show success dialog
        Get.bottomSheet(
          WarrantyBucketCreatedDialog(),
          isScrollControlled: true,
          isDismissible: false,
          enableDrag: false,
        );
      } else {
        print('❌ Failed to create warranty bucket: ${response.message}');
        _showError(response.message ?? 'Failed to create warranty bucket');
      }
    } catch (e) {
      print('❌ Error creating warranty bucket: $e');
      _showError('An unexpected error occurred while creating the bucket');
    } finally {
      isLoading.value = false;
    }
  }
}

// ========== Data Classes ==========

/// Covering area data class
class CoveringAreaData {
  final optionController = TextEditingController();

  void dispose() {
    optionController.dispose();
  }
}

/// Success dialog widget
class WarrantyBucketCreatedDialog extends StatelessWidget {
  const WarrantyBucketCreatedDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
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
                Get.until((route) => route.isFirst);
              },
              child: const Icon(Icons.close, size: 28, color: Colors.black87),
            ),
          ),

          const SizedBox(height: 20),

          // Success Icon
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_circle,
              size: 80,
              color: Colors.green.shade600,
            ),
          ),

          const SizedBox(height: 20),

          // Success Title
          const Text(
            'Warranty Successfully Added',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 10),

          // Success Message
          const Text(
            'Congrats! Your Warranty Bucket was added successfully.',
            style: TextStyle(fontSize: 14),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 32),

          // Continue Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Get.until((route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFA3A63),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32),
                ),
              ),
              child: const Text(
                'GO BACK TO MY HOMEPAGE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
