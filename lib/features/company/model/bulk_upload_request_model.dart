// To parse this JSON data, do
//
//     final bulkUploadRequest = bulkUploadRequestFromJson(jsonString);

import 'dart:convert';

List<BulkUploadRequest> bulkUploadRequestFromJson(String str) => List<BulkUploadRequest>.from(json.decode(str).map((x) => BulkUploadRequest.fromJson(x)));

String bulkUploadRequestToJson(List<BulkUploadRequest> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class BulkUploadRequest {
  String companyId;
  String email;
  String fullName;
  String phone;
  String designation;
  String department;
  String profilePhotoUrl;
  String location;
  String managerEmail;
  String role;

  BulkUploadRequest({
    required this.email,
    required this.fullName,
    required this.phone,
    required this.designation,
    required this.department,
    required this.profilePhotoUrl,
    required this.location,
    required this.managerEmail,
    required this.role,
    required this.companyId,
  });

  factory BulkUploadRequest.fromJson(Map<String, dynamic> json) => BulkUploadRequest(
    email: json["email"],
    companyId: json["comapnyId"],
    fullName: json["fullName"],
    phone: json["phone"],
    designation: json["designation"],
    department: json["department"],
    profilePhotoUrl: json["profilePhotoUrl"],
    location: json["location"],
    managerEmail: json["managerEmail"],
    role: json["role"],
  );

  Map<String, dynamic> toJson() => {
    "email": email,
    "fullName": fullName,
    "phone": phone,
    "designation": designation,
    "department": department,
    "profilePhotoUrl": profilePhotoUrl,
    "location": location,
    "managerEmail": managerEmail,
    "role": role,
  };
}
