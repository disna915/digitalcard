// To parse this JSON data, do
//
//     final sendMailResponseModel = sendMailResponseModelFromJson(jsonString);

import 'dart:convert';

SendMailResponseModel sendMailResponseModelFromJson(String str) => SendMailResponseModel.fromJson(json.decode(str));

String sendMailResponseModelToJson(SendMailResponseModel data) => json.encode(data.toJson());

class SendMailResponseModel {
  bool success;
  String message;
  int result;

  SendMailResponseModel({
    required this.success,
    required this.message,
    required this.result,
  });

  factory SendMailResponseModel.fromJson(Map<String, dynamic> json) => SendMailResponseModel(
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
