import 'package:digital_signature/features/company/model/get_template_reponse_model.dart';
import 'package:digital_signature/features/company/model/template_request_model.dart';
import 'package:digital_signature/features/company/repo/templates_repo.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../../utils/services/http_services/expections.dart';
class TemplateController extends GetxController{
  GetTemplateResponseModel? getTemplateResponseModel;
  @override
  void onInit() {
    super.onInit();
    getTemplates();
  }
  // Custom values
  String bgColor = "#F5F6FA";
  String cardColor = "#FFFFFF";
  String textColor = "#000000";
  String fontFamily = "Arial";
  double borderRadius = 20;
  double nameSize = 22;

  // Card content
  String name = "Full Name";
  String designation = "Designtion";
  String phone = "Mobile Number";
  String email = "email";

  String profileImage =
      "https://cdn-icons-png.flaticon.com/512/847/847969.png";
  addTemplates() async{
    EasyLoading.show();
    try {
      var response = await TemplateRepo.add_and_update_Template(
        model: TemplateRequest(
            backgroundColor: bgColor,
            textColor: textColor,
            cardColor: cardColor,
            fontFamily: fontFamily,
          borderRadius: borderRadius.toStringAsFixed(2),
          showProfileImage: true,
          fontSize: nameSize.toStringAsFixed(2),

        ),
      );
      print("response$response");
      Get.snackbar("Add Template Sucessfully", "");
      EasyLoading.dismiss();

    } on AppException catch (_) {
      Get.snackbar("not found", "");
      EasyLoading.dismiss();
    }
    EasyLoading.dismiss();
    // update();
  }

  Future<void> getTemplates() async {
    EasyLoading.show();
    try {
      getTemplateResponseModel = await  TemplateRepo.getTemplate();
      print("getTemplateResponseModel${getTemplateResponseModel!.toJson()}");
      update();
    } on AppException catch (_) {
      // handle error
    } finally {
      EasyLoading.dismiss();
    }
    update();
  }
}