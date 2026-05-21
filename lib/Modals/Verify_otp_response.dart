// File: lib/Modals/verify_otp_response.dart

class VerifyOtpResponseModel {
  String? apiId;
  String? message;
  int? status;
  VerifyData? data;

  // ---> THIS IS WHAT YOUR SERVICE.DART IS LOOKING FOR <---
  String? token;

  VerifyOtpResponseModel({
    this.apiId,
    this.message,
    this.status,
    this.data,
    this.token // <-- Added here too
  });

  VerifyOtpResponseModel.fromJson(Map<String, dynamic> json) {
    apiId = json['apiId'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? VerifyData.fromJson(json['data']) : null;
    // We do NOT map the token here because it comes from the Header, not the JSON body.
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['apiId'] = apiId;
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class VerifyData {
  String? message;
  VerifyResponse? response;

  VerifyData({this.message, this.response});

  VerifyData.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    response = json['response'] != null
        ? VerifyResponse.fromJson(json['response'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (this.response != null) {
      data['response'] = this.response!.toJson();
    }
    return data;
  }
}

class VerifyResponse {
  String? userId;
  String? name;
  String? countryCode;
  String? mobile;
  bool? isVerified;

  VerifyResponse({
    this.userId,
    this.name,
    this.countryCode,
    this.mobile,
    this.isVerified
  });

  VerifyResponse.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    name = json['name'];
    countryCode = json['countryCode'];
    mobile = json['mobile'];
    isVerified = json['isVerified'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['name'] = name;
    data['countryCode'] = countryCode;
    data['mobile'] = mobile;
    data['isVerified'] = isVerified;
    return data;
  }
}