import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

TextTheme buildHomeSecTextTheme() {
  final base = GoogleFonts.poppinsTextTheme();

  return base.copyWith(
    displayLarge: base.displayLarge?.copyWith(
      color: kTextPrimary,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
    ),
    headlineLarge: base.headlineLarge?.copyWith(
      color: kTextPrimary,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.3,
    ),
    headlineMedium: base.headlineMedium?.copyWith(
      color: kTextPrimary,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.2,
    ),
    titleLarge: base.titleLarge?.copyWith(
      color: kTextPrimary,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: base.titleMedium?.copyWith(
      color: kTextPrimary,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: base.bodyLarge?.copyWith(
      color: kTextPrimary,
      fontWeight: FontWeight.w500,
      height: 1.3,
    ),
    bodyMedium: base.bodyMedium?.copyWith(
      color: kTextSecondary,
      fontWeight: FontWeight.w400,
      height: 1.35,
    ),
    labelLarge: base.labelLarge?.copyWith(
      color: kTextPrimary,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
    ),
  );
}

class AppTextStyles {
  const AppTextStyles._();

  static TextStyle get screenTitle => GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: kTextPrimary,
      );

  static TextStyle get subtitle => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: kTextSecondary,
        height: 1.35,
      );

  static TextStyle get cardTitle => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: kTextPrimary,
      );
}

