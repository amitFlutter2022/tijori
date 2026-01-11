import 'dart:io';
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
    File? uploadedFile,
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
      // Build form data map (only include non-empty values)
      final Map<String, dynamic> formDataMap = {};

      // Helper function to add non-empty values
      void addIfNotEmpty(String key, String value) {
        if (value.trim().isNotEmpty) {
          formDataMap[key] = value;
        }
      }

      // Add required fields
      addIfNotEmpty('name', name);
      addIfNotEmpty('description', description);
      addIfNotEmpty('categoryId', categoryId);
      addIfNotEmpty('subCategoryId', subCategoryId);
      formDataMap['isScanOcr'] = isScanOcr.toString();

      // About Contract - Details of Contractor
      addIfNotEmpty('contractInformation[aboutContract][detailsOfContractor][nameOfTheCompany]', companyName);
      addIfNotEmpty('contractInformation[aboutContract][detailsOfContractor][representativeCompanyName]', representativeCompanyName);
      addIfNotEmpty('contractInformation[aboutContract][detailsOfContractor][phoneNumber][country_code]', contractorPhoneCountryCode);
      addIfNotEmpty('contractInformation[aboutContract][detailsOfContractor][phoneNumber][number]', contractorPhoneNumber);
      addIfNotEmpty('contractInformation[aboutContract][detailsOfContractor][whatsAppNumber][country_code]', contractorWhatsAppCountryCode);
      addIfNotEmpty('contractInformation[aboutContract][detailsOfContractor][whatsAppNumber][number]', contractorWhatsAppNumber);
      addIfNotEmpty('contractInformation[aboutContract][detailsOfContractor][email]', contractorEmail);

      // About Contract - Details of Contract
      addIfNotEmpty('contractInformation[aboutContract][detailsOfContract][nameOfTheContract]', contractName);
      addIfNotEmpty('contractInformation[aboutContract][detailsOfContract][dateOfTheContract]', contractDate);
      if (contractAmount > 0) {
        formDataMap['contractInformation[aboutContract][detailsOfContract][amountOfTheContract]'] = contractAmount.toString();
      }

      // About Contract - Details of Payments
      if (numberOfPayments > 0) {
        formDataMap['contractInformation[aboutContract][detailsOfPayments][numberOfPayments]'] = numberOfPayments.toString();
      }
      addIfNotEmpty('contractInformation[aboutContract][detailsOfPayments][methodOfThePayment]', paymentMethod);

      // About Contract - Achievements Details
      addIfNotEmpty('contractInformation[aboutContract][achievementsDetails][getNotified]', achievementsGetNotified);

      // About Document
      addIfNotEmpty('contractInformation[aboutDocument][remarks]', documentsRemarks);

      // Add payment details
      for (int i = 0; i < paymentDetails.length; i++) {
        final payment = paymentDetails[i];
        if (payment.amount > 0) {
          formDataMap['contractInformation[aboutContract][detailsOfPayments][details][$i][amountOfThePayment]'] = payment.amount.toString();
        }
        addIfNotEmpty('contractInformation[aboutContract][detailsOfPayments][details][$i][dueDateOfPayment]', payment.dueDate);
        addIfNotEmpty('contractInformation[aboutContract][detailsOfPayments][details][$i][detailsOfPaymentsNotified]', payment.notificationTiming);
      }

      // Add achievement details (land topography)
      for (int i = 0; i < achievementDetails.length; i++) {
        final achievement = achievementDetails[i];
        addIfNotEmpty('contractInformation[aboutContract][achievementsDetails][landTopography][$i][dueDateOfPayment]', achievement.dueDate);
        addIfNotEmpty('contractInformation[aboutContract][achievementsDetails][landTopography][$i][landTopographyNotified]', achievement.notificationTiming);
        if (achievement.percentage >= 0) {
          formDataMap['contractInformation[aboutContract][achievementsDetails][landTopography][$i][percentageOfAchievment]'] = achievement.percentage.toString();
        }
      }

      // Add document information
      for (int i = 0; i < documentsInformation.length; i++) {
        final doc = documentsInformation[i];
        addIfNotEmpty('contractInformation[aboutDocument][documentsInformation][$i][typeOfDocument]', doc.type);
        addIfNotEmpty('contractInformation[aboutDocument][documentsInformation][$i][startDate]', doc.startDate);
        addIfNotEmpty('contractInformation[aboutDocument][documentsInformation][$i][endDate]', doc.endDate);
        addIfNotEmpty('contractInformation[aboutDocument][documentsInformation][$i][extensionDate]', doc.extensionDate);
      }

      // Create FormData
      final formData = FormData.fromMap(formDataMap);

      // Add uploaded file from AddBucketScreen if available
      if (uploadedFile != null) {
        final fileName = uploadedFile.path.split('/').last;
        formData.files.add(MapEntry(
          'initialDocument',
          await MultipartFile.fromFile(uploadedFile.path, filename: fileName),
        ));
        print('📄 Added uploaded file: $fileName');
      }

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

  /// Creates a warranty bucket with all required information
  Future<ApiResponse<dynamic>> createWarrantyBucket({
    required String name,
    required String description,
    required String categoryId,
    required String subCategoryId,
    bool isScanOcr = false,
    File? uploadedFile,
    // About Warranty - Details of Warranty
    required String nameOfBrand,
    required double price,
    required String serialNumber,
    required String sellerName,
    required String sellerPhoneCountryCode,
    required String sellerPhoneNumber,
    required String startDateOfWarranty,
    required String expiryDateOfWarranty,
    required String purchaseLocation,
    required String countryOfManufacture,
    required String storeLocationLink,
    required bool remindForExpiry,
    required String reminderTimeframe,
    // About Warranty - Warranty Covering
    required List<WarrantyCoveringArea> coveringAreas,
  }) async {
    print('📦 BucketService: Creating warranty bucket "$name"');

    try {
      // Build form data map (only include non-empty values)
      final Map<String, dynamic> formDataMap = {};

      // Helper function to add non-empty values
      void addIfNotEmpty(String key, String value) {
        if (value.trim().isNotEmpty) {
          formDataMap[key] = value;
        }
      }

      // Add required fields
      addIfNotEmpty('name', name);
      addIfNotEmpty('description', description);
      addIfNotEmpty('categoryId', categoryId);
      addIfNotEmpty('subCategoryId', subCategoryId);
      formDataMap['isScanOcr'] = isScanOcr.toString();

      // About Warranty - Details of Warranty
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][nameOfBrand]', nameOfBrand);
      if (price > 0) {
        formDataMap['warrantyInformation[aboutWarranty][detailsOfWarranty][price]'] = price.toString();
      }
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][serialNumber]', serialNumber);
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][sellerName]', sellerName);
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][sellerPhoneNumber][countryCode]', sellerPhoneCountryCode);
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][sellerPhoneNumber][number]', sellerPhoneNumber);
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][startDateOfWarranty]', startDateOfWarranty);
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][expiryDateOfWarranty]', expiryDateOfWarranty);
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][purchaseLocation]', purchaseLocation);
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][countryOfManufacture]', countryOfManufacture);
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][storeLocationLink]', storeLocationLink);
      formDataMap['warrantyInformation[aboutWarranty][detailsOfWarranty][remindForExpiry]'] = remindForExpiry.toString();
      addIfNotEmpty('warrantyInformation[aboutWarranty][detailsOfWarranty][reminderTimeframe]', reminderTimeframe);

      // About Warranty - Warranty Covering
      if (coveringAreas.isNotEmpty) {
        formDataMap['warrantyInformation[aboutWarranty][warrantyCovering][numberOfCoveringAreas]'] = coveringAreas.length.toString();

        for (int i = 0; i < coveringAreas.length; i++) {
          addIfNotEmpty('warrantyInformation[aboutWarranty][warrantyCovering][coveringAreas][$i]', coveringAreas[i].area);
        }
      }

      // Create FormData
      final formData = FormData.fromMap(formDataMap);

      // Add uploaded file from AddBucketScreen if available
      if (uploadedFile != null) {
        final fileName = uploadedFile.path.split('/').last;
        formData.files.add(MapEntry(
          'initialDocument',
          await MultipartFile.fromFile(uploadedFile.path, filename: fileName),
        ));
        print('📄 Added uploaded file: $fileName');
      }

      print('📦 Sending warranty bucket creation request');
      print('📦 Total fields: ${formDataMap.length}');

      final response = await handleApiCall<Map<String, dynamic>>(
        () => upload('/buckets/create-bucket/warranties', formData),
        fromJson: null,
      );

      print('📦 Warranty bucket creation success: ${response.success}');
      print('📦 Response message: ${response.message}');

      return response;
    } catch (e) {
      print('❌ Error in createWarrantyBucket: $e');
      return ApiResponse.error(
        message: 'Failed to create warranty bucket: $e',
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

/// Warranty covering area model for warranty bucket
class WarrantyCoveringArea {
  final String area;

  WarrantyCoveringArea({
    required this.area,
  });
}
