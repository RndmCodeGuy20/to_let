import 'dart:async';
import 'dart:convert';
import 'package:drift/drift.dart';
import '../../database/app_database.dart';
import '../../enums/property_status.dart';
import '../../models/property_model.dart';
import '../../utils/app_logger.dart';
import '../property_data_source.dart';

/// Drift-based implementation of PropertyDataSource for persistent local storage
class DriftPropertyDataSource implements PropertyDataSource {
  final AppDatabase _database;

  DriftPropertyDataSource({required AppDatabase database})
    : _database = database;

  @override
  Stream<List<PropertyModel>> watchAll() {
    AppLogger.info('[DriftPropertyDataSource] watchAll() - Setting up stream');

    return _database.select(_database.properties).watch().map((rows) {
      AppLogger.debug(
        '[DriftPropertyDataSource] Stream emitted ${rows.length} properties',
      );
      return rows.map(_propertyFromDrift).toList();
    });
  }

  @override
  Future<List<PropertyModel>> getAll() async {
    AppLogger.info('[DriftPropertyDataSource] getAll() called');

    try {
      final rows = await _database.select(_database.properties).get();
      final properties = rows.map(_propertyFromDrift).toList();

      AppLogger.info(
        '[DriftPropertyDataSource] Retrieved ${properties.length} properties',
      );
      return properties;
    } catch (e, st) {
      AppLogger.error('[DriftPropertyDataSource] Error in getAll()', e, st);
      rethrow;
    }
  }

  @override
  Future<PropertyModel?> getById(String id) async {
    AppLogger.info('[DriftPropertyDataSource] getById() called for id: $id');

    try {
      final query = _database.select(_database.properties)
        ..where((tbl) => tbl.id.equals(id));

      final row = await query.getSingleOrNull();

      if (row == null) {
        AppLogger.warning('[DriftPropertyDataSource] Property not found: $id');
        return null;
      }

      AppLogger.info('[DriftPropertyDataSource] Property found: $id');
      return _propertyFromDrift(row);
    } catch (e, st) {
      AppLogger.error('[DriftPropertyDataSource] Error in getById()', e, st);
      rethrow;
    }
  }

  @override
  Future<PropertyModel> create(PropertyModel property) async {
    AppLogger.info(
      '[DriftPropertyDataSource] create() called for id: ${property.id}',
    );

    try {
      final companion = _propertyToCompanion(property);

      await _database
          .into(_database.properties)
          .insert(companion, mode: InsertMode.insertOrAbort);

      AppLogger.info(
        '[DriftPropertyDataSource] Property created successfully: ${property.id}',
      );
      return property;
    } catch (e, st) {
      AppLogger.error('[DriftPropertyDataSource] Error in create()', e, st);
      if (e.toString().contains('UNIQUE constraint')) {
        throw Exception('Property with id ${property.id} already exists');
      }
      rethrow;
    }
  }

  @override
  Future<PropertyModel> update(PropertyModel property) async {
    AppLogger.info(
      '[DriftPropertyDataSource] update() called for id: ${property.id}',
    );

    try {
      // Ensure updatedAt is set
      final updatedProperty = property.copyWith(updatedAt: DateTime.now());
      final companion = _propertyToCompanion(updatedProperty);

      final rowsAffected = await (_database.update(
        _database.properties,
      )..where((tbl) => tbl.id.equals(property.id))).write(companion);

      if (rowsAffected == 0) {
        throw Exception('Property not found: ${property.id}');
      }

      AppLogger.info(
        '[DriftPropertyDataSource] Property updated successfully: ${property.id}',
      );
      return updatedProperty;
    } catch (e, st) {
      AppLogger.error('[DriftPropertyDataSource] Error in update()', e, st);
      rethrow;
    }
  }

  @override
  Future<PropertyModel> updateStatus(String id, PropertyStatus status) async {
    AppLogger.info(
      '[DriftPropertyDataSource] updateStatus() called for id: $id, status: ${status.name}',
    );

    try {
      final now = DateTime.now();

      final rowsAffected =
          await (_database.update(
            _database.properties,
          )..where((tbl) => tbl.id.equals(id))).write(
            PropertiesCompanion(status: Value(status), updatedAt: Value(now)),
          );

      if (rowsAffected == 0) {
        throw Exception('Property not found: $id');
      }

      // Fetch and return the updated property
      final updated = await getById(id);
      if (updated == null) {
        throw Exception('Failed to retrieve updated property: $id');
      }

      AppLogger.info(
        '[DriftPropertyDataSource] Status updated successfully: $id -> ${status.name}',
      );
      return updated;
    } catch (e, st) {
      AppLogger.error(
        '[DriftPropertyDataSource] Error in updateStatus()',
        e,
        st,
      );
      rethrow;
    }
  }

  @override
  Future<void> delete(String id) async {
    AppLogger.info('[DriftPropertyDataSource] delete() called for id: $id');

    try {
      final rowsAffected = await (_database.delete(
        _database.properties,
      )..where((tbl) => tbl.id.equals(id))).go();

      if (rowsAffected == 0) {
        throw Exception('Property not found: $id');
      }

      AppLogger.info('[DriftPropertyDataSource] Property deleted: $id');
    } catch (e, st) {
      AppLogger.error('[DriftPropertyDataSource] Error in delete()', e, st);
      rethrow;
    }
  }

  @override
  Future<void> clear() async {
    AppLogger.info('[DriftPropertyDataSource] clear() called');

    try {
      await _database.delete(_database.properties).go();
      AppLogger.info('[DriftPropertyDataSource] All properties cleared');
    } catch (e, st) {
      AppLogger.error('[DriftPropertyDataSource] Error in clear()', e, st);
      rethrow;
    }
  }

  /// Converts a Drift Property row to PropertyModel
  PropertyModel _propertyFromDrift(Property row) {
    List<String>? additionalPhotos;
    if (row.additionalPhotos != null) {
      try {
        additionalPhotos = List<String>.from(jsonDecode(row.additionalPhotos!));
      } catch (e) {
        AppLogger.warning(
          '[DriftPropertyDataSource] Failed to parse additionalPhotos: $e',
        );
        additionalPhotos = null;
      }
    }

    return PropertyModel(
      id: row.id,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      status: row.status,
      primaryImagePath: row.primaryImagePath,
      additionalPhotos: additionalPhotos,
      title: row.title,
      address: row.address,
      ownerName: row.ownerName,
      ownerPhone: row.ownerPhone,
      rent: row.rent,
      financialDetails: row.financialDetails,
      notes: row.notes,
    );
  }

  /// Converts PropertyModel to PropertiesCompanion for database operations
  PropertiesCompanion _propertyToCompanion(PropertyModel property) {
    String? additionalPhotosJson;
    if (property.additionalPhotos != null &&
        property.additionalPhotos!.isNotEmpty) {
      additionalPhotosJson = jsonEncode(property.additionalPhotos);
    }

    return PropertiesCompanion(
      id: Value(property.id),
      createdAt: Value(property.createdAt),
      updatedAt: Value(property.updatedAt),
      status: Value(property.status),
      primaryImagePath: Value(property.primaryImagePath),
      additionalPhotos: Value(additionalPhotosJson),
      title: Value(property.title),
      address: Value(property.address),
      ownerName: Value(property.ownerName),
      ownerPhone: Value(property.ownerPhone),
      rent: Value(property.rent),
      financialDetails: Value(property.financialDetails),
      notes: Value(property.notes),
    );
  }

  /// Clean up resources
  Future<void> dispose() async {
    AppLogger.info('[DriftPropertyDataSource] Disposing');
    await _database.close();
  }
}
