import 'dart:ui';
import 'package:digital_signature/config/color.dart';
import 'package:digital_signature/features/employee/views/peer_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../utils/card_action/organization_tree.dart';
import '../controller/employee_controller.dart';
import 'collect_screen.dart';
import 'contacts_screen.dart';
import 'share_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final EmployeeController myCardController =
  Get.put(EmployeeController());

  int _selectedIndex = 0;

  final List<Widget> _pages =  [
    ShareScreen(),
    CollectScreen(),
    ContactsScreen(),
    OrganizationTreeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      /// Page transition
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      /// Elegant animated bottom bar
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              height: 72,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(26),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 24,
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(4, (index) {
                  final bool isActive = _selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => _selectedIndex = index);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 280),
                      curve: Curves.easeOutCubic,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColor.primary.withOpacity(0.12)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: AnimatedScale(
                        duration: const Duration(milliseconds: 200),
                        scale: isActive ? 1.15 : 1.0,
                        child: Icon(
                          _iconForIndex(index),
                          size: 26,
                          color: isActive
                              ? AppColor.primary
                              : AppColor.textBorderColor,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  IconData _iconForIndex(int index) {
    switch (index) {
      case 0:
        return Icons.ios_share_outlined;
      case 1:
        return Icons.add_card_outlined;
      case 2:
        return Icons.person_outline;
      case 3:
        return Icons.group_outlined;
      default:
        return Icons.circle_outlined;
    }
  }
}
