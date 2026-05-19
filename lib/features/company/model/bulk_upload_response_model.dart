// To parse this JSON data, do
//
//     final bulkUploadResponse = bulkUploadResponseFromJson(jsonString);

import 'dart:convert';

BulkUploadResponse bulkUploadResponseFromJson(String str) => BulkUploadResponse.fromJson(json.decode(str));

String bulkUploadResponseToJson(BulkUploadResponse data) => json.encode(data.toJson());

class BulkUploadResponse {
  bool success;
  dynamic message;
  bool result;

  BulkUploadResponse({
    required this.success,
    required this.message,
    required this.result,
  });

  factory BulkUploadResponse.fromJson(Map<String, dynamic> json) => BulkUploadResponse(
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