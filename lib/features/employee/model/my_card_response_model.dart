// To parse this JSON data, do
//
//     final myCardResponseModel = myCardResponseModelFromJson(jsonString);

import 'dart:convert';

MyCardResponseModel myCardResponseModelFromJson(String str) => MyCardResponseModel.fromJson(json.decode(str));

String myCardResponseModelToJson(MyCardResponseModel data) => json.encode(data.toJson());

class MyCardResponseModel {
  String userId;
  String companyId;
  String fullName;
  String companyName;
  String designation;
  String email;
  String phone;
  String profilePhotoUrl;
  String backgroundColor;
  String textColor;
  String cardColor;
  String fontFamily;
  String fontSize;
  String borderRadius;
  bool showPhone;
  bool showEmail;
  bool showProfileImage;
  bool showDesignation;
  String publicUrl;
  String qrBase64Png;

  MyCardResponseModel({
    required this.userId,
    required this.companyId,
    required this.fullName,
    required this.companyName,
    required this.designation,
    required this.email,
    required this.phone,
    required this.profilePhotoUrl,
    required this.backgroundColor,
    required this.textColor,
    required this.cardColor,
    required this.fontFamily,
    required this.fontSize,
    required this.borderRadius,
    required this.showPhone,
    required this.showEmail,
    required this.showProfileImage,
    required this.showDesignation,
    required this.publicUrl,
    required this.qrBase64Png,
  });

  factory MyCardResponseModel.fromJson(Map<String, dynamic> json) => MyCardResponseModel(
    userId: json["userId"],
    companyId: json["companyId"],
    fullName: json["fullName"],
    companyName: json["companyName"],
    designation: json["designation"],
    email: json["email"],
    phone: json["phone"],
    profilePhotoUrl: json["profilePhotoUrl"],
    backgroundColor: json["backgroundColor"],
    textColor: json["textColor"],
    cardColor: json["cardColor"],
    fontFamily: json["fontFamily"],
    fontSize: json["fontSize"],
    borderRadius: json["borderRadius"],
    showPhone: json["showPhone"],
    showEmail: json["showEmail"],
    showProfileImage: json["showProfileImage"],
    showDesignation: json["showDesignation"],
    publicUrl: json["publicUrl"],
    qrBase64Png: json["qrBase64Png"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "companyId": companyId,
    "fullName": fullName,
    "companyName": companyName,
    "designation": designation,
    "email": email,
    "phone": phone,
    "profilePhotoUrl": profilePhotoUrl,
    "backgroundColor": backgroundColor,
    "textColor": textColor,
    "cardColor": cardColor,
    "fontFamily": fontFamily,
    "fontSize": fontSize,
    "borderRadius": borderRadius,
    "showPhone": showPhone,
    "showEmail": showEmail,
    "showProfileImage": showProfileImage,
    "showDesignation": showDesignation,
    "publicUrl": publicUrl,
    "qrBase64Png": qrBase64Png,
  };
}
