import 'dart:ui';

/// Abstract border color hierarchy for visual separation
abstract class DSBorder {
  Color get subtle;
  Color get default_;
  Color get strong;
}

/// Light mode border implementation
class DSLightBorder implements DSBorder {
  const DSLightBorder();

  @override
  Color get subtle => const Color(0xFFE5E5E5); // Subtle dividers

  @override
  Color get default_ => const Color(0xFFD4D4D4); // Default borders

  @override
  Color get strong => const Color(0xFFA3A3A3); // Emphasized borders
}

/// Dark mode border implementation
class DSDarkBorder implements DSBorder {
  const DSDarkBorder();

  @override
  Color get subtle => const Color(0xFF262626); // Subtle dividers

  @override
  Color get default_ => const Color(0xFF404040); // Default borders

  @override
  Color get strong => const Color(0xFF525252); // Emphasized borders
}
