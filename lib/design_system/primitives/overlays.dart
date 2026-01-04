import 'dart:ui';

/// Overlay colors with alpha transparency for dialogs, modals, and scrim effects
class DSOverlay {
  final Color light10;
  final Color light20;
  final Color light50;
  final Color dark10;
  final Color dark20;
  final Color dark50;

  const DSOverlay({
    required this.light10,
    required this.light20,
    required this.light50,
    required this.dark10,
    required this.dark20,
    required this.dark50,
  });
}

/// Pre-defined overlay colors for light and dark modes
class DSOverlays {
  DSOverlays._();

  static const standard = DSOverlay(
    light10: Color(0x1A000000), // 10% black
    light20: Color(0x33000000), // 20% black
    light50: Color(0x80000000), // 50% black
    dark10: Color(0x1AFFFFFF), // 10% white
    dark20: Color(0x33FFFFFF), // 20% white
    dark50: Color(0x80FFFFFF), // 50% white
  );
}
