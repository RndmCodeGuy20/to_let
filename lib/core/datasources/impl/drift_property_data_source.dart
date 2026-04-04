import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:to_let/core/database/app_database.dart';
import 'package:to_let/core/enums/kanban_status.dart';
import 'package:to_let/core/models/property_model.dart';
import 'package:to_let/core/utils/app_logger.dart';
import 'package:to_let/core/datasources/property_data_source.dart';

class DriftPropertyDataSource implements PropertyDataSource {
  final AppDatabase _db;

  DriftPropertyDataSource({required AppDatabase database}) : _db = database;

  // ── Streams ───────────────────────────────────────────────────────────────

  @override
  Stream<List<PropertyModel>> watchAll() {
    return _db.select(_db.properties).watch().map(
          (rows) => rows.map(_fromRow).toList(),
        );
  }

  @override
  Stream<List<PropertyModel>> watchByStatus(KanbanStatus status) {
    return (_db.select(_db.properties)
          ..where((t) => t.status.equals(status.index)))
        .watch()
        .map((rows) => rows.map(_fromRow).toList());
  }

  // ── Reads ─────────────────────────────────────────────────────────────────

  @override
  Future<List<PropertyModel>> getAll() async {
    final rows = await _db.select(_db.properties).get();
    return rows.map(_fromRow).toList();
  }

  @override
  Future<PropertyModel?> getById(String id) async {
    AppLogger.info('[DriftPropertyDataSource] getById() called for id: $id');
    final row = await (_db.select(_db.properties)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    AppLogger.info('[DriftPropertyDataSource] Property found: $id');
    return _fromRow(row);
  }

  // ── Writes ────────────────────────────────────────────────────────────────

  @override
  Future<void> create(PropertyModel model) async {
    AppLogger.info(
        '[DriftPropertyDataSource] create() called for id: ${model.id}');
    try {
      await _db
          .into(_db.properties)
          .insert(_toCompanion(model), mode: InsertMode.insertOrAbort);
      AppLogger.info(
          '[DriftPropertyDataSource] Property created successfully: ${model.id}');
    } catch (e, st) {
      AppLogger.error('[DriftPropertyDataSource] Error in create()', e, st);
      if (e.toString().contains('UNIQUE constraint')) {
        throw Exception('Property with id ${model.id} already exists');
      }
      rethrow;
    }
  }

  @override
  Future<void> update(PropertyModel model) async {
    AppLogger.info(
        '[DriftPropertyDataSource] update() called for id: ${model.id}');
    final rowsAffected = await (_db.update(_db.properties)
          ..where((t) => t.id.equals(model.id)))
        .write(_toCompanion(model));
    if (rowsAffected == 0) {
      throw Exception('Property not found: ${model.id}');
    }
    AppLogger.info(
        '[DriftPropertyDataSource] Property updated successfully: ${model.id}');
  }

  @override
  Future<void> updateStatus(String id, KanbanStatus status) async {
    AppLogger.info(
        '[DriftPropertyDataSource] updateStatus() called for id: $id');
    final rowsAffected = await (_db.update(_db.properties)
          ..where((t) => t.id.equals(id)))
        .write(PropertiesCompanion(status: Value(status)));
    if (rowsAffected == 0) {
      throw Exception('Property not found: $id');
    }
  }

  @override
  Future<void> delete(String id) async {
    AppLogger.info('[DriftPropertyDataSource] delete() called for id: $id');
    final rowsAffected =
        await (_db.delete(_db.properties)..where((t) => t.id.equals(id))).go();
    if (rowsAffected == 0) {
      throw Exception('Property not found: $id');
    }
  }

  @override
  Future<void> clear() async {
    await _db.delete(_db.properties).go();
  }

  @override
  Future<void> dispose() async {
    AppLogger.info('[DriftPropertyDataSource] Disposing');
    await _db.close();
  }

  // ── Row mappers ───────────────────────────────────────────────────────────

  PropertyModel _fromRow(PropertyRow row) {
    List<String> photoUris = const [];
    try {
      photoUris = List<String>.from(jsonDecode(row.photoUris));
    } catch (_) {}

    return PropertyModel(
      id: row.id,
      brokerId: row.brokerId,
      latitude: row.latitude,
      longitude: row.longitude,
      resolvedAddress: row.resolvedAddress,
      neighborhood: row.neighborhood,
      type: row.type,
      source: row.source,
      photoUris: photoUris,
      ownerName: row.ownerName,
      ownerPhone: row.ownerPhone,
      rentMonthly: row.rentMonthly,
      deposit: row.deposit,
      maintenance: row.maintenance,
      miscellaneous: row.miscellaneous,
      hasParking: row.hasParking,
      hasPowerBackup: row.hasPowerBackup,
      hasCctv: row.hasCctv,
      isPetFriendly: row.isPetFriendly,
      facing: row.facing,
      furnishing: row.furnishing,
      balconies: row.balconies,
      status: row.status,
      floorNumber: row.floorNumber,
      addressResolved: row.addressResolved,
      phoneExtracted: row.phoneExtracted,
      rentExtracted: row.rentExtracted,
      capturedAt: row.capturedAt,
      lastContactedAt: row.lastContactedAt,
      notes: row.notes,
      distanceKm: row.distanceKm,
    );
  }

  PropertiesCompanion _toCompanion(PropertyModel m) => PropertiesCompanion(
        id: Value(m.id),
        brokerId: Value(m.brokerId),
        latitude: Value(m.latitude),
        longitude: Value(m.longitude),
        resolvedAddress: Value(m.resolvedAddress),
        neighborhood: Value(m.neighborhood),
        type: Value(m.type),
        source: Value(m.source),
        photoUris: Value(jsonEncode(m.photoUris)),
        ownerName: Value(m.ownerName),
        ownerPhone: Value(m.ownerPhone),
        rentMonthly: Value(m.rentMonthly),
        deposit: Value(m.deposit),
        maintenance: Value(m.maintenance),
        miscellaneous: Value(m.miscellaneous),
        hasParking: Value(m.hasParking),
        hasPowerBackup: Value(m.hasPowerBackup),
        hasCctv: Value(m.hasCctv),
        isPetFriendly: Value(m.isPetFriendly),
        facing: Value(m.facing),
        furnishing: Value(m.furnishing),
        balconies: Value(m.balconies),
        status: Value(m.status),
        floorNumber: Value(m.floorNumber),
        addressResolved: Value(m.addressResolved),
        phoneExtracted: Value(m.phoneExtracted),
        rentExtracted: Value(m.rentExtracted),
        capturedAt: Value(m.capturedAt),
        lastContactedAt: Value(m.lastContactedAt),
        notes: Value(m.notes),
        distanceKm: Value(m.distanceKm),
      );
}
