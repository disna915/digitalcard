import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../controller/employee_controller.dart';
import '../model/my_card_response_model.dart';

class ShareScreen extends StatefulWidget {
  const ShareScreen({super.key});

  @override
  State<ShareScreen> createState() => _ShareScreenState();
}

class _ShareScreenState extends State<ShareScreen>
    with SingleTickerProviderStateMixin {
  final EmployeeController myCardController = Get.put(EmployeeController());

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(_fadeAnimation);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xff667eea),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Colors.white),
            onPressed: myCardController.logout,
          )
        ],
      ),
      body: SafeArea(
        child: GetBuilder<EmployeeController>(
          builder: (controller) {
            if (controller.myCardResponseModel == null) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            final MyCardResponseModel card =
            controller.myCardResponseModel!;

            return FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      "Digital Signature Card",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 30),

                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        height: size.height * 0.5,
                        width: size.width / 1.2,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 25,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CircleAvatar(
                              radius: 60,
                              backgroundColor: Color(0xFF667eea),
                              child: Icon(Icons.person,
                                  color: Colors.white, size: 60),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              card.fullName ?? "",
                              style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 8),
                            Text(card.designation ?? ""),
                            Text(card.companyName ?? ""),
                          ],
                        ),
                      ),
                    ),

                    const Spacer(),

                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Row(
                        children: [
                          _actionBtn(
                            Icons.email_rounded,
                            "Email",
                                () => showEmailDialog(context, card),
                          ),
                          const SizedBox(width: 12),
                          _actionBtn(
                            Icons.qr_code_2_rounded,
                            "QR",
                            showQrFormDialog,
                          ),
                          const SizedBox(width: 12),
                          _actionBtn(
                            Icons.download_rounded,
                            "Save",
                                () => myCardController
                                .saveContactFromApi(card.userId),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _actionBtn(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.25),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white),
              const SizedBox(height: 6),
              Text(label,
                  style:
                  const TextStyle(color: Colors.white, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------- QR FORM --------------------
  void showQrFormDialog() {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final msgCtrl = TextEditingController();

    Get.dialog(
      AnimatedPadding(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(Get.context!).viewInsets.bottom,
        ),
        child: Center(
          child: Material(
            color: Colors.transparent,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight:
                MediaQuery.of(Get.context!).size.height * 0.75,
              ),
              child: Dialog(
                backgroundColor: Colors.transparent,
                insetPadding:
                const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: SingleChildScrollView(
                        keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                        physics: const BouncingScrollPhysics(),
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                "Generate QR",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 16),

                              _field("Name", nameCtrl),
                              _field("Email", emailCtrl),
                              _field("Phone", phoneCtrl),
                              _field("Message", msgCtrl),

                              const SizedBox(height: 24),

                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (nameCtrl.text.isEmpty ||
                                        emailCtrl.text.isEmpty) {
                                      Get.snackbar(
                                        "Error",
                                        "Name and Email are required",
                                        backgroundColor: Colors.redAccent,
                                        colorText: Colors.white,
                                      );
                                      return;
                                    }

                                    final data = jsonEncode({
                                      "name": nameCtrl.text.trim(),
                                      "email": emailCtrl.text.trim(),
                                      "phone": phoneCtrl.text.trim(),
                                      "message": msgCtrl.text.trim(),
                                    });

                                    Get.back();
                                    showQrResultDialog(data);
                                  },
                                  child:
                                  const Text("Generate QR"),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  Widget _field(String hint, TextEditingController c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: const Color(0xFFF3F4F6),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // -------------------- QR RESULT --------------------
  void showQrResultDialog(String data) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Scan QR",
                  style:
                  TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
              const SizedBox(height: 20),
              QrImageView(
                data: data,
                size: 260,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------- EMAIL --------------------
  void showEmailDialog(BuildContext context, MyCardResponseModel card) {
    final emailCtrl = TextEditingController();

    Get.dialog(
      AlertDialog(
        title: const Text("Send via Email"),
        content: TextField(
          controller: emailCtrl,
          decoration:
          const InputDecoration(hintText: "example@email.com"),
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              myCardController.sendMailController(
                card.userId,
                emailCtrl.text.trim(),
              );
              Get.back();
            },
            child: const Text("Send"),
          ),
        ],
      ),
    );
  }
}
