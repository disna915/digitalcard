import 'dart:io';

import 'package:digital_signature/features/company/repo/bulk_upload_repo.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import '../model/bulk_upload_request_model.dart';

class BulkUpload extends GetxController {

  /// ================= RX VARIABLES =================
  final RxString selectedFileName = ''.obs;
  final RxDouble progress = 0.0.obs;
  final RxBool isUploading = false.obs;
  final RxList<BulkUploadRequest> employees = <BulkUploadRequest>[].obs;

  /// ================= PICK FILE =================
  Future<void> pickFile() async {
    final picked = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'xls'],
    );

    if (picked == null) {
      showError("No file selected");
      return;
    }

    final file = picked.files.first;
    selectedFileName.value = file.name;

    try {
      final parsedEmployees = await parseExcel(file.path!);
      employees.assignAll(parsedEmployees);

      showSuccess("Parsed ${employees.length} rows successfully");
    } catch (e) {
      showError("Error reading Excel");
    }
  }

  /// ================= PARSE EXCEL =================
  Future<List<BulkUploadRequest>> parseExcel(String filePath) async {
    final fileBytes = await File(filePath).readAsBytes();
    final excel = Excel.decodeBytes(fileBytes);

    final List<BulkUploadRequest> list = [];
    final sheet = excel.tables.values.first;

    for (int i = 1; i < sheet.rows.length; i++) {
      final row = sheet.rows[i];

      list.add(
        BulkUploadRequest(
          companyId: row[0]?.value.toString() ?? "",
          email: row[1]?.value.toString() ?? "",
          fullName: row[2]?.value.toString() ?? "",
          phone: row[3]?.value.toString() ?? "",
          designation: row[4]?.value.toString() ?? "",
          department: row[5]?.value.toString() ?? "",
          profilePhotoUrl: row[6]?.value.toString() ?? "",
          location: row[7]?.value.toString() ?? "",
          managerEmail: row[8]?.value.toString() ?? "",
          role: row[9]?.value.toString() ?? "0",
        ),
      );
    }

    return list;
  }

  /// ================= UPLOAD DATA =================
  Future<void> uploadData({required BuildContext context}) async {
    if (employees.isEmpty) {
      showError("No data to upload");
      return;
    }

    isUploading.value = true;
    progress.value = 0;

    EasyLoading.show(status: "Uploading...");

    try {
      final response =
      await BulkUploadRepo.uploadBulkEmployees(employees);

      if (response.success == true) {
        Get.snackbar("Success", "Bulk upload completed");
      } else {
        Get.snackbar("Error", "Upload failed");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isUploading.value = false;
      progress.value = 1;
      EasyLoading.dismiss();
    }
  }

  /// ================= UI HELPERS =================
  void showError(String msg) {
    Get.snackbar("Some Issues Occurred", msg);
  }

  void showSuccess(String msg) {
    Get.snackbar("Success", msg);
  }
}
