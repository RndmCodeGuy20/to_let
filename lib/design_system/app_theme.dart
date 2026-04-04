import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'primitives/colors.dart';
import 'primitives/overlays.dart';
import 'semantics/surfaces.dart';
import 'semantics/text.dart';
import 'semantics/borders.dart';
import 'tokens/app_colors.dart';
import 'tokens/app_typography.dart';
import 'tokens/app_radius.dart';

// Export components for easy access
export 'components/app_toast.dart';

/// Design System tokens for light and dark themes
///
/// Provides centralized access to colors, surfaces, text, and borders
/// organized by theme mode.
class DSTokens {
  final DSSurface surface;
  final DSText text;
  final DSBorder border;

  const DSTokens({
    required this.surface,
    required this.text,
    required this.border,
  });

  /// Light theme tokens
  factory DSTokens.light() => const DSTokens(
    surface: DSLightSurface(),
    text: DSLightText(),
    border: DSLightBorder(),
  );

  /// Dark theme tokens
  factory DSTokens.dark() => const DSTokens(
    surface: DSDarkSurface(),
    text: DSDarkText(),
    border: DSDarkBorder(),
  );
}

/// Theme mode enumeration
enum AppThemeMode { light, dark, system }

/// Theme state containing mode and design tokens
class ThemeState {
  final AppThemeMode mode;
  final DSTokens tokens;

  const ThemeState({required this.mode, required this.tokens});

  /// Create a copy with optional overrides
  ThemeState copyWith({AppThemeMode? mode, DSTokens? tokens}) {
    return ThemeState(mode: mode ?? this.mode, tokens: tokens ?? this.tokens);
  }
}

/// Convenient access to the current design system
class DesignSystem {
  DesignSystem._();

  /// Primary color scale
  static const primary = DSColors.primary;

  /// Secondary color scale
  static const secondary = DSColors.secondary;

  /// Neutral/Grayscale colors
  static const neutral = DSColors.neutral;

  /// Success color scale
  static const success = DSColors.success;

  /// Error/Critical color scale
  static const error = DSColors.error;

  /// Warning color scale
  static const warning = DSColors.warning;

  /// Info color scale
  static const info = DSColors.info;

  /// Overlay colors
  static const overlay = DSOverlays.standard;

  /// Special colors
  static const white = DSColors.white;
  static const black = DSColors.black;
  static const transparent = DSColors.transparent;
}

/// New design system theme — use AppTheme.dark in MaterialApp
class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.dark(
      surface: AppColors.surface,
      primary: AppColors.accent,
      secondary: AppColors.accentMid,
      error: AppColors.danger,
    ),
    fontFamily: 'Gilroy',
    textTheme: const TextTheme(
      displayLarge: AppTypography.display,
      headlineMedium: AppTypography.heading,
      titleMedium: AppTypography.title,
      bodyMedium: AppTypography.body,
      labelSmall: AppTypography.caption,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bg,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      titleTextStyle: AppTypography.heading,
      iconTheme: IconThemeData(color: AppColors.textPrimary, size: 20),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.borderLg,
        side: const BorderSide(color: AppColors.border, width: 0.5),
      ),
      margin: EdgeInsets.zero,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.border,
      thickness: 0.5,
      space: 0,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.surface,
      modalBackgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: AppRadius.xl),
      ),
      dragHandleColor: AppColors.borderSub,
      dragHandleSize: Size(40, 4),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(builders: {}),
  );
}
