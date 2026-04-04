import 'package:to_let/core/entities/property_comparison.dart';
import 'package:to_let/core/types/result.dart';

abstract class ComparisonRepository {
  Stream<Result<PropertyComparison?>> watchForProperties(
      String propertyAId, String propertyBId);
  Future<Result<PropertyComparison>> getById(String id);
  Future<Result<PropertyComparison>> create(PropertyComparison comparison);
  Future<Result<void>> update(PropertyComparison comparison);
  Future<Result<void>> delete(String id);
}
