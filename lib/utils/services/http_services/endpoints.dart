import 'api_constants.dart';
import 'http_client.dart';
enum EndPoint{
  email_verification,
  otp,
  refresh,
  bulk_upload,
  addTemplate,
  updateTemplate,
  getTemplate,
  mycard,
  org,
  sendMail,
  contacts,
  connectOcr,
  fillForm,



  // userRegistration
}
extension URLExtension on EndPoint {
  String get url {
    switch (this) {
      case EndPoint.email_verification:
        return concatenate(ApiConstants.email_verification);
      case EndPoint.otp:
        return concatenate(ApiConstants.otp);
      case EndPoint.refresh:
        return concatenate(ApiConstants.refresh);
      case EndPoint.bulk_upload:
        return concatenate(ApiConstants.bulk_upload);
      case EndPoint.addTemplate:
        return concatenate(ApiConstants.addTemplate);
      case EndPoint.updateTemplate:
        return concatenate(ApiConstants.updateTemplate);
      case EndPoint.getTemplate:
        return concatenate(ApiConstants.getTemplate);
      case EndPoint.mycard:
        return concatenate(ApiConstants.mycard);
      case EndPoint.org:
        return concatenate(ApiConstants.org);
      case EndPoint.sendMail:
        return concatenate(ApiConstants.sendMail);
      case EndPoint.contacts:
        return concatenate(ApiConstants.contacts);
      case EndPoint.connectOcr:
        return concatenate(ApiConstants.connectOcr);
      case EndPoint.fillForm:
        return concatenate(ApiConstants.fillForm);




    }
  }
  /// this method is used to replace | with id
  String cleanUrlWith(List<ReplaceId> listId) {
    String modifiedurl = url;
    for (var value in listId) {
      modifiedurl = modifiedurl.replaceAll(
          "${value.param}=", "${value.param}=${value.id}");
    }
    return modifiedurl;
  }

  String concatenate(String endpoint, {EndPoint? endpointType}) {
    return ApiConstants.baseUrl + endpoint;
  }

}
class ReplaceId {
  final String param;
  final int id;

  ReplaceId({required this.param, required this.id});
}
extension RequestMode on EndPoint {
  RequestType get requestType {
    RequestType requestType = RequestType.get;
    switch (this) {
      case EndPoint.email_verification:
      case EndPoint.otp:
      case EndPoint.refresh:
      case EndPoint.bulk_upload:
      case EndPoint.addTemplate:
      case EndPoint.sendMail:
      case EndPoint.fillForm:
        requestType = RequestType.post;
      case EndPoint.getTemplate:
      case EndPoint.mycard:
      case EndPoint.org:
      case EndPoint.contacts:
        requestType = RequestType.get;
      case EndPoint.updateTemplate:
        requestType =RequestType.put;
      case EndPoint.connectOcr:
        requestType =RequestType.postmultipart;
        // case EndPoint.deleteRides:
      //   requestType =RequestType.delete;
        break;
    }
    return requestType;
  }
}
extension Token on EndPoint {
  bool get shouldAddToken {
    var shouldAdd = true;
    switch (this) {
      case EndPoint.email_verification:
      case EndPoint.otp:
      case EndPoint.refresh:
      // case EndPoint.userRegistration:
      default:
    }
    return shouldAdd;
  }
}
