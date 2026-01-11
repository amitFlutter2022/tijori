import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../api/services/bucket_service.dart';

class ContractBucketController extends GetxController {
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

  // ========== Details of Contractor ==========
  final companyNameController = TextEditingController();
  final representativeNameController = TextEditingController();
  final contractorPhoneController = TextEditingController();
  final contractorWhatsAppController = TextEditingController();
  final contractorEmailController = TextEditingController();

  final contractorPhoneCountryCode = '+965'.obs;
  final contractorWhatsAppCountryCode = '+965'.obs;

  // ========== Details of Contract ==========
  final contractNameController = TextEditingController();
  final contractDateController = TextEditingController();
  final contractAmountController = TextEditingController();

  // ========== Details of Payments ==========
  final numberOfPaymentsController = TextEditingController();
  final paymentMethodController = TextEditingController();

  // Payment details list
  final paymentDetailsList = <PaymentDetailsData>[].obs;

  // ========== Achievements Details ==========
  final achievementsNotificationController = TextEditingController();

  // Achievement phases list
  final achievementPhasesList = <AchievementPhaseData>[].obs;

  // ========== Document Details ==========
  final documentsRemarksController = TextEditingController();
  final documentsList = <DocumentData>[].obs;

  // ========== UI State ==========
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Get arguments from previous screen (ChooseContractCategoryScreen)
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

      print('📋 ContractBucketController initialized');
      print('📋 Bucket Name: $bucketName');
      print('📋 Category: $categoryName');
      print('📋 SubCategory: $subCategoryName');
      print('📋 Uploaded File: $uploadedFileName');
    }

    // Initialize with one payment detail
    addPaymentDetail();

    // Initialize with one achievement phase
    addAchievementPhase();

    // Initialize with one document
    addDocument();

    // Listen to number of payments field changes
    numberOfPaymentsController.addListener(_updatePaymentCount);
  }

  @override
  void onClose() {
    // Remove listener
    numberOfPaymentsController.removeListener(_updatePaymentCount);

    // Dispose contractor controllers
    companyNameController.dispose();
    representativeNameController.dispose();
    contractorPhoneController.dispose();
    contractorWhatsAppController.dispose();
    contractorEmailController.dispose();

    // Dispose contract controllers
    contractNameController.dispose();
    contractDateController.dispose();
    contractAmountController.dispose();

    // Dispose payment controllers
    numberOfPaymentsController.dispose();
    paymentMethodController.dispose();

    // Dispose achievements controller
    achievementsNotificationController.dispose();

    // Dispose documents controller
    documentsRemarksController.dispose();

    // Dispose payment detail controllers
    for (var payment in paymentDetailsList) {
      payment.dispose();
    }

    // Dispose achievement phase controllers
    for (var phase in achievementPhasesList) {
      phase.dispose();
    }

    // Dispose document controllers
    for (var doc in documentsList) {
      doc.dispose();
    }

    super.onClose();
  }

  // ========== Payment Details Methods ==========
  void addPaymentDetail() {
    paymentDetailsList.add(PaymentDetailsData());
  }

  void removePaymentDetail(int index) {
    if (paymentDetailsList.length > 1) {
      paymentDetailsList[index].dispose();
      paymentDetailsList.removeAt(index);
    }
  }

  // Update payment count based on numberOfPayments field
  void _updatePaymentCount() {
    final text = numberOfPaymentsController.text.trim();
    if (text.isEmpty) return;

    final count = int.tryParse(text);
    if (count == null || count <= 0) return;

    final currentCount = paymentDetailsList.length;

    if (count > currentCount) {
      // Add more payment details
      for (int i = currentCount; i < count; i++) {
        addPaymentDetail();
      }
    } else if (count < currentCount) {
      // Remove extra payment details
      for (int i = currentCount - 1; i >= count; i--) {
        paymentDetailsList[i].dispose();
        paymentDetailsList.removeAt(i);
      }
    }
  }

  // ========== Achievement Details Methods ==========
  void addAchievementPhase() {
    achievementPhasesList.add(AchievementPhaseData());
  }

  void removeAchievementPhase(int index) {
    if (achievementPhasesList.length > 1) {
      achievementPhasesList[index].dispose();
      achievementPhasesList.removeAt(index);
    }
  }

  // ========== Document Details Methods ==========
  void addDocument() {
    documentsList.add(DocumentData());
  }

  void removeDocument(int index) {
    if (documentsList.length > 1) {
      documentsList[index].dispose();
      documentsList.removeAt(index);
    }
  }

  // ========== Validation Methods ==========
  bool validateContractForm() {
    // Validate required fields (marked with red asterisk)
    if (companyNameController.text.trim().isEmpty) {
      _showError('Please enter the company name');
      return false;
    }

    if (contractNameController.text.trim().isEmpty) {
      _showError('Please enter the contract name');
      return false;
    }

    // Validate payment details
    for (int i = 0; i < paymentDetailsList.length; i++) {
      final payment = paymentDetailsList[i];
      if (payment.amountController.text.trim().isEmpty) {
        _showError('Please enter amount for payment ${i + 1}');
        return false;
      }
      if (payment.dueDateController.text.trim().isEmpty) {
        _showError('Please enter due date for payment ${i + 1}');
        return false;
      }
    }

    // Validate achievement phases
    for (int i = 0; i < achievementPhasesList.length; i++) {
      final phase = achievementPhasesList[i];
      if (phase.dueDateController.text.trim().isEmpty) {
        _showError('Please enter due date for phase ${i + 1}');
        return false;
      }
      if (phase.percentageController.text.trim().isEmpty) {
        _showError('Please enter percentage for phase ${i + 1}');
        return false;
      }
    }

    return true;
  }

  bool validateDocumentForm() {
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

  // ========== Navigation Methods ==========
  void navigateToDocumentsScreen() {
    if (!validateContractForm()) {
      return;
    }

    // Navigate to documents screen
    // The controller instance persists, so no need to pass data
    Get.toNamed('/contractDocumentsFieldsScreen');
  }

  // ========== API Call Method ==========
  Future<void> createContractBucket() async {
    if (!validateDocumentForm()) {
      return;
    }

    isLoading.value = true;

    try {
      print('🚀 Creating contract bucket...');

      // Prepare payment details
      final List<PaymentDetail> payments = paymentDetailsList.map((p) {
        return PaymentDetail(
          amount: double.tryParse(p.amountController.text.trim()) ?? 0.0,
          dueDate: p.dueDateController.text.trim(),
          notificationTiming: p.notificationController.text.trim(),
        );
      }).toList();

      // Prepare achievement details
      final List<AchievementDetail> achievements = achievementPhasesList.map((a) {
        return AchievementDetail(
          dueDate: a.dueDateController.text.trim(),
          notificationTiming: a.notificationController.text.trim(),
          percentage: int.tryParse(a.percentageController.text.trim()) ?? 0,
        );
      }).toList();

      // Prepare documents information
      final List<DocumentInformation> documents = documentsList.map((d) {
        return DocumentInformation(
          type: d.typeController.text.trim(),
          startDate: d.startDateController.text.trim().isEmpty
              ? contractDateController.text.trim()
              : d.startDateController.text.trim(),
          endDate: d.endDateController.text.trim(),
          extensionDate: d.extensionDateController.text.trim().isEmpty
              ? d.endDateController.text.trim()
              : d.extensionDateController.text.trim(),
        );
      }).toList();

      print('📦 ========== API REQUEST DATA ==========');
      print('📦 Bucket Name: $bucketName');
      print('📦 Bucket Description: $bucketDescription');
      print('📦 Category ID: $categoryId');
      print('📦 SubCategory ID: $subCategoryId');
      print('📦 Company Name: ${companyNameController.text.trim()}');
      print('📦 Contract Name: ${contractNameController.text.trim()}');
      print('📦 Contract Date: ${contractDateController.text.trim()}');
      print('📦 Contract Amount: ${contractAmountController.text.trim()}');
      print('📦 Payment Method: ${paymentMethodController.text.trim()}');
      print('📦 Number of Payments: ${payments.length}');
      print('📦 Payment Details:');
      for (int i = 0; i < payments.length; i++) {
        print('   ${i + 1}. Amount: ${payments[i].amount}, Due: ${payments[i].dueDate}');
      }
      print('📦 Number of Achievement Phases: ${achievements.length}');
      print('📦 Achievement Details:');
      for (int i = 0; i < achievements.length; i++) {
        print('   ${i + 1}. Due: ${achievements[i].dueDate}, %: ${achievements[i].percentage}');
      }
      print('📦 Number of Documents: ${documents.length}');
      print('📦 Document Details:');
      for (int i = 0; i < documents.length; i++) {
        print('   ${i + 1}. Type: ${documents[i].type}, End: ${documents[i].endDate}');
      }
      print('📦 =====================================');

      // Call the API
      final response = await bucketService.createContractBucket(
        name: bucketName,
        description: bucketDescription,
        categoryId: categoryId,
        subCategoryId: subCategoryId,
        isScanOcr: false,
        uploadedFile: uploadedFile,

        // Contractor details
        companyName: companyNameController.text.trim(),
        representativeCompanyName: representativeNameController.text.trim(),
        contractorPhoneCountryCode: contractorPhoneCountryCode.value,
        contractorPhoneNumber: contractorPhoneController.text.trim(),
        contractorWhatsAppCountryCode: contractorWhatsAppCountryCode.value,
        contractorWhatsAppNumber: contractorWhatsAppController.text.trim(),
        contractorEmail: contractorEmailController.text.trim(),

        // Contract details
        contractName: contractNameController.text.trim(),
        contractDate: contractDateController.text.trim(),
        contractAmount: double.tryParse(contractAmountController.text.trim()) ?? 0.0,

        // Payment details
        numberOfPayments: paymentDetailsList.length,
        paymentMethod: paymentMethodController.text.trim(),
        paymentDetails: payments,

        // Achievement details
        achievementsGetNotified: achievementsNotificationController.text.trim(),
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

// ========== Data Classes ==========

/// Payment details data class
class PaymentDetailsData {
  final amountController = TextEditingController();
  final dueDateController = TextEditingController();
  final notificationController = TextEditingController(text: '1 day before');

  void dispose() {
    amountController.dispose();
    dueDateController.dispose();
    notificationController.dispose();
  }
}

/// Achievement phase data class
class AchievementPhaseData {
  final dueDateController = TextEditingController();
  final notificationController = TextEditingController(text: '1 week before');
  final percentageController = TextEditingController();

  void dispose() {
    dueDateController.dispose();
    notificationController.dispose();
    percentageController.dispose();
  }
}

/// Document data class
class DocumentData {
  final typeController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final extensionDateController = TextEditingController();

  // File upload support
  File? file;
  final fileName = ''.obs;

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
