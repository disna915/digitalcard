

import 'dart:convert';

FillAFormResponseModel fillAFormResponseModelFromJson(String str) => FillAFormResponseModel.fromJson(json.decode(str));

String fillAFormResponseModelToJson(FillAFormResponseModel data) => json.encode(data.toJson());

class FillAFormResponseModel {
  String contactId;
  String fullName;
  String email;
  String phone;
  String company;
  String designation;
  String notes;
  String source;
  DateTime createdAt;

  FillAFormResponseModel({
    required this.contactId,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.company,
    required this.designation,
    required this.notes,
    required this.source,
    required this.createdAt,
  });

  factory FillAFormResponseModel.fromJson(Map<String, dynamic> json) => FillAFormResponseModel(
    contactId: json["contactId"],
    fullName: json["fullName"],
    email: json["email"],
    phone: json["phone"],
    company: json["company"],
    designation: json["designation"],
    notes: json["notes"],
    source: json["source"],
    createdAt: DateTime.parse(json["createdAt"]),
  );

  Map<String, dynamic> toJson() => {
    "contactId": contactId,
    "fullName": fullName,
    "email": email,
    "phone": phone,
    "company": company,
    "designation": designation,
    "notes": notes,
    "source": source,
    "createdAt": createdAt.toIso8601String(),
  };
}
