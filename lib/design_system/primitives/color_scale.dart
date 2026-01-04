import 'dart:ui';

/// A complete color scale from 50 (lightest) to 900 (darkest)
///
/// Provides a consistent way to organize color shades with optional
/// shade0 (pure white) and shade950 (near black) for extended ranges.
class DSColorScale {
  final Color shade0;
  final Color shade50;
  final Color shade100;
  final Color shade200;
  final Color shade300;
  final Color shade400;
  final Color shade500;
  final Color shade600;
  final Color shade700;
  final Color shade800;
  final Color shade900;
  final Color shade950;

  const DSColorScale({
    this.shade0 = const Color(0x00000000),
    required this.shade50,
    required this.shade100,
    required this.shade200,
    required this.shade300,
    required this.shade400,
    required this.shade500,
    required this.shade600,
    required this.shade700,
    required this.shade800,
    required this.shade900,
    this.shade950 = const Color(0x00000000),
  });

  /// Get the base/default color (shade500)
  Color get base => shade500;
}
