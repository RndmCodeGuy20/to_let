import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:to_let/core/enums/kanban_status.dart';
import 'package:to_let/core/enums/property_type.dart';
import 'package:to_let/core/enums/property_source.dart';
import 'package:to_let/core/enums/call_outcome.dart';
import 'package:to_let/core/enums/broker_reliability.dart';
import 'package:to_let/core/enums/comparison_verdict.dart';
import 'package:to_let/core/entities/property_comparison.dart';
import 'converters/drift_converters.dart';

part 'app_database.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Table definitions
// ─────────────────────────────────────────────────────────────────────────────

@DataClassName('PropertyRow')
class Properties extends Table {
  TextColumn get id              => text()();
  TextColumn get brokerId        => text().nullable()();
  RealColumn get latitude        => real()();
  RealColumn get longitude       => real()();
  TextColumn get resolvedAddress => text().nullable()();
  TextColumn get neighborhood    => text().nullable()();
  IntColumn  get type            => integer().map(const PropertyTypeConverter())();
  IntColumn  get source          => integer().map(const PropertySourceConverter())();
  TextColumn get photoUris       => text().withDefault(const Constant('[]'))();
  TextColumn get ownerName       => text().nullable()();
  TextColumn get ownerPhone      => text().nullable()();
  IntColumn  get rentMonthly     => integer().nullable()();
  IntColumn  get deposit         => integer().nullable()();
  IntColumn  get maintenance     => integer().nullable()();
  IntColumn  get miscellaneous   => integer().nullable()();
  BoolColumn get hasParking      => boolean().nullable()();
  BoolColumn get hasPowerBackup  => boolean().nullable()();
  BoolColumn get hasCctv         => boolean().nullable()();
  BoolColumn get isPetFriendly   => boolean().nullable()();
  TextColumn get facing          => text().nullable()();
  TextColumn get furnishing      => text().nullable()();
  IntColumn  get balconies       => integer().nullable()();
  IntColumn  get status          => integer().map(const KanbanStatusConverter())();
  IntColumn  get floorNumber     => integer().nullable()();
  BoolColumn get addressResolved => boolean().withDefault(const Constant(false))();
  BoolColumn get phoneExtracted  => boolean().withDefault(const Constant(false))();
  BoolColumn get rentExtracted   => boolean().withDefault(const Constant(false))();
  DateTimeColumn get capturedAt  => dateTime()();
  DateTimeColumn get lastContactedAt => dateTime().nullable()();
  TextColumn get notes           => text().nullable()();
  RealColumn get distanceKm      => real().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BrokerRow')
class Brokers extends Table {
  TextColumn  get id          => text()();
  TextColumn  get name        => text().nullable()();
  TextColumn  get phone       => text()();
  IntColumn   get reliability =>
      integer().map(const BrokerReliabilityConverter())();
  TextColumn  get notes       => text().nullable()();
  DateTimeColumn get addedAt  => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CallLogRow')
class CallLogs extends Table {
  TextColumn  get id         => text()();
  TextColumn  get propertyId => text().references(Properties, #id)();
  IntColumn   get outcome    => integer().map(const CallOutcomeConverter())();
  TextColumn  get note       => text().nullable()();
  DateTimeColumn get calledAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ComparisonRow')
class Comparisons extends Table {
  TextColumn  get id          => text()();
  TextColumn  get propertyAId => text().references(Properties, #id)();
  TextColumn  get propertyBId => text().references(Properties, #id)();
  IntColumn   get verdict     =>
      integer().nullable().map(const NullableComparisonVerdictConverter())();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ComparisonNoteRow')
class ComparisonNotes extends Table {
  TextColumn  get id           => text()();
  TextColumn  get comparisonId => text().references(Comparisons, #id)();
  // 'text' conflicts with Drift's Table.text() method — use named() to keep the DB column as 'text'
  TextColumn  get noteText     => text().named('text')();
  IntColumn   get target       => integer().map(const NoteTargetConverter())();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// ─────────────────────────────────────────────────────────────────────────────
// Database
// ─────────────────────────────────────────────────────────────────────────────

@DriftDatabase(tables: [Properties, Brokers, CallLogs, Comparisons, ComparisonNotes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 4) {
          await _migrateToV4(m);
        }
      },
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON');
      },
    );
  }

  /// Migrate old flat schema (v1-v3) to v4.
  ///
  /// Strategy:
  /// 1. Rename old properties table to _properties_old
  /// 2. Create all new tables
  /// 3. Insert migrated rows into properties
  /// 4. Drop _properties_old
  ///
  /// Status mapping (PropertyStatus → KanbanStatus by index):
  ///   0=lead→0, 1=called→1(contacted), 2=followUp→5, 3=shortlisted→3, 4=dropped→4(rejected)
  Future<void> _migrateToV4(Migrator m) async {
    await customStatement(
        'ALTER TABLE properties RENAME TO _properties_old');

    await m.createTable(properties);
    await m.createTable(brokers);
    await m.createTable(callLogs);
    await m.createTable(comparisons);
    await m.createTable(comparisonNotes);

    await customStatement('''
      INSERT INTO properties (
        id, broker_id, latitude, longitude,
        resolved_address, neighborhood, type, source,
        photo_uris, owner_name, owner_phone,
        rent_monthly, deposit, maintenance, miscellaneous,
        has_parking, has_power_backup, has_cctv, is_pet_friendly,
        facing, furnishing, balconies, status, floor_number,
        address_resolved, phone_extracted, rent_extracted,
        captured_at, last_contacted_at, notes, distance_km
      )
      SELECT
        id,
        NULL,                          -- broker_id
        0.0,                           -- latitude
        0.0,                           -- longitude
        address,                       -- resolved_address
        NULL,                          -- neighborhood
        5,                             -- type = PropertyType.unknown
        2,                             -- source = PropertySource.unknown
        COALESCE(additional_photos, '[]'),  -- photo_uris
        owner_name,
        owner_phone,
        CASE WHEN rent IS NOT NULL AND rent > 0
             THEN CAST(ROUND(rent) AS INTEGER)
             ELSE NULL END,            -- rent_monthly
        NULL, NULL, NULL,             -- deposit, maintenance, miscellaneous
        NULL, NULL, NULL, NULL,       -- parking, power_backup, cctv, pet_friendly
        NULL, NULL, NULL,             -- facing, furnishing, balconies
        CASE status
          WHEN 0 THEN 0   -- lead → lead
          WHEN 1 THEN 1   -- called → contacted
          WHEN 2 THEN 5   -- followUp → followUp
          WHEN 3 THEN 3   -- shortlisted → shortlisted
          WHEN 4 THEN 4   -- dropped → rejected
          ELSE 0
        END,
        NULL,                          -- floor_number
        CASE WHEN address IS NOT NULL THEN 1 ELSE 0 END,
        CASE WHEN owner_phone IS NOT NULL THEN 1 ELSE 0 END,
        CASE WHEN rent IS NOT NULL AND rent > 0 THEN 1 ELSE 0 END,
        created_at,                    -- captured_at
        NULL,                          -- last_contacted_at
        notes,
        NULL                           -- distance_km
      FROM _properties_old
    ''');

    await customStatement('DROP TABLE _properties_old');
  }
}

// ─────────────────────────────────────────────────────────────────────────────

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'to_let_app.sqlite'));
    return driftDatabase(
      name: 'to_let_app',
      native: DriftNativeOptions(databasePath: () async => file.path),
    );
  });
}
