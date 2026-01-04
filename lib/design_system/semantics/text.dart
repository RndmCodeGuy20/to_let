import 'package:flutter/material.dart';

/// Abstract text color hierarchy for emphasis levels
abstract class DSText {
  Color get primary;
  Color get secondary;
  Color get tertiary;
  Color get disabled;
  Color get inverse;
  Color get brand;
}

/// Light mode text implementation
class DSLightText implements DSText {
  const DSLightText();

  @override
  Color get primary => const Color(0xFF0A0A0A); // Primary text - highest emphasis

  @override
  Color get secondary => const Color(0xFF404040); // Secondary text - medium emphasis

  @override
  Color get tertiary => const Color(0xFF737373); // Tertiary text - low emphasis

  @override
  Color get disabled => const Color(0xFFA3A3A3); // Disabled text

  @override
  Color get inverse => const Color(0xFFFFFFFF); // Text on dark backgrounds

  @override
  Color get brand => const Color(0xFF6366F1); // Brand color text
}

/// Dark mode text implementation
class DSDarkText implements DSText {
  const DSDarkText();

  @override
  Color get primary => const Color(0xFFFAFAFA); // Primary text

  @override
  Color get secondary => const Color(0xFFD4D4D4); // Secondary text

  @override
  Color get tertiary => const Color(0xFF737373); // Tertiary text

  @override
  Color get disabled => const Color(0xFF525252); // Disabled text

  @override
  Color get inverse => const Color(0xFF0A0A0A); // Text on light backgrounds

  @override
  Color get brand => const Color(0xFF6366F1); // Brand color text
}
