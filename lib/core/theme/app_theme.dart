import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: kBackground,
      colorScheme: const ColorScheme.dark(
        primary: kPrimary,
        secondary: kSecondary,
        surface: kSurface,
      ),
      textTheme: buildHomeSecTextTheme(),
      appBarTheme: const AppBarTheme(
        backgroundColor: kBackground,
        foregroundColor: kTextPrimary,
      ),
    );
  }
}

