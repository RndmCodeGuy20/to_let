import 'package:drift/drift.dart';
import 'package:to_let/core/database/app_database.dart';
import 'package:to_let/core/datasources/comparison_data_source.dart';
import 'package:to_let/core/entities/property_comparison.dart';

class DriftComparisonDataSource implements ComparisonDataSource {
  final AppDatabase _db;

  DriftComparisonDataSource({required AppDatabase database}) : _db = database;

  @override
  Stream<PropertyComparison?> watchForProperties(
      String propertyAId, String propertyBId) {
    return (_db.select(_db.comparisons)
          ..where((t) =>
              t.propertyAId.equals(propertyAId) &
              t.propertyBId.equals(propertyBId)))
        .watchSingleOrNull()
        .asyncMap((row) async {
      if (row == null) return null;
      return _fromRow(row);
    });
  }

  @override
  Future<PropertyComparison?> getById(String id) async {
    final row = await (_db.select(_db.comparisons)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _fromRow(row);
  }

  @override
  Future<void> create(PropertyComparison comparison) async {
    await _db.into(_db.comparisons).insert(
          _toCompanion(comparison),
          mode: InsertMode.insertOrAbort,
        );
    for (final note in comparison.notes) {
      await _db.into(_db.comparisonNotes).insert(
            ComparisonNotesCompanion(
              id: Value(note.id),
              comparisonId: Value(note.comparisonId),
              noteText: Value(note.text),
              target: Value(note.target),
              createdAt: Value(note.createdAt),
            ),
          );
    }
  }

  @override
  Future<void> update(PropertyComparison comparison) async {
    final rowsAffected = await (_db.update(_db.comparisons)
          ..where((t) => t.id.equals(comparison.id)))
        .write(_toCompanion(comparison));
    if (rowsAffected == 0) {
      throw Exception('Comparison not found: ${comparison.id}');
    }
  }

  @override
  Future<void> delete(String id) async {
    await (_db.delete(_db.comparisonNotes)
          ..where((t) => t.comparisonId.equals(id)))
        .go();
    await (_db.delete(_db.comparisons)..where((t) => t.id.equals(id))).go();
  }

  // ── Mappers ───────────────────────────────────────────────────────────────

  Future<PropertyComparison> _fromRow(ComparisonRow row) async {
    final noteRows = await (_db.select(_db.comparisonNotes)
          ..where((t) => t.comparisonId.equals(row.id)))
        .get();
    final notes = noteRows
        .map((n) => ComparisonNote(
              id: n.id,
              comparisonId: n.comparisonId,
              text: n.noteText,
              target: n.target,
              createdAt: n.createdAt,
            ))
        .toList();

    return PropertyComparison(
      id: row.id,
      propertyAId: row.propertyAId,
      propertyBId: row.propertyBId,
      notes: notes,
      verdict: row.verdict,
      createdAt: row.createdAt,
    );
  }

  ComparisonsCompanion _toCompanion(PropertyComparison c) =>
      ComparisonsCompanion(
        id: Value(c.id),
        propertyAId: Value(c.propertyAId),
        propertyBId: Value(c.propertyBId),
        verdict: Value(c.verdict),
        createdAt: Value(c.createdAt),
      );
}
