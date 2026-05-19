import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/card_action/organization_tree.dart';
import '../controller/employee_controller.dart';

class OrganizationTreeScreen extends StatelessWidget {
  OrganizationTreeScreen({super.key});

  final EmployeeController controller = Get.put(EmployeeController());

  final LinearGradient _appGradient = const LinearGradient(
    colors: [
      Color(0xFF667eea),
      Color(0xFF764ba2),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F8),

      /// 🌈 GRADIENT APP BAR
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: Container(
          decoration: BoxDecoration(
            gradient: _appGradient,
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: const Text(
              "Organization Tree",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 18,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ),
      ),

      /// 🌳 BODY
      body: GetBuilder<EmployeeController>(
        initState: (_) {
          controller.getOrganizationTree();
        },
        builder: (controller) {
          /// ⏳ LOADING
          if (controller.organizationTree.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: Color(0xFF667eea),
              ),
            );
          }

          /// ✅ TREE VIEW
          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFF5F7FF),
                  Color(0xFFF0ECFF),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: OrganizationTreeView(
              roots: controller.organizationTree,
            ),
          );
        },
      ),
    );
  }
}
