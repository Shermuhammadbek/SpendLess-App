import 'package:flutter/material.dart';
import 'package:spendless_app/design_system/colors/app_colors.dart';
import 'package:spendless_app/design_system/style/custom_text_style.dart';
import 'package:spendless_app/design_system/type/app_typography.dart';

ThemeData buildLightTheme() {
  const appColors = AppColors(
    primary: Color(0xFF5A00C8),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFF8138FF),
    onPrimaryContainer: Color(0xFFFFFFFF),
    primaryFixed: Color(0xFFEADDFF),
    onPrimaryFixed: Color(0xFF24005A),
    primaryFixedDim: Color(0xFFEADDFF),
    onPrimaryFixedVariant: Color(0xFF5900C7),
    inversePrimary: Color(0xFFD2BCFF),
    secondary: Color(0xFF5F6200),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFD2E750),
    onSecondaryContainer: Color(0xFF414300),
    secondaryFixed: Color(0xFFE5EA58),
    secondaryFixedDim: Color(0xFFC9CE3E),
    tertiaryContainer: Color(0xFFC4E0F9),
    error: Color(0xFFA40019),
    onError: Color(0xFFFFFFFF),
    success: Color(0xFF29AC08),
    surface: Color(0xFFFCF9F9),
    onSurface: Color(0xFF1B1B1C),
    onSurfaceVariant: Color(0xFF44474B),
    outline: Color(0xFF77777B),
    inverseSurface: Color(0xFF303031),
    inverseOnSurface: Color(0xFFF3F0F0),
    background: Color(0xFFEF7F7F),
    onBackground: Color(0xFF1D1A25),
    surfContainerLowest: Color(0xFFFFFFFF),
    surfContainerLow: Color(0xFFF6F3F3),
    surfContainer: Color(0xFFF0EDED),
    surfContainerHighest: Color(0xFFE4E2E2),
  );

  final texts = AppTypography(
    displayLarge: CustomTextStyle.displayLarge,
    displayMedium: CustomTextStyle.displayMedium,
  );

  final scheme = const ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF5A00C8),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFB138FF),
    onPrimaryContainer: Color(0xFFFFFFFF),
    secondary: Color(0xFF5F6200),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFD2E750),
    onSecondaryContainer: Color(0xFF414300),
    tertiary: Color(0xFF5F6200),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFC4E0F9),
    onTertiaryContainer: Color(0xFF000000),
    error: Color(0xFFA40019),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFFCF9F9),
    onSurface: Color(0xFF1B1B1C),
    onSurfaceVariant: Color(0xFF44474B),
    outline: Color(0xFF77777B),
    inverseSurface: Color(0xFF303031),
    onInverseSurface: Color(0xFFF3F0F0),
    inversePrimary: Color(0xFFD2BCFF),
  );

  return ThemeData.from(
    colorScheme: scheme,
    textTheme: CustomTextStyle.getTextTheme(),
  ).copyWith(extensions: [appColors, texts]);
}


Color customOpacity(Color color, int percent) {
  final alpha = ((percent / 100) * 255).round();

  final rgb = color.value & 0x00FFFFFF;

  final argb = (alpha << 24) | rgb;

  return Color(argb);
}


