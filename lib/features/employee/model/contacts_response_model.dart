// To parse this JSON data, do
//
//     final contactsResponseModel = contactsResponseModelFromJson(jsonString);

import 'dart:convert';

List<ContactsResponseModel> contactsResponseModelFromJson(String str) => List<ContactsResponseModel>.from(json.decode(str).map((x) => ContactsResponseModel.fromJson(x)));

String contactsResponseModelToJson(List<ContactsResponseModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ContactsResponseModel {
  String contactId;
  String fullName;
  String email;
  String phone;
  String company;
  String designation;
  String notes;
  String source;
  DateTime createdAt;

  ContactsResponseModel({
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

  factory ContactsResponseModel.fromJson(Map<String, dynamic> json) => ContactsResponseModel(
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
