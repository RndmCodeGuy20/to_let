import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static const _gilroy = 'Gilroy';
  static const _mono   = 'JetBrainsMono';

  static const display = TextStyle(
    fontFamily: _gilroy, fontSize: 28,
    fontWeight: FontWeight.w600, letterSpacing: -0.6,
    color: AppColors.textPrimary, height: 1.1,
  );
  static const heading = TextStyle(
    fontFamily: _gilroy, fontSize: 20,
    fontWeight: FontWeight.w600, letterSpacing: -0.4,
    color: AppColors.textPrimary, height: 1.2,
  );
  static const title = TextStyle(
    fontFamily: _gilroy, fontSize: 15,
    fontWeight: FontWeight.w500, letterSpacing: -0.2,
    color: AppColors.textPrimary, height: 1.3,
  );
  static const titleLarge = TextStyle(
    fontFamily: _gilroy, fontSize: 17,
    fontWeight: FontWeight.w600, letterSpacing: -0.3,
    color: AppColors.textPrimary, height: 1.2,
  );
  static const body = TextStyle(
    fontFamily: _gilroy, fontSize: 13,
    fontWeight: FontWeight.w400, letterSpacing: 0,
    color: AppColors.textSecondary, height: 1.5,
  );
  static const bodyMedium = TextStyle(
    fontFamily: _gilroy, fontSize: 13,
    fontWeight: FontWeight.w500, letterSpacing: 0,
    color: AppColors.textPrimary, height: 1.5,
  );
  static const caption = TextStyle(
    fontFamily: _gilroy, fontSize: 11,
    fontWeight: FontWeight.w500, letterSpacing: 0.04,
    color: AppColors.textTertiary, height: 1.4,
  );
  static const label = TextStyle(
    fontFamily: _gilroy, fontSize: 10,
    fontWeight: FontWeight.w600, letterSpacing: 0.08,
    color: AppColors.textTertiary, height: 1.3,
  );
  static const mono = TextStyle(
    fontFamily: _mono, fontSize: 12,
    fontWeight: FontWeight.w400, letterSpacing: 0,
    color: AppColors.textSecondary, height: 1.4,
  );
  static const monoSmall = TextStyle(
    fontFamily: _mono, fontSize: 10,
    fontWeight: FontWeight.w400, letterSpacing: 0,
    color: AppColors.textTertiary, height: 1.4,
  );
}
