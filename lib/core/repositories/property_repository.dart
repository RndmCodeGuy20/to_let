import '../entities/property.dart';
import '../enums/property_status.dart';
import '../types/result.dart';

/// Repository interface for property operations
/// Uses domain entities and Result type for error handling
abstract class PropertyRepository {
  /// Watch all properties with real-time updates
  Stream<Result<List<Property>>> watchAll();

  /// Get a single property by ID
  Future<Result<Property>> getById(String id);

  /// Get all properties as a one-time fetch
  Future<Result<List<Property>>> getAll();

  /// Create a new property
  Future<Result<Property>> create(Property property);

  /// Update an existing property
  Future<Result<Property>> update(Property property);

  /// Update only the status of a property
  Future<Result<Property>> updateStatus(String id, PropertyStatus status);

  /// Delete a property
  Future<Result<void>> delete(String id);

  /// Clear all properties
  Future<Result<void>> clear();
}
