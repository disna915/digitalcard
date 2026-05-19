// To parse this JSON data, do
//
//     final templateResponse = templateResponseFromJson(jsonString);

import 'dart:convert';

TemplateResponse templateResponseFromJson(String str) => TemplateResponse.fromJson(json.decode(str));

String templateResponseToJson(TemplateResponse data) => json.encode(data.toJson());

class TemplateResponse {
  bool success;
  String message;
  Result result;

  TemplateResponse({
    required this.success,
    required this.message,
    required this.result,
  });

  factory TemplateResponse.fromJson(Map<String, dynamic> json) => TemplateResponse(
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
  String templateId;
  String backgroundColor;
  String textColor;
  String cardColor;
  String fontFamily;
  String fontSize;
  String borderRadius;
  bool showProfileImage;

  Result({
    required this.templateId,
    required this.backgroundColor,
    required this.textColor,
    required this.cardColor,
    required this.fontFamily,
    required this.fontSize,
    required this.borderRadius,
    required this.showProfileImage,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    templateId: json["templateId"],
    backgroundColor: json["backgroundColor"],
    textColor: json["textColor"],
    cardColor: json["cardColor"],
    fontFamily: json["fontFamily"],
    fontSize: json["fontSize"],
    borderRadius: json["borderRadius"],
    showProfileImage: json["showProfileImage"],
  );

  Map<String, dynamic> toJson() => {
    "templateId": templateId,
    "backgroundColor": backgroundColor,
    "textColor": textColor,
    "cardColor": cardColor,
    "fontFamily": fontFamily,
    "fontSize":fontSize,
    "borderRadius": borderRadius,
    "showProfileImage": showProfileImage,
  };
}