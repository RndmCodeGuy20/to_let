import 'dart:async';
import '../models/property_model.dart';
import '../enums/property_status.dart';

/// Abstract data source for property data operations
abstract class PropertyDataSource {
  /// Watch all properties with real-time updates
  Stream<List<PropertyModel>> watchAll();

  /// Get a single property by ID
  Future<PropertyModel?> getById(String id);

  /// Get all properties as a one-time fetch
  Future<List<PropertyModel>> getAll();

  /// Create a new property
  Future<PropertyModel> create(PropertyModel property);

  /// Update an existing property
  Future<PropertyModel> update(PropertyModel property);

  /// Update only the status of a property
  Future<PropertyModel> updateStatus(String id, PropertyStatus status);

  /// Delete a property
  Future<void> delete(String id);

  /// Clear all properties
  Future<void> clear();
}
