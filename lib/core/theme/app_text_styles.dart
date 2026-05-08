import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  // Display Styles
  static const displayLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 40 / 32,
    letterSpacing: -0.02 * 32,
    fontFamily: 'Spline Sans',
    color: AppColors.onSurface,
  );

  // Headline Styles
  static const headlineMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 32 / 24,
    letterSpacing: -0.01 * 24,
    fontFamily: 'Spline Sans',
    color: AppColors.onSurface,
  );

  // Title Styles
  static const titleSmall = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
    fontFamily: 'Lexend',
    color: AppColors.onSurface,
  );

  // Body Styles
  static const bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    fontFamily: 'Lexend',
    color: AppColors.onSurface,
  );

  static const bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    fontFamily: 'Lexend',
    color: AppColors.onSurface,
  );

  // Label Styles
  static const labelBold = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    fontFamily: 'Lexend',
    color: AppColors.onSurfaceVariant,
  );

  // Legacy styles for backward compatibility
  static const display = TextStyle(
    fontSize: 32,
    height: 1.25,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryContainer,
  );

  static const headline = TextStyle(
    fontSize: 24,
    height: 1.33,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryContainer,
  );

  static const title = TextStyle(
    fontSize: 18,
    height: 1.33,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
  );

  static const body = TextStyle(
    fontSize: 16,
    height: 1.5,
    color: AppColors.onSurface,
  );

  static const bodyMuted = TextStyle(
    fontSize: 14,
    height: 1.43,
    color: AppColors.onSurfaceVariant,
  );

  static const label = TextStyle(
    fontSize: 12,
    height: 1.33,
    color: AppColors.onSurfaceVariant,
  );
}