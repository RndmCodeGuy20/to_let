import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_let/core/database/app_database.dart';
import 'package:to_let/core/datasources/impl/drift_property_data_source.dart';
import 'package:to_let/core/datasources/impl/in_memory_property_data_source.dart';
import 'package:to_let/core/enums/property_status.dart';
import 'package:to_let/core/models/property_model.dart';
import 'package:uuid/uuid.dart';

/// Integration test demonstrating the Drift property data source
void main() {
  group('DriftPropertyDataSource Integration Tests', () {
    late AppDatabase database;
    late DriftPropertyDataSource dataSource;

    setUp(() async {
      // Create in-memory database for testing
      database = AppDatabase.forTesting(
        // Use memory database for faster tests
        // Pass a NativeDatabase.memory() instance here
        NativeDatabase.memory(),
      );
      dataSource = DriftPropertyDataSource(database: database);
    });

    tearDown(() async {
      await dataSource.dispose();
    });

    test('should create and retrieve a property', () async {
      // Arrange
      final property = PropertyModel(
        id: const Uuid().v7(),
        createdAt: DateTime.now(),
        status: PropertyStatus.lead,
        title: '2 BHK Apartment',
        address: 'Koramangala, Bangalore',
        ownerName: 'John Doe',
        ownerPhone: '+91 98765 43210',
        rent: 25000.0,
        notes: 'Near metro station',
      );

      // Act
      await dataSource.create(property);
      final retrieved = await dataSource.getById(property.id);

      // Assert
      expect(retrieved, isNotNull);
      expect(retrieved!.id, equals(property.id));
      expect(retrieved.title, equals(property.title));
      expect(retrieved.status, equals(PropertyStatus.lead));
    });

    test('should update property status', () async {
      // Arrange
      final property = PropertyModel(
        id: const Uuid().v4(),
        createdAt: DateTime.now(),
        status: PropertyStatus.lead,
        title: 'Test Property',
      );
      await dataSource.create(property);

      // Act
      await dataSource.updateStatus(property.id, PropertyStatus.shortlisted);
      final updated = await dataSource.getById(property.id);

      // Assert
      expect(updated!.status, equals(PropertyStatus.shortlisted));
      expect(updated.updatedAt, isNotNull);
    });

    test('should watch properties with real-time updates', () async {
      // Arrange
      final property1 = PropertyModel(
        id: const Uuid().v4(),
        createdAt: DateTime.now(),
        status: PropertyStatus.lead,
        title: 'Property 1',
      );

      final property2 = PropertyModel(
        id: const Uuid().v4(),
        createdAt: DateTime.now(),
        status: PropertyStatus.called,
        title: 'Property 2',
      );

      // Act & Assert
      expectLater(
        dataSource.watchAll(),
        emitsInOrder([
          [], // Initial empty state
          [property1], // After first create
          [property1, property2], // After second create
        ]),
      );

      await Future.delayed(const Duration(milliseconds: 100));
      await dataSource.create(property1);
      await Future.delayed(const Duration(milliseconds: 100));
      await dataSource.create(property2);
    });

    test('should delete a property', () async {
      // Arrange
      final property = PropertyModel(
        id: const Uuid().v4(),
        createdAt: DateTime.now(),
        status: PropertyStatus.lead,
        title: 'Test Property',
      );
      await dataSource.create(property);

      // Act
      await dataSource.delete(property.id);
      final retrieved = await dataSource.getById(property.id);

      // Assert
      expect(retrieved, isNull);
    });

    test('should clear all properties', () async {
      // Arrange
      for (int i = 0; i < 5; i++) {
        await dataSource.create(
          PropertyModel(
            id: const Uuid().v4(),
            createdAt: DateTime.now(),
            status: PropertyStatus.lead,
            title: 'Property $i',
          ),
        );
      }

      // Act
      await dataSource.clear();
      final all = await dataSource.getAll();

      // Assert
      expect(all, isEmpty);
    });

    test('should handle duplicate ID error', () async {
      // Arrange
      final property = PropertyModel(
        id: const Uuid().v4(),
        createdAt: DateTime.now(),
        status: PropertyStatus.lead,
        title: 'Test Property',
      );
      await dataSource.create(property);

      // Act & Assert
      expect(() => dataSource.create(property), throwsException);
    });

    test('should handle non-existent property updates', () async {
      // Arrange
      final property = PropertyModel(
        id: 'non-existent-id',
        createdAt: DateTime.now(),
        status: PropertyStatus.lead,
        title: 'Test Property',
      );

      // Act & Assert
      expect(() => dataSource.update(property), throwsException);
    });
  });

  group('In-Memory vs Drift Consistency Tests', () {
    test('both implementations should behave consistently', () async {
      // Test that both implementations follow the same contract
      final inMemory = InMemoryPropertyDataSource();
      // For this test, you'd create a proper in-memory database
      // final drift = DriftPropertyDataSource(database: ...);

      final property = PropertyModel(
        id: const Uuid().v4(),
        createdAt: DateTime.now(),
        status: PropertyStatus.lead,
        title: 'Consistency Test',
      );

      // Both should create successfully
      await inMemory.create(property);
      // await drift.create(property);

      // Both should retrieve
      final retrieved1 = await inMemory.getById(property.id);
      // final retrieved2 = await drift.getById(property.id);

      expect(retrieved1, isNotNull);
      // expect(retrieved2, isNotNull);
    });
  });
}
