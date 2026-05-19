import 'package:digital_signature/config/color.dart';
import 'package:digital_signature/features/company/views/template.dart';
import 'package:digital_signature/features/employee/views/peer_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../employee/controller/employee_controller.dart';
import 'analytics.dart';
import 'bulk_upload_screen.dart';

class CompanyHomeScreen extends StatefulWidget {
  const CompanyHomeScreen({super.key});

  @override
  State<CompanyHomeScreen> createState() => _CompanyHomeScreenState();
}

class _CompanyHomeScreenState extends State<CompanyHomeScreen> {
  int _selectedIndex = 0;
  final EmployeeController myCardController =
  Get.put(EmployeeController());

  final List<Widget> _pages = [
    ExcelUploadHttpScreen(),
    Analtics(),
    TemplateScreen(),
    OrganizationTreeScreen()

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Container(
            decoration: const BoxDecoration( color: Colors.orange,
              boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
            ),
            child: BottomNavigationBar(iconSize: 15,
              currentIndex: _selectedIndex,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.grey.shade100 ,
              elevation: 10,
              selectedItemColor: AppColor.primary, // BLACK WHEN ACTIVE
              unselectedItemColor:AppColor.textBorderColor, // GREY WHEN INACTIVE
              showSelectedLabels: false,
              showUnselectedLabels: false,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.storefront_outlined, size: 25),
                  label: "",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.analytics, size: 25),
                  label: "",
                ),

                BottomNavigationBarItem(
                  icon: Icon(Icons.group_outlined, size: 25),
                  label: "",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.group_outlined, size: 25),
                  label: "",
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }
}
