import 'package:digital_signature/core/auth/login/repos/auth_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../../../../constants/app_strings.dart';
import '../../../../utils/auth_services.dart';
import '../../../../utils/services/local_storage/flutter_secure_storage.dart';

class AuthController extends GetxController{
  final emailController = TextEditingController();

  final List<TextEditingController> controllers =
  List.generate(4, (_) => TextEditingController());

  final List<FocusNode> focusNodes =
  List.generate(4, (_) => FocusNode());

  void onOtpChanged(BuildContext context, String value, int index) {
    if (value.isNotEmpty && index < 3) {
      FocusScope.of(context).requestFocus(focusNodes[index + 1]);
    }

    if (value.isEmpty && index > 0) {
      FocusScope.of(context).requestFocus(focusNodes[index - 1]);
    }
    update();
  }

  fetchEmailVerification({required BuildContext context}) async {
    EasyLoading.show();
    update();

    try {
      final response = await AuthRepo.emailVerificationApi(
        emailId: emailController.text,
      );
      if(response.success==true){
        Get.toNamed("/otpScreen");
      }
     } catch (e) {
      Get.snackbar("Login Failed", "Invalid credentials.");
    }

    EasyLoading.dismiss();
    update();
  }

  fetchOtpVerification({required BuildContext context}) async {
    String otp_code = controllers.map((c) => c.text).join();
    print("otp_code"+otp_code);
    EasyLoading.show();
    update();

    try {
      final response = await AuthRepo.otpVerificationApi(
        emailId: emailController.text,
        otp: otp_code,
      );
      if(response.success=true)
      {
        otp_code = " ";

        print("responnse"+response.toString());
        await PersistentStorage.write(accessToken, response.result.accessToken);
        await PersistentStorage.write(accessToken, response.result.accessToken);
        await PersistentStorage.write('refresh_token', response.result.refreshToken);
        await AuthService.saveLogin(response.result.role.toString());
        if(response.result.role==2){
          Get.toNamed("/company_home_screen");
        }
        else{
          Get.toNamed("/homeScreen");
        }
      }
    }
    catch (e)
    {
      Get.snackbar("Login Failed", "Invalid credentials.");
    }
    EasyLoading.dismiss();
    update();
  }

}