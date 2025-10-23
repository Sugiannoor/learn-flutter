import 'package:flutter/material.dart';

/// Kelas untuk mengelola warna aplikasi
class AppColors {
  // Light Theme Colors
  static const Color lightPrimary = Colors.orange;
  static const Color lightSecondary = Color(0xFFFF9800);
  static const Color lightBackground = Color(0xFFFAFAFA);
  static const Color lightSurface = Colors.white;
  static const Color lightError = Color(0xFFB00020);
  static const Color lightOnPrimary = Colors.white;
  static const Color lightOnBackground = Colors.black87;
  static const Color lightOnSurface = Colors.black87;

  // Dark Theme Colors
  static const Color darkPrimary = Color(0xFFFF9800);
  static const Color darkSecondary = Color(0xFFFFB74D);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkError = Color(0xFFCF6679);
  static const Color darkOnPrimary = Colors.black;
  static const Color darkOnBackground = Colors.white;
  static const Color darkOnSurface = Colors.white;

  // Custom Colors (dapat digunakan di light atau dark theme)
  static const Color accent = Color(0xFF03DAC6);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);
}
