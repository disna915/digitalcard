import 'package:digital_signature/features/company/model/get_template_reponse_model.dart';
import 'package:digital_signature/features/company/model/template_request_model.dart';
import 'package:digital_signature/features/company/model/template_response_model.dart';

import '../../../utils/services/http_services/endpoints.dart';
import '../../../utils/services/http_services/http_client.dart';

class TemplateRepo{

  static Future<TemplateResponse> add_and_update_Template({
    String? add,
    required TemplateRequest model,
  }) async {
    var response = await NetworkAdapter.shared
        .send(endPoint: EndPoint.addTemplate, params: model.toJson());
    return templateResponseFromJson(response);
  }
  static Future<GetTemplateResponseModel> getTemplate() async {
    var response = await NetworkAdapter.shared.send(
      endPoint: EndPoint.getTemplate,
    );
    return getTemplateResponseModelFromJson(response);
  }
}