import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../api/services/bucket_service.dart';
import '../../../routs/route_strings.dart';

class DocumentsContractFieldsController extends GetxController {
  final bucketService = BucketService();

  // Data from previous screens
  String bucketName = '';
  String bucketDescription = '';
  String categoryId = '';
  String categoryName = '';
  String subCategoryId = '';
  String subCategoryName = '';

  // Contractor details
  String companyName = '';
  String representativeCompanyName = '';
  String contractorPhoneCountryCode = '';
  String contractorPhoneNumber = '';
  String contractorWhatsAppCountryCode = '';
  String contractorWhatsAppNumber = '';
  String contractorEmail = '';

  // Contract details
  String contractName = '';
  String contractDate = '';
  double contractAmount = 0.0;

  // Payment details
  int numberOfPayments = 0;
  String paymentMethod = '';
  List<Map<String, dynamic>> paymentDetails = [];

  // Achievement details
  String achievementsGetNotified = '';
  List<Map<String, dynamic>> achievementDetails = [];

  // Document details
  final documentsRemarksController = TextEditingController();
  final documentsList = <DocumentData>[].obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Get arguments from previous screen
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      // Previous screen data
      bucketName = args['bucketName'] ?? '';
      bucketDescription = args['bucketDescription'] ?? '';
      categoryId = args['categoryId'] ?? '';
      categoryName = args['categoryName'] ?? '';
      subCategoryId = args['subCategoryId'] ?? '';
      subCategoryName = args['subCategoryName'] ?? '';

      // Contractor details
      companyName = args['companyName'] ?? '';
      representativeCompanyName = args['representativeCompanyName'] ?? '';
      contractorPhoneCountryCode = args['contractorPhoneCountryCode'] ?? '';
      contractorPhoneNumber = args['contractorPhoneNumber'] ?? '';
      contractorWhatsAppCountryCode = args['contractorWhatsAppCountryCode'] ?? '';
      contractorWhatsAppNumber = args['contractorWhatsAppNumber'] ?? '';
      contractorEmail = args['contractorEmail'] ?? '';

      // Contract details
      contractName = args['contractName'] ?? '';
      contractDate = args['contractDate'] ?? '';
      contractAmount = args['contractAmount'] ?? 0.0;

      // Payment details
      numberOfPayments = args['numberOfPayments'] ?? 0;
      paymentMethod = args['paymentMethod'] ?? '';
      paymentDetails = List<Map<String, dynamic>>.from(args['paymentDetails'] ?? []);

      // Achievement details
      achievementsGetNotified = args['achievementsGetNotified'] ?? '';
      achievementDetails = List<Map<String, dynamic>>.from(args['achievementDetails'] ?? []);

      print('📄 DocumentsContractFieldsController initialized');
      print('📄 Bucket Name: $bucketName');
      print('📄 Contract Name: $contractName');
      print('📄 Payments: ${paymentDetails.length}');
      print('📄 Achievements: ${achievementDetails.length}');
    }

    // Initialize with one document
    addDocument();
  }

  @override
  void onClose() {
    documentsRemarksController.dispose();

    // Dispose document controllers
    for (var doc in documentsList) {
      doc.dispose();
    }

    super.onClose();
  }

  void addDocument() {
    documentsList.add(DocumentData());
  }

  void removeDocument(int index) {
    if (documentsList.length > 1) {
      documentsList[index].dispose();
      documentsList.removeAt(index);
    }
  }

  bool validateForm() {
    // Validate document details
    for (int i = 0; i < documentsList.length; i++) {
      final doc = documentsList[i];
      if (doc.typeController.text.trim().isEmpty) {
        _showError('Please enter document type for document ${i + 1}');
        return false;
      }
      if (doc.endDateController.text.trim().isEmpty) {
        _showError('Please enter end date for document ${i + 1}');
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

  Future<void> createContractBucket() async {
    if (!validateForm()) {
      return;
    }

    isLoading.value = true;

    try {
      print('🚀 Creating contract bucket...');

      // Prepare payment details
      final List<PaymentDetail> payments = paymentDetails.map((p) {
        return PaymentDetail(
          amount: p['amount'] ?? 0.0,
          dueDate: p['dueDate'] ?? '',
          notificationTiming: p['notificationTiming'] ?? '1 day before',
        );
      }).toList();

      // Prepare achievement details
      final List<AchievementDetail> achievements = achievementDetails.map((a) {
        return AchievementDetail(
          dueDate: a['dueDate'] ?? '',
          notificationTiming: a['notificationTiming'] ?? '1 week before',
          percentage: a['percentage'] ?? 0,
        );
      }).toList();

      // Prepare documents information
      final List<DocumentInformation> documents = documentsList.map((d) {
        return DocumentInformation(
          type: d.typeController.text.trim(),
          startDate: d.startDateController.text.trim().isEmpty
              ? contractDate
              : d.startDateController.text.trim(),
          endDate: d.endDateController.text.trim(),
          extensionDate: d.extensionDateController.text.trim().isEmpty
              ? d.endDateController.text.trim()
              : d.extensionDateController.text.trim(),
        );
      }).toList();

      print('📦 Payment details: ${payments.length}');
      print('📦 Achievement details: ${achievements.length}');
      print('📦 Document details: ${documents.length}');

      // Call the API
      final response = await bucketService.createContractBucket(
        name: bucketName,
        description: bucketDescription,
        categoryId: categoryId,
        subCategoryId: subCategoryId,
        isScanOcr: false,

        // Contractor details
        companyName: companyName,
        representativeCompanyName: representativeCompanyName,
        contractorPhoneCountryCode: contractorPhoneCountryCode,
        contractorPhoneNumber: contractorPhoneNumber,
        contractorWhatsAppCountryCode: contractorWhatsAppCountryCode,
        contractorWhatsAppNumber: contractorWhatsAppNumber,
        contractorEmail: contractorEmail,

        // Contract details
        contractName: contractName,
        contractDate: contractDate,
        contractAmount: contractAmount,

        // Payment details
        numberOfPayments: numberOfPayments,
        paymentMethod: paymentMethod,
        paymentDetails: payments,

        // Achievement details
        achievementsGetNotified: achievementsGetNotified,
        achievementDetails: achievements,

        // Document details
        documentsRemarks: documentsRemarksController.text.trim(),
        documentsInformation: documents,
      );

      if (response.success) {
        print('✅ Contract bucket created successfully');
        _showSuccess(response.message ?? 'Contract bucket created successfully');

        // Show success dialog
        Get.bottomSheet(
          BucketCreatedDialog(),
          isScrollControlled: true,
          isDismissible: false,
          enableDrag: false,
        );
      } else {
        print('❌ Failed to create contract bucket: ${response.message}');
        _showError(response.message ?? 'Failed to create contract bucket');
      }
    } catch (e) {
      print('❌ Error creating contract bucket: $e');
      _showError('An unexpected error occurred while creating the bucket');
    } finally {
      isLoading.value = false;
    }
  }
}

/// Document data class
class DocumentData {
  final typeController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final extensionDateController = TextEditingController();

  void dispose() {
    typeController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    extensionDateController.dispose();
  }
}

/// Success dialog widget
class BucketCreatedDialog extends StatelessWidget {
  const BucketCreatedDialog({super.key});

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
            'Bucket Successfully Added',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 10),

          // Success Message
          const Text(
            'Congrats! Your Contract Bucket was added successfully.',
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
