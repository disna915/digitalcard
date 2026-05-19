import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../config/color.dart';
import '../../../widgets/button_widget.dart';
import '../controller/employee_controller.dart';

class FillOutScreen extends StatefulWidget {
  const FillOutScreen({super.key});

  @override
  State<FillOutScreen> createState() => _FillOutScreenState();
}

class _FillOutScreenState extends State<FillOutScreen> {
  final EmployeeController controller = Get.put(EmployeeController());

  @override
  void initState() {
    controller.fullNameCtrl.clear();
    controller.phoneCtrl.clear();
    controller.emailCtrl.clear();
    controller.companyCtrl.clear();
    controller.designationCtrl.clear();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      /// 🔥 TRANSPARENT APPBAR
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          "Fill the Form",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: Get.back,
        ),
      ),

      /// 🌈 GRADIENT BACKGROUND
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 140),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                /// HEADER
                const Text(
                  "Contact Information",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Enter details carefully to create a digital card",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),

                const SizedBox(height: 30),

                /// INPUTS
                _GlassInputField(
                  icon: Icons.person_outline,
                  hint: "Full Name",
                  controller: controller.fullNameCtrl,
                ),

                _GlassInputField(
                  icon: Icons.phone_outlined,
                  hint: "Phone Number",
                  controller: controller.phoneCtrl,
                  keyboardType: TextInputType.phone,
                ),

                _GlassInputField(
                  icon: Icons.email_outlined,
                  hint: "Email Address",
                  controller: controller.emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                ),

                _GlassInputField(
                  icon: Icons.business_outlined,
                  hint: "Company",
                  controller: controller.companyCtrl,
                ),

                _GlassInputField(
                  icon: Icons.work_outline,
                  hint: "Designation",
                  controller: controller.designationCtrl,
                ),
                SizedBox(height: 30,),
                GetBuilder<EmployeeController>(
                  builder: (controller) {
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(22, 0, 22, 30),
                      child: RoundedButton(
                        title: "Submit",
                        onTap: () {
                          controller.submitContacts(true);
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),

      /// 🚀 FLOATING SUBMIT BUTTON

    );
  }
}

/// 🧊 GLASS INPUT FIELD
class _GlassInputField extends StatelessWidget {
  final IconData icon;
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;

  const _GlassInputField({
    required this.icon,
    required this.hint,
    required this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.22),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: Colors.white.withOpacity(0.35),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.white, size: 22),
                const SizedBox(width: 14),

                Expanded(
                  child: TextField(
                    controller: controller,
                    keyboardType: keyboardType,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: hint,
                      hintStyle: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
