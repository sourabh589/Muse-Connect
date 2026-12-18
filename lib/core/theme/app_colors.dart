import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // v0.0.2 File Sharing names
  static const Color background = Color(0xFFF5ECD8); // Warm cream
  static const Color surface = Color(0xFFFAF6EC);    // Soft card surface
  static const Color surfaceMuted = Color(0xFFEAE0CC);
  static const Color border = Color(0xFFD8CCB4);
  static const Color primary = Color(0xFFC46233);    // Terracotta
  static const Color primaryLight = Color(0xFFF2DFD3);
  static const Color dark = Color(0xFF26221F);       // Dark charcoal
  static const Color textPrimary = Color(0xFF26221F);
  static const Color textSecondary = Color(0xFF6B6258);
  static const Color success = Color(0xFF3E7B5A);
  static const Color warning = Color(0xFFC48224);
  static const Color error = Color(0xFFB84233);

  // v0.0.1 aliases (app_theme, login_signup_page, app_shell)
  static const Color primaryTerracotta = primary;
  static const Color cardSurface = surface;
  static const Color charcoal = dark;
  static const Color charcoalMuted = textSecondary;
  static const Color onDark = Color(0xFFFFFFFF);
  static const Color inputFill = Color(0xFFFFFFFF);
  static const Color sidebar = Color(0xFFEDE3CE);
}