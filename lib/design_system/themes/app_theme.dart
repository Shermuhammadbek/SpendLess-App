import 'package:flutter/material.dart';
import 'package:spendless_app/design_system/colors/app_colors.dart';
import 'package:spendless_app/design_system/style/custom_text_style.dart';
import 'package:spendless_app/design_system/type/app_typography.dart';

ThemeData buildLightTheme() {
  const appColors = AppColors(
    primaryContainer: Color.fromARGB(255, 30, 200, 112),
    primaryFixed: Color(0xFFEADDFF),
    secondaryFixed: Color(0xFFE5EA58),
    surface: Color(0xFFFCF9F9),
  );

  final texts = AppTypography(
    displayLarge: customTextTheme.displayLarge!,
    displayMedium: customTextTheme.displayMedium!,
  );

  final scheme = const ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF5A00C8),
    onPrimary: Colors.white,
    secondary: Color(0xFF5F6200),
    onSecondary: Colors.white,
    error: Color(0xFFA40019),
    onError: Colors.white,
    surface: Color(0xFFFCF9F9),
    onSurface: Color(0xFF1B1B1C),
  );

  return ThemeData.from(
    colorScheme: scheme,
    textTheme: customTextTheme,
  ).copyWith(extensions: [appColors, texts]);
}
