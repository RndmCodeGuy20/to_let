import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../enums/property_status.dart';
import 'converters/property_status_converter.dart';

part 'app_database.g.dart';

/// Drift table definition for Property
class Properties extends Table {
  /// Unique identifier (UUID)
  TextColumn get id => text()();

  /// Creation timestamp
  DateTimeColumn get createdAt => dateTime()();

  /// Last update timestamp (nullable)
  DateTimeColumn get updatedAt => dateTime().nullable()();

  /// Property status (using enum converter)
  IntColumn get status => integer().map(const PropertyStatusConverter())();

  /// Path to primary image (nullable)
  TextColumn get primaryImagePath => text().nullable()();

  /// Property title (nullable)
  TextColumn get title => text().nullable()();

  /// Property address (nullable)
  TextColumn get address => text().nullable()();

  /// Owner name (nullable)
  TextColumn get ownerName => text().nullable()();

  /// Owner phone number (nullable)
  TextColumn get ownerPhone => text().nullable()();

  /// Monthly rent (nullable)
  RealColumn get rent => real().nullable()();

  /// Financial details (nullable, stored as JSON string)
  TextColumn get financialDetails => text().nullable()();

  /// Additional notes (nullable)
  TextColumn get notes => text().nullable()();

  /// Additional property photos (nullable, stored as JSON array of paths)
  TextColumn get additionalPhotos => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Main database class using Drift
@DriftDatabase(tables: [Properties])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  // Provide a custom executor for testing
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Handle future migrations here
        if (from < 2) {
          // Add additionalPhotos column in version 2
          await m.addColumn(properties, properties.additionalPhotos);
        }
        if (from < 3) {
          // Add financialDetails column in version 3
          await m.addColumn(properties, properties.financialDetails);
        }
      },
      beforeOpen: (details) async {
        // Enable foreign keys if needed in future
        // await customStatement('PRAGMA foreign_keys = ON');
      },
    );
  }
}

/// Opens the database connection
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    // Get the application documents directory
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'to_let_app.sqlite'));

    return driftDatabase(
      name: 'to_let_app',
      native: DriftNativeOptions(databasePath: () async => file.path),
    );
  });
}
