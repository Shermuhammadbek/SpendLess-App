import 'package:flutter/material.dart';

class CustomTextStyle {
  static const String _fontFamily = 'Figtree';

  // Exmple text style
  static const TextStyle _baseStyle = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: FontWeight.normal,
    decoration: TextDecoration.none,
  );

  static final TextStyle displayLarge = _baseStyle.copyWith(
    fontSize: 45,
    height: 52 / 45,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle displayMedium = _baseStyle.copyWith(
    fontSize: 36,
    height: 36 / 44,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle headlineLarge = _baseStyle.copyWith(
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle headlineMedium = _baseStyle.copyWith(
    fontSize: 28,
    height: 34 / 28,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle titleLarge = _baseStyle.copyWith(
    fontSize: 20,
    height: 26 / 20,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle titleMedium = _baseStyle.copyWith(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle titleSmall = _baseStyle.copyWith(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle labelMedium = _baseStyle.copyWith(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle labelSmall = _baseStyle.copyWith(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle bodyMedium = _baseStyle.copyWith(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle bodySmall = _baseStyle.copyWith(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle bodyXSmall = _baseStyle.copyWith(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
  );


  static TextTheme getTextTheme() {
    return TextTheme(
      displayLarge: displayLarge,
      displayMedium: displayMedium,
      
      headlineLarge: headlineLarge,
      headlineMedium: headlineMedium,
      
      titleLarge: titleLarge,
      titleMedium: titleMedium,
      titleSmall: titleSmall,
      
      labelLarge: labelMedium,
      labelMedium: labelMedium,
      labelSmall: labelSmall,
      
      bodyLarge: bodyMedium,
      bodyMedium: bodyMedium,
      bodySmall: bodySmall,
    );
  }
}