import 'dart:convert';

CollectOcrResponseModel collectOcrResponseModelFromJson(String str) =>
    CollectOcrResponseModel.fromJson(json.decode(str));

class CollectOcrResponseModel {
  final String? fullName;
  final String? phone;
  final String? email;
  final String? company;
  final String? designation;
  final String? rawText;

  CollectOcrResponseModel({
    this.fullName,
    this.phone,
    this.email,
    this.company,
    this.designation,
    this.rawText,
  });

  factory CollectOcrResponseModel.fromJson(Map<String, dynamic> json) {
    return CollectOcrResponseModel(
      fullName: json['fullName'],
      phone: json['phone'],
      email: json['email'],
      company: json['company'],
      designation: json['designation'],
      rawText: json['rawText'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phone': phone,
      'email': email,
      'company': company,
      'designation': designation,
      'rawText': rawText,
    };
  }
}
