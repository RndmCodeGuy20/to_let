import 'package:to_let/core/entities/property_comparison.dart';

abstract class ComparisonDataSource {
  Stream<PropertyComparison?> watchForProperties(
      String propertyAId, String propertyBId);
  Future<PropertyComparison?> getById(String id);
  Future<void> create(PropertyComparison comparison);
  Future<void> update(PropertyComparison comparison);
  Future<void> delete(String id);
}
