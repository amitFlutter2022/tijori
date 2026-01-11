import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../api/models/category_model.dart';
import '../../api/services/category_service.dart';
import '../../controllers/auth_controller.dart';
import '../../main.dart';
import '../../routs/route_strings.dart';

class AddBucketController extends GetxController {
  final categoryService = CategoryService();
  final authController = AuthController.instance;

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final documentController = TextEditingController();

  final isLoading = false.obs;
  final categories = <CategoryModel>[].obs;
  final selectedCategoryId = ''.obs;

  // File upload support
  File? uploadedFile;
  final fileName = ''.obs;

  @override
  void onInit() {
    super.onInit();

    // Debug: Check if user is logged in
    print('🪣 AddBucketController: User logged in: ${authController.isLoggedIn}');
    print('🪣 AddBucketController: Access token exists: ${authController.accessToken.isNotEmpty}');
    print('🪣 AddBucketController: User ID: ${authController.userId}');
    print('🪣 AddBucketController: User Role: ${authController.user?.role?.name}');
    print('🪣 AddBucketController: Is Commercial: ${authController.isCommercialUser}');

    fetchCategories();
  }

  @override
  void onClose() {
    nameController.dispose();
    descriptionController.dispose();
    documentController.dispose();
    super.onClose();
  }

  Future<void> fetchCategories() async {
    isLoading.value = true;

    try {
      final response = await categoryService.getMyCategories();

      if (response.success && response.data != null) {
        categories.value = response.data!;

        // Set the first category as default if available
        if (categories.isNotEmpty) {
          selectedCategoryId.value = categories.first.id;
        }
      } else {
        // Show error message
        Get.snackbar(
          'kError'.tr,
          response.message ?? 'kFailedToLoadCategories'.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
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

  void selectCategory(String categoryId) {
    print('🎯 Selecting category: $categoryId');
    selectedCategoryId.value = categoryId;
    print('🎯 Selected category ID is now: ${selectedCategoryId.value}');

    // Find and log the category name
    final category = categories.firstWhereOrNull((cat) => cat.id == categoryId);
    if (category != null) {
      print('🎯 Category name: ${category.name}');
    }
  }

  /// Pick document file
  Future<void> pickDocument() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'jpeg', 'jpg', 'png', 'rtf', 'xls', 'xlsx'],
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        uploadedFile = File(result.files.single.path!);
        fileName.value = result.files.single.name;
        documentController.text = result.files.single.name;

        print('📄 Document selected: ${fileName.value}');
        print('📄 File path: ${uploadedFile!.path}');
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

  /// Map category names to routes
  String? _getCategoryRoute(String categoryName) {
    // Normalize category name (uppercase, trim)
    final normalizedName = categoryName.toUpperCase().trim();

    // Personal User Categories
    if (!MyApp.isCommercial) {
      switch (normalizedName) {
        case 'CONTRACT':
          return RouteStrings.chooseContractCategoryScreen;
        case 'WARRANTIES':
          return RouteStrings.chooseWarrantyCategoryScreen;
        case 'INSURANCE':
          return null; // No specific screen, handle as needed
        case 'PERSONAL DOC':
          return null; // No specific screen, handle as needed
        case 'MY TRIPS':
          return RouteStrings.aboutTripFieldsScreen;
        case 'MY APPOINTMENTS':
          return RouteStrings.aboutAppointmentFieldsScreen;
        case 'MY MEDICINE':
          return RouteStrings.aboutMedicineFieldsScreen;
        default:
          return null;
      }
    }
    // Commercial User Categories
    else {
      switch (normalizedName) {
        case 'CONTRACT':
          return RouteStrings.chooseContractCategoryScreen;
        case 'COMPANY DOCUMENTS':
          return RouteStrings.commercialAboutCompanyDocumentsFieldsScreen;
        case 'WORKERS':
          return RouteStrings.commercialAboutWorkerFieldsScreen;
        case 'APPOINTMENTS':
          return RouteStrings.aboutAppointmentFieldsScreen;
        case 'MY INVOICES':
          return null; // No specific screen defined
        case 'SUPPLIERS LIST':
          return RouteStrings.commercialAboutSupplierFieldsScreen;
        case 'OTHERS':
          return RouteStrings.categoryFormScreen;
        default:
          return null;
      }
    }
  }

  void onNextPressed() {
    // Validate bucket name
    if (nameController.text.trim().isEmpty) {
      Get.snackbar(
        'kError'.tr,
        'Please enter a bucket name',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    // Validate bucket description
    if (descriptionController.text.trim().isEmpty) {
      Get.snackbar(
        'kError'.tr,
        'Please enter a bucket description',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    // Validate category selection
    if (selectedCategoryId.value.isEmpty) {
      Get.snackbar(
        'kError'.tr,
        'Please select a category',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    // Validate file upload (mandatory)
    if (uploadedFile == null) {
      Get.snackbar(
        'kError'.tr,
        'Please upload a document',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    // Find the selected category
    final selectedCategory = categories.firstWhereOrNull(
      (cat) => cat.id == selectedCategoryId.value,
    );

    if (selectedCategory == null) {
      Get.snackbar(
        'kError'.tr,
        'Selected category not found',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    // Get the route for the selected category
    final route = _getCategoryRoute(selectedCategory.name);

    if (route != null) {
      // Pass category ID, bucket name, description, uploaded file, and hasSubCategories flag to the next screen
      Get.toNamed(
        route,
        arguments: {
          'categoryId': selectedCategory.id,
          'categoryName': selectedCategory.name,
          'bucketName': nameController.text.trim(),
          'bucketDescription': descriptionController.text.trim(),
          'uploadedFile': uploadedFile,
          'uploadedFileName': fileName.value,
          'hasSubCategories': selectedCategory.hasSubCategories,
        },
      );
    } else {
      // Handle categories without specific routes
      Get.snackbar(
        'Info',
        'Screen for "${selectedCategory.name}" is not available yet',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade100,
        colorText: Colors.orange.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
    }
  }
}
