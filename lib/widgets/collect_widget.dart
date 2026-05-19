import 'package:digital_signature/config/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../features/employee/views/collect_screen.dart';

class ActionCard extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const ActionCard({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(

        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColor.collectBorderColor,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            const SizedBox(width: 20),

            /// Icon
            Icon(
              icon,
              size: 26,
              color: Colors.white,
            ),

            const Spacer(),

            /// Text
            Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                color: AppColor.collectBorderColor,
                fontWeight: FontWeight.w500,
              ),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
