// To parse this JSON data, do
//
//     final templateRequest = templateRequestFromJson(jsonString);

import 'dart:convert';

TemplateRequest templateRequestFromJson(String str) => TemplateRequest.fromJson(json.decode(str));

String templateRequestToJson(TemplateRequest data) => json.encode(data.toJson());

class TemplateRequest {
  String backgroundColor;
  String textColor;
  String cardColor;
  String fontFamily;
  String fontSize;
  String borderRadius;
  bool showProfileImage;

  TemplateRequest({
    required this.backgroundColor,
    required this.textColor,
    required this.cardColor,
    required this.fontFamily,
    required this.fontSize,
    required this.borderRadius,
    required this.showProfileImage,
  });

  factory TemplateRequest.fromJson(Map<String, dynamic> json) => TemplateRequest(
    backgroundColor: json["backgroundColor"],
    textColor: json["textColor"],
    cardColor: json["cardColor"],
    fontFamily: json["fontFamily"],
    fontSize: json["fontSize"],
    borderRadius: json["borderRadius"],
    showProfileImage: json["showProfileImage"],
  );

  Map<String, dynamic> toJson() => {
    "backgroundColor": backgroundColor,
    "textColor": textColor,
    "cardColor": cardColor,
    "fontFamily": fontFamily,
    "fontSize": fontSize,
    "borderRadius": borderRadius,
    "showProfileImage": showProfileImage,
  };
}
