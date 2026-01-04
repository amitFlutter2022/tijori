import 'bucket_service.dart';

/// Example usage of BucketService to create a contract bucket
/// This shows how to use the exact data you provided
Future<void> createContractBucketExample() async {
  final bucketService = BucketService();

  // Define payment details
  final paymentDetails = [
    PaymentDetail(
      amount: 12500,
      dueDate: '2025-02-02',
      notificationTiming: '1 day before',
    ),
    PaymentDetail(
      amount: 12500,
      dueDate: '2025-04-04',
      notificationTiming: '1 day before',
    ),
    PaymentDetail(
      amount: 12500,
      dueDate: '2025-06-06',
      notificationTiming: '1 day before',
    ),
    PaymentDetail(
      amount: 12500,
      dueDate: '2025-08-08',
      notificationTiming: '1 day before',
    ),
  ];

  // Define achievement details (land topography)
  final achievementDetails = [
    AchievementDetail(
      dueDate: '2025-03-15',
      notificationTiming: '1 week before',
      percentage: 25,
    ),
    AchievementDetail(
      dueDate: '2025-05-15',
      notificationTiming: '1 week before',
      percentage: 50,
    ),
    AchievementDetail(
      dueDate: '2025-07-15',
      notificationTiming: '1 week before',
      percentage: 75,
    ),
    AchievementDetail(
      dueDate: '2025-09-15',
      notificationTiming: '1 week before',
      percentage: 100,
    ),
  ];

  // Define document information
  final documentsInformation = [
    DocumentInformation(
      type: 'Main Contract',
      startDate: '2025-01-15',
      endDate: '2025-09-15',
      extensionDate: '2025-09-15',
    ),
    DocumentInformation(
      type: 'Specifications',
      startDate: '2025-01-15',
      endDate: '2025-09-15',
      extensionDate: '2025-09-15',
    ),
  ];

  // Create the contract bucket
  final response = await bucketService.createContractBucket(
    name: 'Construction Villa Hazmi123345',
    description: 'Villa construction project',
    categoryId: '6933f9edf1097b4182c3aeaa',
    subCategoryId: '6933f9eef1097b4182c3aed8',
    isScanOcr: false,

    // Contractor details
    companyName: 'ABC Construction Co.',
    representativeCompanyName: 'Ahmed Al-Rashid',
    contractorPhoneCountryCode: '+965',
    contractorPhoneNumber: '12345678',
    contractorWhatsAppCountryCode: '+965',
    contractorWhatsAppNumber: '1234567889',
    contractorEmail: 'info@abcconstruction.com',

    // Contract details
    contractName: 'Villa Construction Contract',
    contractDate: '2025-01-15',
    contractAmount: 50000,

    // Payment details
    numberOfPayments: 4,
    paymentMethod: 'Bank Transfer',
    paymentDetails: paymentDetails,

    // Achievement details
    achievementsGetNotified: 'Weekly',
    achievementDetails: achievementDetails,

    // Document details
    documentsRemarks: 'Main contract document and supporting papers',
    documentsInformation: documentsInformation,
  );

  if (response.success) {
    print('✅ Contract bucket created successfully!');
    print('Message: ${response.message}');
    print('Data: ${response.data}');
  } else {
    print('❌ Failed to create contract bucket');
    print('Error: ${response.message}');
  }
}
