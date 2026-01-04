import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../api/models/subcategory_model.dart';
import '../../../api/services/subcategory_service.dart';

class ChooseContractCategoryController extends GetxController {
  final subcategoryService = SubcategoryService();

  final isLoading = false.obs;
  final subcategories = <SubcategoryModel>[].obs;
  final selectedSubcategoryId = ''.obs;

  String categoryId = '';
  String categoryName = '';
  String bucketName = '';
  String bucketDescription = '';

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

      print('🏗️ ChooseContractCategoryController: Category ID: $categoryId');
      print('🏗️ ChooseContractCategoryController: Category Name: $categoryName');
      print('🏗️ ChooseContractCategoryController: Bucket Name: $bucketName');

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

  void selectSubcategory(String subcategoryId) {
    print('🎯 Selecting subcategory: $subcategoryId');
    selectedSubcategoryId.value = subcategoryId;
    print('🎯 Selected subcategory ID is now: ${selectedSubcategoryId.value}');

    // Find and log the subcategory name
    final subcategory = subcategories.firstWhereOrNull((sub) => sub.id == subcategoryId);
    if (subcategory != null) {
      print('🎯 Subcategory name: ${subcategory.name}');
    }
  }

  void onNextPressed() {
    if (selectedSubcategoryId.value.isEmpty) {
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

    // Find the selected subcategory
    final subcategory = subcategories.firstWhereOrNull(
      (sub) => sub.id == selectedSubcategoryId.value,
    );

    if (subcategory == null) {
      Get.snackbar(
        'kError'.tr,
        'Selected subcategory not found',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    // Navigate to AboutContractFieldsScreen with all data
    Get.toNamed(
      '/aboutContractFieldsScreen',
      arguments: {
        'bucketName': bucketName,
        'bucketDescription': bucketDescription,
        'categoryId': categoryId,
        'categoryName': categoryName,
        'subCategoryId': subcategory.id,
        'subCategoryName': subcategory.name,
      },
    );
  }
}
