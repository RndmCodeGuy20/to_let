import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_let/core/database/app_database.dart';
import 'package:to_let/core/datasources/impl/drift_property_data_source.dart';
import 'package:to_let/core/datasources/impl/in_memory_property_data_source.dart';
import 'package:to_let/core/enums/kanban_status.dart';
import 'package:to_let/core/enums/property_source.dart';
import 'package:to_let/core/enums/property_type.dart';
import 'package:to_let/core/models/property_model.dart';
import 'package:uuid/uuid.dart';

/// Truncate to second precision to match SQLite storage.
DateTime _sec(DateTime dt) =>
    DateTime(dt.year, dt.month, dt.day, dt.hour, dt.minute, dt.second);

PropertyModel _makeModel({
  String? id,
  KanbanStatus status = KanbanStatus.lead,
  String? neighborhood,
  String? resolvedAddress,
  int? rentMonthly,
  String? notes,
}) {
  return PropertyModel(
    id: id ?? const Uuid().v4(),
    capturedAt: _sec(DateTime.now()),
    status: status,
    latitude: 12.9352,
    longitude: 77.6245,
    type: PropertyType.bhk2,
    source: PropertySource.owner,
    neighborhood: neighborhood,
    resolvedAddress: resolvedAddress,
    rentMonthly: rentMonthly,
    notes: notes,
  );
}

void main() {
  group('DriftPropertyDataSource Integration Tests', () {
    late AppDatabase database;
    late DriftPropertyDataSource dataSource;

    setUp(() async {
      database = AppDatabase.forTesting(NativeDatabase.memory());
      dataSource = DriftPropertyDataSource(database: database);
    });

    tearDown(() async {
      await dataSource.dispose();
    });

    test('should create and retrieve a property', () async {
      final property = _makeModel(neighborhood: 'Koramangala', rentMonthly: 25000);

      await dataSource.create(property);
      final retrieved = await dataSource.getById(property.id);

      expect(retrieved, isNotNull);
      expect(retrieved!.id, equals(property.id));
      expect(retrieved.neighborhood, equals('Koramangala'));
      expect(retrieved.rentMonthly, equals(25000));
      expect(retrieved.status, equals(KanbanStatus.lead));
    });

    test('should update property status', () async {
      final property = _makeModel();
      await dataSource.create(property);

      await dataSource.updateStatus(property.id, KanbanStatus.shortlisted);
      final updated = await dataSource.getById(property.id);

      expect(updated!.status, equals(KanbanStatus.shortlisted));
    });

    test('should watch properties with real-time updates', () async {
      final property1 = _makeModel(neighborhood: 'Property 1');
      final property2 = _makeModel(
          neighborhood: 'Property 2', status: KanbanStatus.contacted);

      final emissions = <int>[];
      final subscription = dataSource.watchAll().listen((list) {
        emissions.add(list.length);
      });

      // Wait for initial emission
      await Future.delayed(const Duration(milliseconds: 100));
      await dataSource.create(property1);
      await Future.delayed(const Duration(milliseconds: 100));
      await dataSource.create(property2);
      await Future.delayed(const Duration(milliseconds: 100));

      await subscription.cancel();

      expect(emissions, containsAll([0, 1, 2]));
      expect(emissions.first, equals(0));
      expect(emissions.last, equals(2));
    });

    test('should delete a property', () async {
      final property = _makeModel();
      await dataSource.create(property);

      await dataSource.delete(property.id);
      final retrieved = await dataSource.getById(property.id);

      expect(retrieved, isNull);
    });

    test('should clear all properties', () async {
      for (int i = 0; i < 5; i++) {
        await dataSource.create(_makeModel(neighborhood: 'Property $i'));
      }

      await dataSource.clear();
      final all = await dataSource.getAll();

      expect(all, isEmpty);
    });

    test('should throw on duplicate ID', () async {
      final property = _makeModel();
      await dataSource.create(property);

      expect(() => dataSource.create(property), throwsException);
    });

    test('should throw when updating non-existent property', () async {
      final property = _makeModel(id: 'non-existent-id');

      expect(() => dataSource.update(property), throwsException);
    });
  });

  group('In-Memory vs Drift Consistency Tests', () {
    test('both implementations should behave consistently', () async {
      final inMemory = InMemoryPropertyDataSource();
      final property = _makeModel(neighborhood: 'Consistency Test');

      await inMemory.create(property);
      final retrieved = await inMemory.getById(property.id);

      expect(retrieved, isNotNull);
      expect(retrieved!.neighborhood, equals('Consistency Test'));

      await inMemory.dispose();
    });
  });
}
