enum PropertyType { bhk1, bhk2, bhk3, bhk4plus, independent, unknown }

extension PropertyTypeX on PropertyType {
  String get label => switch (this) {
    PropertyType.bhk1        => '1 BHK',
    PropertyType.bhk2        => '2 BHK',
    PropertyType.bhk3        => '3 BHK',
    PropertyType.bhk4plus    => '4+ BHK',
    PropertyType.independent => 'Independent',
    PropertyType.unknown     => 'Unknown',
  };
}
