import 'package:flutter/material.dart';

import '../config/color.dart';

class DecorationWidgets {
  /// Background gradient
  // Beautiful Gradient Options for Digital Signature App
// Replace AppColor.primary_color with Color(0xFF667eea) or your primary color

// ==================== OPTION 1: SMOOTH DIAGONAL FLOW ====================
// Perfect for modern, professional look with smooth transitions
  static const BoxDecoration gradientBackground1 = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColor.primary_color,          // Top left - full primary
        Color(0xFF7b88ee),               // Slightly lighter
        Color(0xFF5f9df7),               // Transitioning to blue
        Color(0xFF4facfe),               // Bottom right - bright blue
      ],
      stops: [0.0, 0.35, 0.65, 1.0],
    ),
  );

// ==================== OPTION 2: VIBRANT PURPLE TO BLUE ====================
// Bold, eye-catching gradient with rich purple tones
  static const BoxDecoration gradientBackground2 = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColor.primary_color,          // Top - primary purple
        Color(0xFF764ba2),               // Mid purple (deeper)
        Color(0xFF667eea),               // Back to primary
        Color(0xFF4facfe),               // Bottom - cyan blue
      ],
      stops: [0.0, 0.3, 0.6, 1.0],
    ),
  );

// ==================== OPTION 3: SOFT ELEGANT FLOW ====================
// Subtle, elegant gradient - best for professional/corporate feel
  static const BoxDecoration gradientBackground3 = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        AppColor.primary_color,          // Top
        Color(0xFF7380ed),               // Light blend
        Color(0xFF6b9df5),               // Medium blend
        Color(0xFF4facfe),               // Bottom
      ],
      stops: [0.0, 0.4, 0.7, 1.0],
    ),
  );

// ==================== OPTION 4: DRAMATIC SWEEP ====================
// Angular gradient with more dramatic color shift
  static const BoxDecoration gradientBackground4 = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment(-1.0, -1.0),
      end: Alignment(1.0, 1.0),
      colors: [
        AppColor.primary_color,          // Deep purple
        Color(0xFF7b6fb0),               // Muted purple
        Color(0xFF5ea1e6),               // Sky blue
        Color(0xFF4facfe),               // Bright cyan
      ],
      stops: [0.0, 0.25, 0.6, 1.0],
    ),
  );

// ==================== OPTION 5: RADIAL GLOW (DIFFERENT APPROACH) ====================
// Radial gradient - creates a glowing effect from center
  static const BoxDecoration gradientBackground5 = BoxDecoration(
    gradient: RadialGradient(
      center: Alignment(0.0, -0.5),
      radius: 1.8,
      colors: [
        Color(0xFF4facfe),               // Center - bright
        Color(0xFF6b8eec),               // Mid
        AppColor.primary_color,          // Outer - primary
        Color(0xFF5f6eaa),               // Edge - darker
      ],
      stops: [0.0, 0.3, 0.7, 1.0],
    ),
  );

// ==================== OPTION 6: THREE COLOR BLEND (RECOMMENDED) ====================
// Clean, modern three-color gradient - my top recommendation
  static const BoxDecoration gradientBackground6 = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColor.primary_color,          // #667eea
        Color(0xFF6b8eec),               // Blend between
        Color(0xFF4facfe),               // #4facfe
      ],
      stops: [0.0, 0.5, 1.0],
    ),
  );

// ==================== OPTION 7: VERTICAL FLOW ====================
// Top to bottom gradient - great for card-focused layouts
  static const BoxDecoration gradientBackground7 = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF5a73e8),               // Slightly darker than primary
        AppColor.primary_color,          // Primary in middle
        Color(0xFF6b8eec),               // Transitioning
        Color(0xFF4facfe),               // Light blue at bottom
      ],
      stops: [0.0, 0.3, 0.65, 1.0],
    ),
  );

// ==================== OPTION 8: TWILIGHT GRADIENT (UNIQUE) ====================
// Unique twilight-inspired gradient with deeper tones
  static const BoxDecoration gradientBackground8 = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF5b6ecc),               // Deeper purple start
        AppColor.primary_color,          // Primary purple
        Color(0xFF5f95f0),               // Transitional blue
        Color(0xFF4facfe),               // Bright cyan finish
      ],
      stops: [0.0, 0.35, 0.7, 1.0],
    ),
  );

// ==================== USAGE EXAMPLE ====================
/*
Container(
  decoration: gradientBackground6, // Use any option here
  child: YourWidget(),
)
*/

// ==================== MY TOP 3 RECOMMENDATIONS ====================
/*
1. gradientBackground6 - Clean, modern, smooth (BEST FOR MOST CASES)
2. gradientBackground2 - Bold and vibrant (GREAT FOR IMPACT)
3. gradientBackground3 - Soft and professional (CORPORATE FRIENDLY)
*/

  /// Decorative animated header (OTP screen top)
  static Widget animatedHeader({
    required Animation<double> fadeAnimation,
  }) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: SizedBox(
        height: 140,
        child: Stack(
          children: [
            // Large circle
            Positioned(
              right: -20,
              top: 0,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0.25),
                      Colors.white.withOpacity(0.05),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.2),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
              ),
            ),

            // Medium circle
            Positioned(
              left: 20,
              top: 30,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFFFFA4D8).withOpacity(0.4),
                      const Color(0xFFFFD4E5).withOpacity(0.1),
                    ],
                  ),
                ),
              ),
            ),

            // Small accent circle
            Positioned(
              right: 60,
              top: 80,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF4FC3F7).withOpacity(0.5),
                      const Color(0xFF81D4FA).withOpacity(0.2),
                    ],
                  ),
                ),
              ),
            ),

            // Signature icon
            Positioned(
              left: 100,
              top: 10,
              child: Icon(
                Icons.draw_outlined,
                size: 35,
                color: Colors.white.withOpacity(0.3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
