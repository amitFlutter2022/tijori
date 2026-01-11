import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../api/models/subcategory_model.dart';
import '../../../api/services/subcategory_service.dart';

class ChooseContractCategoryController extends GetxController {
  final subcategoryService = SubcategoryService();

  final isLoading = false.obs;
  final subcategories = <SubcategoryModel>[].obs;
  final selectedSubcategoryId = ''.obs;
  final selectedSubcategoryName = ''.obs;

  String categoryId = '';
  String categoryName = '';
  String bucketName = '';
  String bucketDescription = '';
  File? uploadedFile;
  String uploadedFileName = '';

  @override
  void onInit() {
    super.onInit();

    // Get arguments passed from previous screen
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      categoryId = args['categoryId'] ?? '';
      categoryName = args['categoryName'] ?? '';
      bucketName = args['bucketName'] ?? '';
      bucketDescription = args['bucketDescription'] ?? '';
      uploadedFile = args['uploadedFile'];
      uploadedFileName = args['uploadedFileName'] ?? '';

      print('🏗️ ChooseContractCategoryController: Category ID: $categoryId');
      print('🏗️ ChooseContractCategoryController: Category Name: $categoryName');
      print('🏗️ ChooseContractCategoryController: Bucket Name: $bucketName');
      print('🏗️ ChooseContractCategoryController: Uploaded File: $uploadedFileName');

      // Fetch subcategories for this category
      fetchSubcategories();
    }
  }

  Future<void> fetchSubcategories() async {
    if (categoryId.isEmpty) {
      print('⚠️ Category ID is empty, cannot fetch subcategories');
      return;
    }

    isLoading.value = true;

    try {
      final response = await subcategoryService.getSubcategoriesByCategory(categoryId);

      if (response.success && response.data != null) {
        subcategories.value = response.data!;

        // Set the first subcategory as default if available
        if (subcategories.isNotEmpty) {
          selectedSubcategoryId.value = subcategories.first.id;
          selectedSubcategoryName.value = subcategories.first.name;
        }

        print('✅ Fetched ${subcategories.length} subcategories');
      } else {
        // Show error message
        Get.snackbar(
          'kError'.tr,
          response.message ?? 'Failed to load subcategories',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      print('❌ Error fetching subcategories: $e');
      // Show error message
      Get.snackbar(
        'kError'.tr,
        'kAnUnexpectedErrorOccurred'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void selectSubcategory(String subcategoryId, String name) {
    print('🎯 Selecting subcategory: $subcategoryId');
    selectedSubcategoryId.value = subcategoryId;
    selectedSubcategoryName.value = name;
    print('🎯 Selected subcategory ID is now: ${selectedSubcategoryId.value}');

    // Find and log the subcategory name
    final subcategory = subcategories.firstWhereOrNull((sub) => sub.id == subcategoryId);
    if (subcategory != null) {
      print('🎯 Subcategory name: ${subcategory.name}');
    }
  }


}
