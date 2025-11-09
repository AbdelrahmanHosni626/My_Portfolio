import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Purple Gradient (inspired by Dazzify)
  static const Color primaryPurple = Color(0xFF6B47DC);
  static const Color primaryBlue = Color(0xFF3D5AFE);
  static const Color accentPurple = Color(0xFF9C27B0);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryPurple, primaryBlue],
  );

  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
  );

  // Light Theme Colors
  static const Color lightBackground = Color(0xFFF8F9FA);
  static const Color lightSurface = Colors.white;
  static const Color lightText = Color(0xFF2D3436);
  static const Color lightTextSecondary = Color(0xFF636E72);

  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF0F0E17);
  static const Color darkSurface = Color(0xFF1C1B29);
  static const Color darkText = Color(0xFFFFFFFE);
  static const Color darkTextSecondary = Color(0xFFA7A9BE);

  // Accent Colors
  static const Color success = Color(0xFF00D4AA);
  static const Color warning = Color(0xFFFFB800);
  static const Color error = Color(0xFFFF4757);
  static const Color info = Color(0xFF3D5AFE);

  // Tech Stack Colors
  static const Color flutterBlue = Color(0xFF02569B);
  static const Color firebaseYellow = Color(0xFFFFCA28);
  static const Color dartBlue = Color(0xFF0175C2);
}
