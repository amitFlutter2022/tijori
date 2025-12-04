class RegisterRequest {
  final String fullName;
  final String email;
  final String password;
  final PhoneRequest phone;
  final bool isCommercial;

  RegisterRequest({
    required this.fullName,
    required this.email,
    required this.password,
    required this.phone,
    this.isCommercial = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'password': password,
      'phone': phone.toJson(),
      'isCommercial': isCommercial,
    };
  }
}

class PhoneRequest {
  final String countryCode;
  final String number;

  PhoneRequest({
    required this.countryCode,
    required this.number,
  });

  Map<String, dynamic> toJson() {
    return {
      'country_code': countryCode,
      'number': number,
    };
  }
}
