import 'package:drift/drift.dart';
import 'package:to_let/core/database/app_database.dart';
import 'package:to_let/core/datasources/broker_data_source.dart';
import 'package:to_let/core/entities/broker.dart';

class DriftBrokerDataSource implements BrokerDataSource {
  final AppDatabase _db;

  DriftBrokerDataSource({required AppDatabase database}) : _db = database;

  @override
  Stream<List<Broker>> watchAll() {
    return _db.select(_db.brokers).watch().map(
          (rows) => rows.map(_fromRow).toList(),
        );
  }

  @override
  Future<List<Broker>> getAll() async {
    final rows = await _db.select(_db.brokers).get();
    return rows.map(_fromRow).toList();
  }

  @override
  Future<Broker?> getById(String id) async {
    final row = await (_db.select(_db.brokers)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<void> create(Broker broker) async {
    await _db.into(_db.brokers).insert(
          _toCompanion(broker),
          mode: InsertMode.insertOrAbort,
        );
  }

  @override
  Future<void> update(Broker broker) async {
    final rowsAffected = await (_db.update(_db.brokers)
          ..where((t) => t.id.equals(broker.id)))
        .write(_toCompanion(broker));
    if (rowsAffected == 0) throw Exception('Broker not found: ${broker.id}');
  }

  @override
  Future<void> delete(String id) async {
    final rowsAffected =
        await (_db.delete(_db.brokers)..where((t) => t.id.equals(id))).go();
    if (rowsAffected == 0) throw Exception('Broker not found: $id');
  }

  // ── Mappers ───────────────────────────────────────────────────────────────

  Broker _fromRow(BrokerRow row) => Broker(
        id: row.id,
        name: row.name,
        phone: row.phone,
        reliability: row.reliability,
        notes: row.notes,
        addedAt: row.addedAt,
      );

  BrokersCompanion _toCompanion(Broker b) => BrokersCompanion(
        id: Value(b.id),
        name: Value(b.name),
        phone: Value(b.phone),
        reliability: Value(b.reliability),
        notes: Value(b.notes),
        addedAt: Value(b.addedAt),
      );
}
