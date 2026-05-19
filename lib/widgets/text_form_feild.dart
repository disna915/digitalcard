import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  final Widget prefixIcon;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final String hintText;
  final TextStyle? hintStyle;
  final Color borderColor;
  final bool obscureText;

  const CustomInputField({
    super.key,
    required this.prefixIcon,
    this.controller,

    this.suffixIcon,
    required this.hintText,
    this.hintStyle,
    required this.borderColor,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: borderColor, width: .7),
        ),
      ),
      child: Row(
        children: [
          prefixIcon,

          const SizedBox(width: 16),

          Container(
            width: 1,
            height: 25,
            color: borderColor,
          ),

          const SizedBox(width: 16),

          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscureText,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: hintStyle,
                border: InputBorder.none,
              ),
            ),
          ),

          if (suffixIcon != null) ...[
            const SizedBox(width: 12),
            suffixIcon!,
          ],
        ],
      ),
    );
  }
}
