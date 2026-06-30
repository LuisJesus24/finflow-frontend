import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const _fontFamily = 'Inter';

  static TextStyle heading(BuildContext context) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: _isDark(context) ? AppColors.darkTextPrimary : AppColors.lightTextPrimary,
      );

  static TextStyle title(BuildContext context) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: _isDark(context) ? AppColors.darkTextPrimary : AppColors.lightTextPrimary,
      );

  static TextStyle body(BuildContext context) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: _isDark(context) ? AppColors.darkTextPrimary : AppColors.lightTextPrimary,
      );

  static TextStyle caption(BuildContext context) => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: _isDark(context) ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
      );

  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;
}