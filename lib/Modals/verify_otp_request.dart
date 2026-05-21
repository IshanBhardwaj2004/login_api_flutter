class VerifyOtpRequestModel {
  final String countryCode;
  final String mobile;
  final String otp;
  final String type;

  VerifyOtpRequestModel({
    required this.countryCode,
    required this.mobile,
    required this.otp,
    required this.type,
  });

  Map<String, dynamic> toJson() {
    return {
      'countryCode': countryCode,
      'mobile': mobile,
      'otp': otp,
      'type': type,
    };
  }
}