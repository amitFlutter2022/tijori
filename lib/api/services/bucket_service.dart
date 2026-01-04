import 'package:dio/dio.dart';
import '../models/api_response.dart';
import 'base_api_service.dart';

class BucketService extends BaseApiService {
  /// Creates a contract bucket with all required information
  Future<ApiResponse<dynamic>> createContractBucket({
    required String name,
    required String description,
    required String categoryId,
    required String subCategoryId,
    bool isScanOcr = false,
    // About Contract - Details of Contractor
    required String companyName,
    required String representativeCompanyName,
    required String contractorPhoneCountryCode,
    required String contractorPhoneNumber,
    required String contractorWhatsAppCountryCode,
    required String contractorWhatsAppNumber,
    required String contractorEmail,
    // About Contract - Details of Contract
    required String contractName,
    required String contractDate,
    required double contractAmount,
    // About Contract - Details of Payments
    required int numberOfPayments,
    required String paymentMethod,
    required List<PaymentDetail> paymentDetails,
    // About Contract - Achievements Details
    required String achievementsGetNotified,
    required List<AchievementDetail> achievementDetails,
    // About Document
    required String documentsRemarks,
    required List<DocumentInformation> documentsInformation,
  }) async {
    print('📦 BucketService: Creating contract bucket "$name"');

    try {
      // Build form data map
      final Map<String, dynamic> formDataMap = {
        'name': name,
        'description': description,
        'categoryId': categoryId,
        'subCategoryId': subCategoryId,
        'isScanOcr': isScanOcr.toString(),

        // About Contract - Details of Contractor
        'contractInformation[aboutContract][detailsOfContractor][nameOfTheCompany]': companyName,
        'contractInformation[aboutContract][detailsOfContractor][representativeCompanyName]': representativeCompanyName,
        'contractInformation[aboutContract][detailsOfContractor][phoneNumber][country_code]': contractorPhoneCountryCode,
        'contractInformation[aboutContract][detailsOfContractor][phoneNumber][number]': contractorPhoneNumber,
        'contractInformation[aboutContract][detailsOfContractor][whatsAppNumber][country_code]': contractorWhatsAppCountryCode,
        'contractInformation[aboutContract][detailsOfContractor][whatsAppNumber][number]': contractorWhatsAppNumber,
        'contractInformation[aboutContract][detailsOfContractor][email]': contractorEmail,

        // About Contract - Details of Contract
        'contractInformation[aboutContract][detailsOfContract][nameOfTheContract]': contractName,
        'contractInformation[aboutContract][detailsOfContract][dateOfTheContract]': contractDate,
        'contractInformation[aboutContract][detailsOfContract][amountOfTheContract]': contractAmount.toString(),

        // About Contract - Details of Payments
        'contractInformation[aboutContract][detailsOfPayments][numberOfPayments]': numberOfPayments.toString(),
        'contractInformation[aboutContract][detailsOfPayments][methodOfThePayment]': paymentMethod,

        // About Contract - Achievements Details
        'contractInformation[aboutContract][achievementsDetails][getNotified]': achievementsGetNotified,

        // About Document
        'contractInformation[aboutDocument][remarks]': documentsRemarks,
      };

      // Add payment details
      for (int i = 0; i < paymentDetails.length; i++) {
        final payment = paymentDetails[i];
        formDataMap['contractInformation[aboutContract][detailsOfPayments][details][$i][amountOfThePayment]'] = payment.amount.toString();
        formDataMap['contractInformation[aboutContract][detailsOfPayments][details][$i][dueDateOfPayment]'] = payment.dueDate;
        formDataMap['contractInformation[aboutContract][detailsOfPayments][details][$i][detailsOfPaymentsNotified]'] = payment.notificationTiming;
      }

      // Add achievement details (land topography)
      for (int i = 0; i < achievementDetails.length; i++) {
        final achievement = achievementDetails[i];
        formDataMap['contractInformation[aboutContract][achievementsDetails][landTopography][$i][dueDateOfPayment]'] = achievement.dueDate;
        formDataMap['contractInformation[aboutContract][achievementsDetails][landTopography][$i][landTopographyNotified]'] = achievement.notificationTiming;
        formDataMap['contractInformation[aboutContract][achievementsDetails][landTopography][$i][percentageOfAchievment]'] = achievement.percentage.toString();
      }

      // Add document information
      for (int i = 0; i < documentsInformation.length; i++) {
        final doc = documentsInformation[i];
        formDataMap['contractInformation[aboutDocument][documentsInformation][$i][typeOfDocument]'] = doc.type;
        formDataMap['contractInformation[aboutDocument][documentsInformation][$i][startDate]'] = doc.startDate;
        formDataMap['contractInformation[aboutDocument][documentsInformation][$i][endDate]'] = doc.endDate;
        formDataMap['contractInformation[aboutDocument][documentsInformation][$i][extensionDate]'] = doc.extensionDate;
      }

      // Create FormData
      final formData = FormData.fromMap(formDataMap);

      print('📦 Sending contract bucket creation request');
      print('📦 Total fields: ${formDataMap.length}');

      final response = await handleApiCall<Map<String, dynamic>>(
        () => upload('/buckets/create-bucket/contract', formData),
        fromJson: null,
      );

      print('📦 Contract bucket creation success: ${response.success}');
      print('📦 Response message: ${response.message}');

      return response;
    } catch (e) {
      print('❌ Error in createContractBucket: $e');
      return ApiResponse.error(
        message: 'Failed to create contract bucket: $e',
        statusCode: 0,
      );
    }
  }
}

/// Payment detail model for contract bucket
class PaymentDetail {
  final double amount;
  final String dueDate;
  final String notificationTiming;

  PaymentDetail({
    required this.amount,
    required this.dueDate,
    required this.notificationTiming,
  });
}

/// Achievement detail model for contract bucket
class AchievementDetail {
  final String dueDate;
  final String notificationTiming;
  final int percentage;

  AchievementDetail({
    required this.dueDate,
    required this.notificationTiming,
    required this.percentage,
  });
}

/// Document information model for contract bucket
class DocumentInformation {
  final String type;
  final String startDate;
  final String endDate;
  final String extensionDate;

  DocumentInformation({
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.extensionDate,
  });
}
