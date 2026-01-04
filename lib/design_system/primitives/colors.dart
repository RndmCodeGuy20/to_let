import 'dart:ui';
import 'color_scale.dart';

/// Design System - Primitive Colors
///
/// Core color scales for primary, secondary, neutral, and semantic colors.
/// These are the foundation colors used throughout the design system.
///
/// Usage:
/// ```dart
/// Container(color: DSColors.primary.shade500)
/// Icon(Icons.check, color: DSColors.success.shade600)
/// ```
class DSColors {
  DSColors._();

  // ============================================================================
  // PRIMARY COLORS - Brand identity and main actions
  // ============================================================================

  static const primary = DSColorScale(
    shade50: Color(0xFFEEF2FF),
    shade100: Color(0xFFE0E7FF),
    shade200: Color(0xFFC7D2FE),
    shade300: Color(0xFFA5B4FC),
    shade400: Color(0xFF818CF8),
    shade500: Color(0xFF6366F1), // Base brand color
    shade600: Color(0xFF4F46E5),
    shade700: Color(0xFF4338CA),
    shade800: Color(0xFF3730A3),
    shade900: Color(0xFF312E81),
  );

  // ============================================================================
  // SECONDARY COLORS - Accent and complementary actions
  // ============================================================================

  static const secondary = DSColorScale(
    shade50: Color(0xFFFAF5FF),
    shade100: Color(0xFFF3E8FF),
    shade200: Color(0xFFE9D5FF),
    shade300: Color(0xFFD8B4FE),
    shade400: Color(0xFFC084FC),
    shade500: Color(0xFFA855F7), // Base secondary color
    shade600: Color(0xFF9333EA),
    shade700: Color(0xFF7E22CE),
    shade800: Color(0xFF6B21A8),
    shade900: Color(0xFF581C87),
  );

  // ============================================================================
  // NEUTRAL COLORS - Backgrounds, surfaces, borders, and text
  // ============================================================================

  static const neutral = DSColorScale(
    shade0: Color(0xFFFFFFFF), // Pure white
    shade50: Color(0xFFFAFAFA),
    shade100: Color(0xFFF5F5F5),
    shade200: Color(0xFFE5E5E5),
    shade300: Color(0xFFD4D4D4),
    shade400: Color(0xFFA3A3A3),
    shade500: Color(0xFF737373),
    shade600: Color(0xFF525252),
    shade700: Color(0xFF404040),
    shade800: Color(0xFF262626),
    shade900: Color(0xFF171717),
    shade950: Color(0xFF0A0A0A), // Near black
  );

  // ============================================================================
  // SEMANTIC COLORS - Convey meaning and status
  // ============================================================================

  /// Success states - confirmations, completed actions
  static const success = DSColorScale(
    shade50: Color(0xFFF0FDF4),
    shade100: Color(0xFFDCFCE7),
    shade200: Color(0xFFBBF7D0),
    shade300: Color(0xFF86EFAC),
    shade400: Color(0xFF4ADE80),
    shade500: Color(0xFF22C55E), // Base success color
    shade600: Color(0xFF16A34A),
    shade700: Color(0xFF15803D),
    shade800: Color(0xFF166534),
    shade900: Color(0xFF14532D),
  );

  /// Error/Critical states - errors, destructive actions
  static const error = DSColorScale(
    shade50: Color(0xFFFEF2F2),
    shade100: Color(0xFFFEE2E2),
    shade200: Color(0xFFFECACA),
    shade300: Color(0xFFFCA5A5),
    shade400: Color(0xFFF87171),
    shade500: Color(0xFFEF4444), // Base error color
    shade600: Color(0xFFDC2626),
    shade700: Color(0xFFB91C1C),
    shade800: Color(0xFF991B1B),
    shade900: Color(0xFF7F1D1D),
  );

  /// Warning states - caution, important information
  static const warning = DSColorScale(
    shade50: Color(0xFFFFFBEB),
    shade100: Color(0xFFFEF3C7),
    shade200: Color(0xFFFDE68A),
    shade300: Color(0xFFFCD34D),
    shade400: Color(0xFFFBBF24),
    shade500: Color(0xFFF59E0B), // Base warning color
    shade600: Color(0xFFD97706),
    shade700: Color(0xFFB45309),
    shade800: Color(0xFF92400E),
    shade900: Color(0xFF78350F),
  );

  /// Info states - informational messages, tips
  static const info = DSColorScale(
    shade50: Color(0xFFEFF6FF),
    shade100: Color(0xFFDBEAFE),
    shade200: Color(0xFFBFDBFE),
    shade300: Color(0xFF93C5FD),
    shade400: Color(0xFF60A5FA),
    shade500: Color(0xFF3B82F6), // Base info color
    shade600: Color(0xFF2563EB),
    shade700: Color(0xFF1D4ED8),
    shade800: Color(0xFF1E40AF),
    shade900: Color(0xFF1E3A8A),
  );

  // ============================================================================
  // SPECIAL COLORS - System-level colors
  // ============================================================================

  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const transparent = Color(0x00000000);

  // ============================================================================
  // LEGACY ALIASES - For backward compatibility
  // ============================================================================

  // Grayscale (alias to neutral)
  static Color get gray50 => neutral.shade50;
  static Color get gray100 => neutral.shade100;
  static Color get gray200 => neutral.shade200;
  static Color get gray300 => neutral.shade300;
  static Color get gray400 => neutral.shade400;
  static Color get gray500 => neutral.shade500;
  static Color get gray600 => neutral.shade600;
  static Color get gray700 => neutral.shade700;
  static Color get gray800 => neutral.shade800;
  static Color get gray900 => neutral.shade900;

  // Brand colors (alias to primary)
  static Color get brand50 => primary.shade50;
  static Color get brand100 => primary.shade100;
  static Color get brand200 => primary.shade200;
  static Color get brand300 => primary.shade300;
  static Color get brand400 => primary.shade400;
  static Color get brand500 => primary.shade500;
  static Color get brand600 => primary.shade600;
  static Color get brand700 => primary.shade700;
  static Color get brand800 => primary.shade800;
  static Color get brand900 => primary.shade900;

  // Success (legacy shades)
  static Color get success50 => success.shade50;
  static Color get success500 => success.shade500;
  static Color get success600 => success.shade600;
  static Color get success700 => success.shade700;
  static Color get success900 => success.shade900;

  // Warning (legacy shades)
  static Color get warning50 => warning.shade50;
  static Color get warning500 => warning.shade500;
  static Color get warning600 => warning.shade600;
  static Color get warning700 => warning.shade700;
  static Color get warning900 => warning.shade900;

  // Critical (alias to error)
  static Color get critical50 => error.shade50;
  static Color get critical500 => error.shade500;
  static Color get critical600 => error.shade600;
  static Color get critical700 => error.shade700;
  static Color get critical900 => error.shade900;
}
