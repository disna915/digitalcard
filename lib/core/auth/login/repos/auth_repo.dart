import '../../../../utils/services/http_services/endpoints.dart';
import '../../../../utils/services/http_services/http_client.dart';
import '../models/email_verification_response.dart';
import '../models/otp_verification_response.dart';

class AuthRepo {


  static Future<EmailVerificationResponse> emailVerificationApi(
      {required String emailId, }) async {
    var response = await NetworkAdapter.shared.send(
        endPoint: EndPoint.email_verification,
        params: {"email": emailId,
        });

    return emailVerificationResponseFromJson(response);
  }

  static Future<OtpVerificationResponse> otpVerificationApi(
      {required String emailId,required String otp }) async {
    var response = await NetworkAdapter.shared.send(
        endPoint: EndPoint.otp,
        params: {
          "email": emailId,
          "otpCode": otp
        });
    return otpVerificationResponseFromJson(response);
  }
}