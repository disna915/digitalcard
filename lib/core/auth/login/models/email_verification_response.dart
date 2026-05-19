// To parse this JSON data, do
//
//     final emailVerificationResponse = emailVerificationResponseFromJson(jsonString);

import 'dart:convert';

EmailVerificationResponse emailVerificationResponseFromJson(String str) => EmailVerificationResponse.fromJson(json.decode(str));

String emailVerificationResponseToJson(EmailVerificationResponse data) => json.encode(data.toJson());

class EmailVerificationResponse {
  bool success;
  String message;
  bool result;

  EmailVerificationResponse({
    required this.success,
    required this.message,
    required this.result,
  });

  factory EmailVerificationResponse.fromJson(Map<String, dynamic> json) => EmailVerificationResponse(
    success: json["success"],
    message: json["message"],
    result: json["result"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "result": result,
  };
}
