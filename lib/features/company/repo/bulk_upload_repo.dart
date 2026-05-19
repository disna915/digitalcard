import 'dart:convert';

import '../../../utils/services/http_services/endpoints.dart';
import '../../../utils/services/http_services/http_client.dart';
import '../model/bulk_upload_request_model.dart';
import 'package:http/http.dart' as http;

import '../model/bulk_upload_response_model.dart';

class BulkUploadRepo {
  static Future<BulkUploadResponse> uploadBulkEmployees(
      List<BulkUploadRequest> employees) async {

    final response = await NetworkAdapter.shared.send(
      endPoint: EndPoint.bulk_upload,
      params: {
        "Users": employees.map((e) => e.toJson()).toList(), // ✅ EXACT MATCH
      },
    );

    return bulkUploadResponseFromJson(response);
  }
}
