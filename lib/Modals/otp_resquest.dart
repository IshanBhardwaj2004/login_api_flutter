class CreateOtpRequestModel {
  final String countryCode;
  final String mobile;
  final String type;
  final String? name;

  CreateOtpRequestModel({
    required this.countryCode,
    required this.mobile,
    required this.type,
    this.name,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'countryCode': countryCode,
      'mobile': mobile,
      'type': type,
    };

    // name key will be added only for signup
    if (name != null && name!.trim().isNotEmpty) {
      data['name'] = name!.trim();
    }

    return data;
  }
}