import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutContractFieldsController extends GetxController {
  // Data from previous screens
  String bucketName = '';
  String bucketDescription = '';
  String categoryId = '';
  String categoryName = '';
  String subCategoryId = '';
  String subCategoryName = '';

  // Details of Contractor
  final companyNameController = TextEditingController();
  final representativeNameController = TextEditingController();
  final contractorPhoneController = TextEditingController();
  final contractorWhatsAppController = TextEditingController();
  final contractorEmailController = TextEditingController();

  final contractorPhoneCountryCode = '+965'.obs;
  final contractorWhatsAppCountryCode = '+965'.obs;

  // Details of Contract
  final contractNameController = TextEditingController();
  final contractDateController = TextEditingController();
  final contractAmountController = TextEditingController();

  // Details of Payments
  final numberOfPaymentsController = TextEditingController();
  final paymentMethodController = TextEditingController();

  // Payment details list
  final paymentDetailsList = <PaymentDetailsData>[].obs;

  // Achievements Details
  final achievementsNotificationController = TextEditingController();

  // Achievement phases list
  final achievementPhasesList = <AchievementPhaseData>[].obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Get arguments from previous screen
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      bucketName = args['bucketName'] ?? '';
      bucketDescription = args['bucketDescription'] ?? '';
      categoryId = args['categoryId'] ?? '';
      categoryName = args['categoryName'] ?? '';
      subCategoryId = args['subCategoryId'] ?? '';
      subCategoryName = args['subCategoryName'] ?? '';

      print('📋 AboutContractFieldsController initialized');
      print('📋 Bucket Name: $bucketName');
      print('📋 Category: $categoryName');
      print('📋 SubCategory: $subCategoryName');
    }

    // Initialize with one payment detail
    addPaymentDetail();

    // Initialize with one achievement phase
    addAchievementPhase();
  }

  @override
  void onClose() {
    companyNameController.dispose();
    representativeNameController.dispose();
    contractorPhoneController.dispose();
    contractorWhatsAppController.dispose();
    contractorEmailController.dispose();
    contractNameController.dispose();
    contractDateController.dispose();
    contractAmountController.dispose();
    numberOfPaymentsController.dispose();
    paymentMethodController.dispose();
    achievementsNotificationController.dispose();

    // Dispose payment detail controllers
    for (var payment in paymentDetailsList) {
      payment.dispose();
    }

    // Dispose achievement phase controllers
    for (var phase in achievementPhasesList) {
      phase.dispose();
    }

    super.onClose();
  }

  void addPaymentDetail() {
    paymentDetailsList.add(PaymentDetailsData());
  }

  void removePaymentDetail(int index) {
    if (paymentDetailsList.length > 1) {
      paymentDetailsList[index].dispose();
      paymentDetailsList.removeAt(index);
    }
  }

  void addAchievementPhase() {
    achievementPhasesList.add(AchievementPhaseData());
  }

  void removeAchievementPhase(int index) {
    if (achievementPhasesList.length > 1) {
      achievementPhasesList[index].dispose();
      achievementPhasesList.removeAt(index);
    }
  }

  bool validateForm() {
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

  void onConfirmPressed() {
    if (!validateForm()) {
      return;
    }

    // Navigate to documents screen with all collected data
    Get.toNamed(
      '/contractDocumentsFieldsScreen',
      arguments: {
        // Previous screen data
        'bucketName': bucketName,
        'bucketDescription': bucketDescription,
        'categoryId': categoryId,
        'categoryName': categoryName,
        'subCategoryId': subCategoryId,
        'subCategoryName': subCategoryName,

        // Contractor details
        'companyName': companyNameController.text.trim(),
        'representativeCompanyName': representativeNameController.text.trim(),
        'contractorPhoneCountryCode': contractorPhoneCountryCode.value,
        'contractorPhoneNumber': contractorPhoneController.text.trim(),
        'contractorWhatsAppCountryCode': contractorWhatsAppCountryCode.value,
        'contractorWhatsAppNumber': contractorWhatsAppController.text.trim(),
        'contractorEmail': contractorEmailController.text.trim(),

        // Contract details
        'contractName': contractNameController.text.trim(),
        'contractDate': contractDateController.text.trim(),
        'contractAmount': double.tryParse(contractAmountController.text.trim()) ?? 0.0,

        // Payment details
        'numberOfPayments': paymentDetailsList.length,
        'paymentMethod': paymentMethodController.text.trim(),
        'paymentDetails': paymentDetailsList.map((p) => {
          'amount': double.tryParse(p.amountController.text.trim()) ?? 0.0,
          'dueDate': p.dueDateController.text.trim(),
          'notificationTiming': p.notificationController.text.trim(),
        }).toList(),

        // Achievement details
        'achievementsGetNotified': achievementsNotificationController.text.trim(),
        'achievementDetails': achievementPhasesList.map((a) => {
          'dueDate': a.dueDateController.text.trim(),
          'notificationTiming': a.notificationController.text.trim(),
          'percentage': int.tryParse(a.percentageController.text.trim()) ?? 0,
        }).toList(),
      },
    );
  }
}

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
