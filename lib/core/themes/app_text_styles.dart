import 'package:flutter/material.dart';
import 'package:kotoba_app/core/themes/app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String _fontFamily = 'PlusJakartaSans';

  /// s30, l36, bold
  static const TextStyle s30Bold = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 30,
    height: 36 / 30,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  /// s20, l28, bold
  static const TextStyle s20Bold = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  /// s18, l28, bold
  static const TextStyle s18Bold = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 18,
    height: 28 / 18,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  /// s16, l24, bold
  static const TextStyle s16Bold = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  /// s16, l24, medium
  static const TextStyle s16Medium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
  );

  /// s14, l20, medium
  static const TextStyle s14Medium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
  );

  /// s14, l16, bold
  static const TextStyle s14Bold = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    height: 16 / 14,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  /// s12, l16, medium
  static const TextStyle s12Medium = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
  );

  /// s12, l16, bold
  static const TextStyle s12Bold = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );
}
