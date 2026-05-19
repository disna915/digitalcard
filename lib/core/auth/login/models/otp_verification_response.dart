

import 'dart:convert';

OtpVerificationResponse otpVerificationResponseFromJson(String str) => OtpVerificationResponse.fromJson(json.decode(str));

String otpVerificationResponseToJson(OtpVerificationResponse data) => json.encode(data.toJson());

class OtpVerificationResponse {
  bool success;
  String message;
  Result result;

  OtpVerificationResponse({
    required this.success,
    required this.message,
    required this.result,
  });

  factory OtpVerificationResponse.fromJson(Map<String, dynamic> json) => OtpVerificationResponse(
    success: json["success"],
    message: json["message"],
    result: Result.fromJson(json["result"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "result": result.toJson(),
  };
}

class Result {
  String userId;
  dynamic adminId;
  String companyId;
  int role;
  String fullName;
  String email;
  String userName;
  String accessToken;
  String refreshToken;

  Result({
    required this.userId,
    required this.adminId,
    required this.companyId,
    required this.role,
    required this.fullName,
    required this.email,
    required this.userName,
    required this.accessToken,
    required this.refreshToken,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    userId: json["userId"],
    adminId: json["adminId"],
    companyId: json["companyId"],
    role: json["role"],
    fullName: json["fullName"],
    email: json["email"],
    userName: json["userName"],
    accessToken: json["accessToken"],
    refreshToken: json["refreshToken"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "adminId": adminId,
    "companyId": companyId,
    "role": role,
    "fullName": fullName,
    "email": email,
    "userName": userName,
    "accessToken": accessToken,
    "refreshToken": refreshToken,
  };
}
