import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTypography {
  static const headingFamily = 'Plus Jakarta Sans';
  static const bodyFamily = 'Inter';
  static const brand = TextStyle(
    fontFamily: headingFamily,
    fontSize: 18,
    letterSpacing: 3,
    color: AppColors.brand,
  );
  static const appBarBrand = TextStyle(
    fontFamily: headingFamily,
    letterSpacing: 3,
    color: AppColors.brand,
  );
  static const sectionTitle = TextStyle(
    fontFamily: headingFamily,
    fontSize: 14,
    color: AppColors.primary,
  );
  static const display = TextStyle(
    fontFamily: headingFamily,
    fontSize: 24,
    height: 1.2,
    fontWeight: FontWeight.w700,
  );
  static const body = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 14,
    height: 1.5,
  );
  static const label = TextStyle(
    fontFamily: headingFamily,
    fontSize: 14,
    height: 1.3,
    fontWeight: FontWeight.w600,
  );
  static const search = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 14,
    height: 1.5,
  );
  static const textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: headingFamily,
      fontSize: 32,
      height: 1.2,
      fontWeight: FontWeight.w800,
    ),
    displayMedium: TextStyle(
      fontFamily: headingFamily,
      fontSize: 28,
      height: 1.2,
      fontWeight: FontWeight.w700,
    ),
    displaySmall: display,
    headlineLarge: TextStyle(
      fontFamily: headingFamily,
      fontSize: 26,
      height: 1.2,
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: TextStyle(
      fontFamily: headingFamily,
      fontSize: 22,
      height: 1.25,
      fontWeight: FontWeight.w700,
    ),
    headlineSmall: display,
    titleLarge: TextStyle(
      fontFamily: headingFamily,
      fontSize: 22,
      height: 1.25,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: TextStyle(
      fontFamily: headingFamily,
      fontSize: 16,
      height: 1.3,
      fontWeight: FontWeight.w600,
    ),
    titleSmall: label,
    bodyLarge: TextStyle(fontFamily: bodyFamily, fontSize: 16, height: 1.5),
    bodyMedium: body,
    bodySmall: TextStyle(fontFamily: bodyFamily, fontSize: 13, height: 1.4),
    labelLarge: TextStyle(
      fontFamily: headingFamily,
      fontSize: 15,
      height: 1.3,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: TextStyle(
      fontFamily: bodyFamily,
      fontSize: 14,
      height: 1.4,
      fontWeight: FontWeight.w500,
    ),
    labelSmall: TextStyle(
      fontFamily: bodyFamily,
      fontSize: 12,
      height: 1.3,
      fontWeight: FontWeight.w500,
    ),
  );
}
