import 'dart:ui';

/// Abstract surface color hierarchy for depth and elevation
abstract class DSSurface {
  Color get lowest;
  Color get low;
  Color get base;
  Color get high;
  Color get highest;
  Color get inverse;
}

/// Light mode surface implementation
class DSLightSurface implements DSSurface {
  const DSLightSurface();

  @override
  Color get lowest => const Color(0xFFD4D4D8); // Base background

  @override
  Color get low => const Color(0xFFE4E4E7); // Slightly elevated cards

  @override
  Color get base => const Color(0xFFF4F4F5); // More elevated elements

  @override
  Color get high => const Color(0xFFFAFAFA); // Borders, dividers

  @override
  Color get highest => const Color(0xFFFFFFFF); // Subtle emphasis

  @override
  Color get inverse => const Color(0xFF0A0A0A); // Dark inverse
}

/// Dark mode surface implementation
class DSDarkSurface implements DSSurface {
  const DSDarkSurface();

  @override
  Color get lowest => const Color(0xFF0A0A0A); // Base background

  @override
  Color get low => const Color(0xFF171717); // Slightly elevated cards

  @override
  Color get base => const Color(0xFF262626); // More elevated elements

  @override
  Color get high => const Color(0xFF404040); // Borders, dividers

  @override
  Color get highest => const Color(0xFF525252); // Subtle emphasis

  @override
  Color get inverse => const Color(0xFFFFFFFF); // Light inverse
}
