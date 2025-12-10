// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color primaryFixed;
  final Color primaryContainer;
  final Color secondaryFixed;
  final Color surface;

  const AppColors({
    required this.primaryContainer,
    required this.primaryFixed,
    required this.secondaryFixed,
    required this.surface,
  });

  @override
  AppColors lerp(covariant ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primaryContainer: Color.lerp(
        primaryContainer,
        other.primaryContainer,
        t,
      )!,
      primaryFixed: primaryFixed,
      secondaryFixed: secondaryFixed,
      surface: surface,
    );
  }

  @override
  AppColors copyWith({
    Color? primaryFixed,
    Color? primaryContainer,

    Color? secondaryFixed,
    Color? surface,
  }) {
    return AppColors(
      primaryFixed: primaryFixed ?? this.primaryFixed,
      primaryContainer: primaryContainer ?? this.primaryContainer,

      secondaryFixed: secondaryFixed ?? this.secondaryFixed,
      surface: surface ?? this.surface,
    );
  }
}
