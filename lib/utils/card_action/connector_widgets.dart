import 'package:flutter/material.dart';

class VerticalConnector extends StatelessWidget {
  final double height;

  const VerticalConnector({super.key, this.height = 24});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: 2, // 🔥 thicker
      decoration: BoxDecoration(
        color: const Color(0xFF667eea), // 🔥 visible color
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }
}
class HorizontalConnector extends StatelessWidget {
  final double width;

  const HorizontalConnector({super.key, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2,
      width: width,
      decoration: BoxDecoration(
        color: const Color(0xFF667eea),
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }
}
