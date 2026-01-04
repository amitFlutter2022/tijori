import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../api/services/category_service.dart';

class CategoryNameController extends GetxController {
  final categoryService = CategoryService();
  final ImagePicker _picker = ImagePicker();

  final nameController = TextEditingController();
  final isLoading = false.obs;
  final selectedImage = Rx<File?>(null);

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }

  Future<void> pickImage() async {
    // Show options to user
    await Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 20),
              Text(
                'Choose Image Source',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 20),
              ListTile(
                leading: Icon(Icons.camera_alt, color: Color(0xFFFA3A63)),
                title: Text('Camera'),
                onTap: () {
                  Get.back();
                  _pickImageFromSource(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_library, color: Color(0xFFFA3A63)),
                title: Text('Gallery'),
                onTap: () {
                  Get.back();
                  _pickImageFromSource(ImageSource.gallery);
                },
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
      isDismissible: true,
    );
  }

  Future<void> _pickImageFromSource(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (image != null) {
        selectedImage.value = File(image.path);
        print('📸 Image selected: ${image.path}');
      }
    } catch (e) {
      print('❌ Error picking image: $e');
      Get.snackbar(
        'kError'.tr,
        'Failed to pick image',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
    }
  }

  Future<void> removeImage() async {
    selectedImage.value = null;
  }

  Future<void> createCategory() async {
    // Validate name
    if (nameController.text.trim().isEmpty) {
      Get.snackbar(
        'kError'.tr,
        'Please enter category name',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    // Validate image
    if (selectedImage.value == null) {
      Get.snackbar(
        'kError'.tr,
        'Please select a category icon',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: const EdgeInsets.all(16),
        borderRadius: 8,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    isLoading.value = true;

    try {
      final response = await categoryService.createCategory(
        name: nameController.text.trim(),
        iconFile: selectedImage.value!,
      );

      if (response.success) {
        Get.back(result: true);
        Get.snackbar(
          'kSuccess'.tr,
          response.message ?? 'Category created successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          duration: const Duration(seconds: 2),
        );

        // Close the bottom sheet and return success flag

      } else {
        Get.snackbar(
          'kError'.tr,
          response.message ?? 'Failed to create category',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      print('❌ Error creating category: $e');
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
}
