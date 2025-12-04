class LoginResponse {
  final String accessToken;
  final String refreshToken;
  final UserData user;

  LoginResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json['access_token'] ?? '',
      refreshToken: json['refresh_token'] ?? '',
      user: UserData.fromJson(json['user'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'user': user.toJson(),
    };
  }
}

class UserData {
  final String? id;
  final String? fullName;
  final String? email;
  final PhoneData? phone;
  final String? avatar;
  final RoleData? role;
  final String? jobTitle;
  final bool? isActive;
  final bool? isVerified;
  final bool? isDeleted;
  final CommercialInformation? commercialInformation;
  final String? createdAt;
  final String? updatedAt;

  UserData({
    this.id,
    this.fullName,
    this.email,
    this.phone,
    this.avatar,
    this.role,
    this.jobTitle,
    this.isActive,
    this.isVerified,
    this.isDeleted,
    this.commercialInformation,
    this.createdAt,
    this.updatedAt,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['_id'],
      fullName: json['fullName'],
      email: json['email'],
      phone: json['phone'] != null ? PhoneData.fromJson(json['phone']) : null,
      avatar: json['avatar'],
      role: json['role'] != null ? RoleData.fromJson(json['role']) : null,
      jobTitle: json['jobTitle'],
      isActive: json['isActive'],
      isVerified: json['isVerified'],
      isDeleted: json['isDeleted'],
      commercialInformation: json['commercialInformation'] != null
          ? CommercialInformation.fromJson(json['commercialInformation'])
          : null,
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone?.toJson(),
      'avatar': avatar,
      'role': role?.toJson(),
      'jobTitle': jobTitle,
      'isActive': isActive,
      'isVerified': isVerified,
      'isDeleted': isDeleted,
      'commercialInformation': commercialInformation?.toJson(),
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class PhoneData {
  final String? countryCode;
  final String? number;

  PhoneData({this.countryCode, this.number});

  factory PhoneData.fromJson(Map<String, dynamic> json) {
    return PhoneData(
      countryCode: json['country_code'],
      number: json['number'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country_code': countryCode,
      'number': number,
    };
  }

  String get fullNumber => '${countryCode ?? ''}${number ?? ''}';
}

class RoleData {
  final String? id;
  final String? name;

  RoleData({this.id, this.name});

  factory RoleData.fromJson(Map<String, dynamic> json) {
    return RoleData(
      id: json['_id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
    };
  }
}

class CommercialInformation {
  final String? commercialRegNum;
  final String? licenseNumber;
  final String? companyName;
  final String? companyAddress;
  final PhoneData? companyPhone;
  final PhoneData? companyWhatsapp;
  final String? companyActivity;
  final String? establishmentDate;
  final CompanyDocuments? companyDocuments;
  final bool? isTermsAccepted;

  CommercialInformation({
    this.commercialRegNum,
    this.licenseNumber,
    this.companyName,
    this.companyAddress,
    this.companyPhone,
    this.companyWhatsapp,
    this.companyActivity,
    this.establishmentDate,
    this.companyDocuments,
    this.isTermsAccepted,
  });

  factory CommercialInformation.fromJson(Map<String, dynamic> json) {
    return CommercialInformation(
      commercialRegNum: json['commercialRegNum'],
      licenseNumber: json['licenseNumber'],
      companyName: json['companyName'],
      companyAddress: json['companyAddress'],
      companyPhone: json['companyPhone'] != null
          ? PhoneData.fromJson(json['companyPhone'])
          : null,
      companyWhatsapp: json['companyWhatsapp'] != null
          ? PhoneData.fromJson(json['companyWhatsapp'])
          : null,
      companyActivity: json['companyActivity'],
      establishmentDate: json['establishmentDate'],
      companyDocuments: json['companyDocuments'] != null
          ? CompanyDocuments.fromJson(json['companyDocuments'])
          : null,
      isTermsAccepted: json['isTermsAccepted'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'commercialRegNum': commercialRegNum,
      'licenseNumber': licenseNumber,
      'companyName': companyName,
      'companyAddress': companyAddress,
      'companyPhone': companyPhone?.toJson(),
      'companyWhatsapp': companyWhatsapp?.toJson(),
      'companyActivity': companyActivity,
      'establishmentDate': establishmentDate,
      'companyDocuments': companyDocuments?.toJson(),
      'isTermsAccepted': isTermsAccepted,
    };
  }
}

class CompanyDocuments {
  final String? folderName;
  final List<DocumentData>? documentIds;

  CompanyDocuments({this.folderName, this.documentIds});

  factory CompanyDocuments.fromJson(Map<String, dynamic> json) {
    return CompanyDocuments(
      folderName: json['folderName'],
      documentIds: json['documentIds'] != null
          ? (json['documentIds'] as List)
              .map((doc) => DocumentData.fromJson(doc))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'folderName': folderName,
      'documentIds': documentIds?.map((doc) => doc.toJson()).toList(),
    };
  }
}

class DocumentData {
  final String? id;
  final String? name;
  final String? url;
  final String? mimeType;
  final double? sizeMB;
  final bool? isPrimary;
  final bool? ocrRequested;
  final String? createdAt;
  final String? updatedAt;

  DocumentData({
    this.id,
    this.name,
    this.url,
    this.mimeType,
    this.sizeMB,
    this.isPrimary,
    this.ocrRequested,
    this.createdAt,
    this.updatedAt,
  });

  factory DocumentData.fromJson(Map<String, dynamic> json) {
    return DocumentData(
      id: json['_id'],
      name: json['name'],
      url: json['url'],
      mimeType: json['mimeType'],
      sizeMB: json['sizeMB']?.toDouble(),
      isPrimary: json['isPrimary'],
      ocrRequested: json['ocrRequested'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'url': url,
      'mimeType': mimeType,
      'sizeMB': sizeMB,
      'isPrimary': isPrimary,
      'ocrRequested': ocrRequested,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
