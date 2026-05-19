// To parse this JSON data, do
//
//     final getTemplateResponseModel = getTemplateResponseModelFromJson(jsonString);

import 'dart:convert';

GetTemplateResponseModel getTemplateResponseModelFromJson(String str) => GetTemplateResponseModel.fromJson(json.decode(str));

String getTemplateResponseModelToJson(GetTemplateResponseModel data) => json.encode(data.toJson());

class GetTemplateResponseModel {
  bool success;
  String message;
  Result result;

  GetTemplateResponseModel({
    required this.success,
    required this.message,
    required this.result,
  });

  factory GetTemplateResponseModel.fromJson(Map<String, dynamic> json) => GetTemplateResponseModel(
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
  String accentColor;
  String fontFamily;
  String layoutType;
  bool showProfileImage;

  Result({
    required this.templateId,
    required this.backgroundColor,
    required this.textColor,
    required this.accentColor,
    required this.fontFamily,
    required this.layoutType,
    required this.showProfileImage,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    templateId: json["templateId"],
    backgroundColor: json["backgroundColor"],
    textColor: json["textColor"],
    accentColor: json["accentColor"],
    fontFamily: json["fontFamily"],
    layoutType: json["layoutType"],
    showProfileImage: json["showProfileImage"],
  );

  Map<String, dynamic> toJson() => {
    "templateId": templateId,
    "backgroundColor": backgroundColor,
    "textColor": textColor,
    "accentColor": accentColor,
    "fontFamily": fontFamily,
    "layoutType": layoutType,
    "showProfileImage": showProfileImage,
  };
}
