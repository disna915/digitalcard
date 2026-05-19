import 'dart:io';

import 'package:digital_signature/features/employee/model/collect_ocr_response_model.dart';
import 'package:digital_signature/features/employee/model/contacts_response_model.dart';
import 'package:digital_signature/features/employee/model/fill_a_form_response_model.dart';
import 'package:digital_signature/features/employee/model/organisation_tree_response_model.dart';

import '../../../utils/services/http_services/endpoints.dart';
import '../../../utils/services/http_services/http_client.dart';
import '../model/my_card_response_model.dart';
import '../model/send_mail_response_model.dart';

class EmployeeRepo{
  static Future<MyCardResponseModel> getMyCardDetails() async {
    var response = await NetworkAdapter.shared.send(
      endPoint: EndPoint.mycard,
    );
    return myCardResponseModelFromJson(response);
  }
  static Future<List<OrgTreeNode>> getOrganizationRepo() async {
    final response = await NetworkAdapter.shared.send(
      endPoint: EndPoint.org,
    );
    return organisationTreeFromJson(response);
  }


  static Future<SendMailResponseModel> sendMailRepo(String userId,String MailId) async {
    var response = await NetworkAdapter.shared.send(
        endPoint: EndPoint.sendMail,
        params: {
          "userId": userId,
          "MailId":MailId
        }
        );
    return sendMailResponseModelFromJson(response);
  }

  static Future<List<ContactsResponseModel>> getContacts() async {
    var response = await NetworkAdapter.shared.send(
      endPoint: EndPoint.contacts,
    );
    return contactsResponseModelFromJson(response);
  }

  static Future<CollectOcrResponseModel> collectOcr({
    required String imagePath,
  }) async {
    final response = await NetworkAdapter.shared.send(
      endPoint: EndPoint.connectOcr,
      fileKeys: const ['file'],
      filePaths: [imagePath],
    );

    try {
      return collectOcrResponseModelFromJson(response);
    } catch (e) {
      print("❌ OCR PARSING ERROR: $e");
      print("❌ RAW RESPONSE: $response");
      rethrow;
    }
  }


  static Future<FillAFormResponseModel> fillAForm(
      String fullName,
      String email,
      String phone,
      String company,
      String  designation,
      String  notes,

      ) async {
    var response = await NetworkAdapter.shared.send(
        endPoint: EndPoint.fillForm,
        params: {
          "fullName": fullName,
          "email":email,
          "phone":phone,
          "company":company,
          "designation":designation,
          "notes":notes
        }
    );
    return fillAFormResponseModelFromJson(response);
  }
// {
//   "fullName": "PQRS",
//   "email": "abc@mk.com",
//   "phone": "3434",
//   "company": "ANN",
//   "designation": "Abalyst",
//   "notes": ""
// }



}
