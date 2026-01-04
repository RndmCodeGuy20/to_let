import 'dart:async';
import '../../datasources/property_data_source.dart';
import '../../entities/property.dart';
import '../../enums/property_status.dart';
import '../../errors/failures.dart';
import '../../models/property_model.dart';
import '../../types/result.dart';
import '../../utils/app_logger.dart';
import '../property_repository.dart';

/// Implementation of PropertyRepository using a data source
class PropertyRepositoryImpl implements PropertyRepository {
  final PropertyDataSource _dataSource;

  PropertyRepositoryImpl({required PropertyDataSource dataSource})
    : _dataSource = dataSource;

  @override
  Stream<Result<List<Property>>> watchAll() {
    AppLogger.info('[PropertyRepository] watchAll() - Setting up stream');

    return _dataSource.watchAll().transform(
      StreamTransformer<
        List<PropertyModel>,
        Result<List<Property>>
      >.fromHandlers(
        handleData: (models, sink) {
          try {
            AppLogger.debug(
              '[PropertyRepository] Stream received ${models.length} models',
            );
            final properties = models
                .map((m) => Property.fromModel(m))
                .toList();
            AppLogger.debug(
              '[PropertyRepository] Converted to ${properties.length} entities',
            );
            sink.add(Result.success(properties));
          } catch (e, st) {
            AppLogger.error(
              '[PropertyRepository] Error converting models',
              e,
              st,
            );
            sink.add(
              Result.failure(
                RepositoryFailure('Failed to convert property models: $e', st),
              ),
            );
          }
        },
        handleError: (error, stackTrace, sink) {
          AppLogger.error(
            '[PropertyRepository] Stream error',
            error,
            stackTrace,
          );
          sink.add(
            Result.failure(
              RepositoryFailure('Stream error: $error', stackTrace),
            ),
          );
        },
      ),
    );
  }

  @override
  Future<Result<List<Property>>> getAll() async {
    AppLogger.info('[PropertyRepository] getAll() called');

    try {
      final models = await _dataSource.getAll();
      final properties = models.map((m) => Property.fromModel(m)).toList();

      AppLogger.info(
        '[PropertyRepository] Retrieved ${properties.length} properties',
      );
      return Result.success(properties);
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] getAll() failed', e, st);
      return Result.failure(
        RepositoryFailure('Failed to get all properties: $e', st),
      );
    }
  }

  @override
  Future<Result<Property>> getById(String id) async {
    AppLogger.info('[PropertyRepository] getById() called for id: $id');

    try {
      final model = await _dataSource.getById(id);

      if (model == null) {
        AppLogger.warning('[PropertyRepository] Property not found: $id');
        return Result.failure(RepositoryFailure('Property not found: $id'));
      }

      final property = Property.fromModel(model);
      AppLogger.info('[PropertyRepository] Found property: $id');
      return Result.success(property);
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] getById() failed', e, st);
      return Result.failure(
        RepositoryFailure('Failed to get property: $e', st),
      );
    }
  }

  @override
  Future<Result<Property>> create(Property property) async {
    AppLogger.info('[PropertyRepository] create() called for: ${property.id}');

    try {
      final model = property.toModel();
      final created = await _dataSource.create(model);
      final result = Property.fromModel(created);

      AppLogger.info('[PropertyRepository] Property created: ${result.id}');
      return Result.success(result);
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] create() failed', e, st);
      return Result.failure(
        RepositoryFailure('Failed to create property: $e', st),
      );
    }
  }

  @override
  Future<Result<Property>> update(Property property) async {
    AppLogger.info('[PropertyRepository] update() called for: ${property.id}');

    try {
      final model = property.toModel();
      final updated = await _dataSource.update(model);
      final result = Property.fromModel(updated);

      AppLogger.info('[PropertyRepository] Property updated: ${result.id}');
      return Result.success(result);
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] update() failed', e, st);
      return Result.failure(
        RepositoryFailure('Failed to update property: $e', st),
      );
    }
  }

  @override
  Future<Result<Property>> updateStatus(
    String id,
    PropertyStatus status,
  ) async {
    AppLogger.info(
      '[PropertyRepository] updateStatus() for: $id -> ${status.name}',
    );

    try {
      final updated = await _dataSource.updateStatus(id, status);
      final result = Property.fromModel(updated);

      AppLogger.info(
        '[PropertyRepository] Status updated: $id -> ${status.name}',
      );
      return Result.success(result);
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] updateStatus() failed', e, st);
      return Result.failure(
        RepositoryFailure('Failed to update property status: $e', st),
      );
    }
  }

  @override
  Future<Result<void>> delete(String id) async {
    AppLogger.info('[PropertyRepository] delete() called for: $id');

    try {
      await _dataSource.delete(id);
      AppLogger.info('[PropertyRepository] Property deleted: $id');
      return const Result.success(null);
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] delete() failed', e, st);
      return Result.failure(
        RepositoryFailure('Failed to delete property: $e', st),
      );
    }
  }

  @override
  Future<Result<void>> clear() async {
    AppLogger.info('[PropertyRepository] clear() called');

    try {
      await _dataSource.clear();
      AppLogger.info('[PropertyRepository] All properties cleared');
      return const Result.success(null);
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] clear() failed', e, st);
      return Result.failure(
        RepositoryFailure('Failed to clear properties: $e', st),
      );
    }
  }
}
