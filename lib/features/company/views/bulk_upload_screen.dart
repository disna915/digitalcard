import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../employee/controller/employee_controller.dart';
import '../controller/bulk_upload_controller.dart';

class ExcelUploadHttpScreen extends StatelessWidget {
  ExcelUploadHttpScreen({super.key});

  final BulkUpload controller = Get.put(BulkUpload());
  final EmployeeController myCardController =
  Get.put(EmployeeController());

  static const Color primaryColor = Color(0xFF324A59);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      /// 🌟 APP BAR
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          "Bulk Excel Upload",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: myCardController.logout,
          ),
        ],
      ),

      /// 🌈 BACKGROUND
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                _headerCard(),
                const SizedBox(height: 26),
                _filePickCard(),
                const SizedBox(height: 30),
                _uploadButton(context),
                const SizedBox(height: 34),
                _uploadedDataPreview(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _headerCard() {
    return _glassCard(
      child: Column(
        children: const [

          SizedBox(height: 14),
          Text(
            "Upload Excel File",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 6),
          Text(
            "Select an Excel file and upload employee data",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // ================= FILE PICK =================
  Widget _filePickCard() {
    return _glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Selected File",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.description, color: Colors.white),
              const SizedBox(width: 10),
              Expanded(child: _fileNameText()),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton.icon(
              onPressed: controller.pickFile,
              icon: const Icon(Icons.attach_file),
              label: const Text("Pick Excel File"),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white70),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= FILE NAME =================
  Widget _fileNameText() {
    return Obx(() {
      final fileName = controller.selectedFileName.value;
      return Text(
        fileName.isEmpty ? "No file selected" : fileName,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: fileName.isEmpty ? Colors.white60 : Colors.white,
        ),
      );
    });
  }

  // ================= UPLOAD BUTTON =================
  Widget _uploadButton(BuildContext context) {
    return Obx(() {
      final hasFile = controller.selectedFileName.value.isNotEmpty;
      final loading = controller.isUploading.value;

      return SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton(
          onPressed: hasFile && !loading
              ? () => controller.uploadData(context: context)
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 10,
          ),
          child: loading
              ? const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
              : const Text(
            "Upload to API",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
    });
  }

  // ================= PREVIEW =================
  Widget _uploadedDataPreview() {
    return Obx(() {
      if (controller.employees.isEmpty) return const SizedBox();

      return _glassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Uploaded Users Preview",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 14),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.employees.length,
              separatorBuilder: (_, __) =>
              const Divider(color: Colors.white24),
              itemBuilder: (context, index) {
                final user = controller.employees[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _row("Name", user.fullName),
                    _row("Email", user.email),
                    _row("Phone", user.phone),
                    _row("Department", user.department),
                    _row("Role", user.role),
                  ],
                );
              },
            ),
          ],
        ),
      );
    });
  }

  Widget _row(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: 95,
            child: Text(
              "$label:",
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.white70,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value ?? "-",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= GLASS CARD =================
  Widget _glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.18),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white24),
          ),
          child: child,
        ),
      ),
    );
  }
}
