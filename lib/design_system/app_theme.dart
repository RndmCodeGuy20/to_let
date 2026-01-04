import 'primitives/colors.dart';
import 'primitives/overlays.dart';
import 'semantics/surfaces.dart';
import 'semantics/text.dart';
import 'semantics/borders.dart';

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
