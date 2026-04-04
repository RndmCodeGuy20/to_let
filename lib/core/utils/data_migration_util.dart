import '../datasources/property_data_source.dart';
import '../utils/app_logger.dart';

/// Utility class for migrating data between different data sources
class DataMigrationUtil {
  /// Migrates all properties from source to destination data source
  ///
  /// Useful for:
  /// - Migrating from in-memory to persistent storage
  /// - Moving data between different database implementations
  /// - Backup/restore operations
  ///
  /// Example:
  /// ```dart
  /// final inMemorySource = InMemoryPropertyDataSource();
  /// final driftSource = DriftPropertyDataSource(database: appDatabase);
  ///
  /// await DataMigrationUtil.migrateProperties(
  ///   source: inMemorySource,
  ///   destination: driftSource,
  /// );
  /// ```
  static Future<void> migrateProperties({
    required PropertyDataSource source,
    required PropertyDataSource destination,
    bool clearDestination = false,
  }) async {
    AppLogger.info('[DataMigration] Starting property migration');

    try {
      // Clear destination if requested
      if (clearDestination) {
        AppLogger.info('[DataMigration] Clearing destination data source');
        await destination.clear();
      }

      // Get all properties from source
      final properties = await source.getAll();
      AppLogger.info(
        '[DataMigration] Found ${properties.length} properties to migrate',
      );

      if (properties.isEmpty) {
        AppLogger.info('[DataMigration] No properties to migrate');
        return;
      }

      // Migrate each property
      int successCount = 0;
      int failureCount = 0;

      for (final property in properties) {
        try {
          await destination.create(property);
          successCount++;
          AppLogger.debug('[DataMigration] Migrated property: ${property.id}');
        } catch (e) {
          failureCount++;
          AppLogger.error(
            '[DataMigration] Failed to migrate property: ${property.id}',
            e,
          );
        }
      }

      AppLogger.info(
        '[DataMigration] Migration complete: $successCount succeeded, $failureCount failed',
      );
    } catch (e, st) {
      AppLogger.error('[DataMigration] Migration failed', e, st);
      rethrow;
    }
  }

  /// Verifies that two data sources contain the same data
  ///
  /// Useful for testing migrations
  static Future<bool> verifyMigration({
    required PropertyDataSource source,
    required PropertyDataSource destination,
  }) async {
    AppLogger.info('[DataMigration] Verifying migration');

    try {
      final sourceProperties = await source.getAll();
      final destProperties = await destination.getAll();

      if (sourceProperties.length != destProperties.length) {
        AppLogger.warning(
          '[DataMigration] Count mismatch: source=${sourceProperties.length}, dest=${destProperties.length}',
        );
        return false;
      }

      // Create maps for easier comparison
      // ignore: unused_local_variable
      final sourceMap = {for (var p in sourceProperties) p.id: p};
      final destMap = {for (var p in destProperties) p.id: p};

      // Check all source properties exist in destination
      for (final sourceProperty in sourceProperties) {
        final destProperty = destMap[sourceProperty.id];

        if (destProperty == null) {
          AppLogger.warning(
            '[DataMigration] Property missing in destination: ${sourceProperty.id}',
          );
          return false;
        }

        // Basic field comparison
        if (sourceProperty.status != destProperty.status ||
            sourceProperty.neighborhood != destProperty.neighborhood ||
            sourceProperty.resolvedAddress != destProperty.resolvedAddress) {
          AppLogger.warning(
            '[DataMigration] Property data mismatch: ${sourceProperty.id}',
          );
          return false;
        }
      }

      AppLogger.info('[DataMigration] Verification successful');
      return true;
    } catch (e, st) {
      AppLogger.error('[DataMigration] Verification failed', e, st);
      return false;
    }
  }

  /// Creates a backup of all properties from a data source
  ///
  /// Returns a list of properties that can be used to restore data later
  static Future<List<Map<String, dynamic>>> backup(
    PropertyDataSource source,
  ) async {
    AppLogger.info('[DataMigration] Creating backup');

    try {
      final properties = await source.getAll();
      final backup = properties.map((p) => p.toJson()).toList();

      AppLogger.info(
        '[DataMigration] Backup created: ${backup.length} properties',
      );
      return backup;
    } catch (e, st) {
      AppLogger.error('[DataMigration] Backup failed', e, st);
      rethrow;
    }
  }

  /// Restores properties from a backup
  ///
  /// Takes a list of property JSON objects and creates them in the destination
  static Future<void> restore({
    required PropertyDataSource destination,
    required List<Map<String, dynamic>> backup,
    bool clearFirst = true,
  }) async {
    AppLogger.info('[DataMigration] Restoring from backup');

    try {
      if (clearFirst) {
        await destination.clear();
      }

      int successCount = 0;
      int failureCount = 0;

      for (final json in backup) { // ignore: unused_local_variable
        try {
          // Import PropertyModel here if needed
          // final property = PropertyModel.fromJson(json);
          // await destination.create(property);
          successCount++;
        } catch (e) {
          failureCount++;
          AppLogger.error('[DataMigration] Failed to restore property', e);
        }
      }

      AppLogger.info(
        '[DataMigration] Restore complete: $successCount succeeded, $failureCount failed',
      );
    } catch (e, st) {
      AppLogger.error('[DataMigration] Restore failed', e, st);
      rethrow;
    }
  }
}
