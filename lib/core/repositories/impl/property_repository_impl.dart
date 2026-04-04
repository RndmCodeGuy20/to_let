import 'dart:async';
import 'package:to_let/core/datasources/property_data_source.dart';
import 'package:to_let/core/entities/property.dart';
import 'package:to_let/core/enums/kanban_status.dart';
import 'package:to_let/core/errors/failures.dart';
import 'package:to_let/core/models/property_model.dart';
import 'package:to_let/core/types/result.dart';
import 'package:to_let/core/utils/app_logger.dart';
import 'package:to_let/core/repositories/property_repository.dart';

class PropertyRepositoryImpl implements PropertyRepository {
  final PropertyDataSource _dataSource;

  PropertyRepositoryImpl({required PropertyDataSource dataSource})
      : _dataSource = dataSource;

  // ── Streams ───────────────────────────────────────────────────────────────

  @override
  Stream<Result<List<Property>>> watchAll() {
    AppLogger.info('[PropertyRepository] watchAll() - Setting up stream');
    return _dataSource.watchAll().transform(_modelsToResult());
  }

  @override
  Stream<Result<List<Property>>> watchByStatus(KanbanStatus status) {
    return _dataSource.watchByStatus(status).transform(_modelsToResult());
  }

  @override
  Stream<Result<List<Property>>> watchByBroker(String brokerId) {
    return _dataSource.watchAll().transform(
          StreamTransformer<List<PropertyModel>,
              Result<List<Property>>>.fromHandlers(
            handleData: (models, sink) {
              try {
                final filtered = models
                    .where((m) => m.brokerId == brokerId)
                    .map((m) => m.toEntity())
                    .toList();
                sink.add(Result.success(filtered));
              } catch (e, st) {
                sink.add(Result.failure(
                    RepositoryFailure('Stream filter error: $e', st)));
              }
            },
            handleError: (error, stackTrace, sink) {
              sink.add(Result.failure(
                  RepositoryFailure('Stream error: $error', stackTrace)));
            },
          ),
        );
  }

  // ── Reads ─────────────────────────────────────────────────────────────────

  @override
  Future<Result<List<Property>>> getAll() async {
    try {
      final models = await _dataSource.getAll();
      return Result.success(models.map((m) => m.toEntity()).toList());
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] getAll() failed', e, st);
      return Result.failure(
          RepositoryFailure('Failed to get all properties: $e', st));
    }
  }

  @override
  Future<Result<Property>> getById(String id) async {
    try {
      final model = await _dataSource.getById(id);
      if (model == null) {
        return Result.failure(RepositoryFailure('Property not found: $id'));
      }
      return Result.success(model.toEntity());
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] getById() failed', e, st);
      return Result.failure(
          RepositoryFailure('Failed to get property: $e', st));
    }
  }

  // ── Writes ────────────────────────────────────────────────────────────────

  @override
  Future<Result<Property>> create(Property property) async {
    try {
      final model = PropertyModel.fromEntity(property);
      await _dataSource.create(model);
      final created = await _dataSource.getById(property.id);
      if (created == null) {
        return Result.failure(
            RepositoryFailure('Property not found after create: ${property.id}'));
      }
      return Result.success(created.toEntity());
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] create() failed', e, st);
      return Result.failure(
          RepositoryFailure('Failed to create property: $e', st));
    }
  }

  @override
  Future<Result<Property>> update(Property property) async {
    try {
      final model = PropertyModel.fromEntity(property);
      await _dataSource.update(model);
      final updated = await _dataSource.getById(property.id);
      if (updated == null) {
        return Result.failure(
            RepositoryFailure('Property not found after update: ${property.id}'));
      }
      return Result.success(updated.toEntity());
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] update() failed', e, st);
      return Result.failure(
          RepositoryFailure('Failed to update property: $e', st));
    }
  }

  @override
  Future<Result<void>> updateStatus(String id, KanbanStatus status) async {
    try {
      await _dataSource.updateStatus(id, status);
      return const Result.success(null);
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] updateStatus() failed', e, st);
      return Result.failure(
          RepositoryFailure('Failed to update status: $e', st));
    }
  }

  @override
  Future<Result<void>> delete(String id) async {
    try {
      await _dataSource.delete(id);
      return const Result.success(null);
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] delete() failed', e, st);
      return Result.failure(
          RepositoryFailure('Failed to delete property: $e', st));
    }
  }

  @override
  Future<Result<void>> clear() async {
    try {
      await _dataSource.clear();
      return const Result.success(null);
    } catch (e, st) {
      AppLogger.error('[PropertyRepository] clear() failed', e, st);
      return Result.failure(
          RepositoryFailure('Failed to clear properties: $e', st));
    }
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  StreamTransformer<List<PropertyModel>, Result<List<Property>>>
      _modelsToResult() {
    return StreamTransformer.fromHandlers(
      handleData: (models, sink) {
        try {
          sink.add(Result.success(models.map((m) => m.toEntity()).toList()));
        } catch (e, st) {
          sink.add(
              Result.failure(RepositoryFailure('Conversion error: $e', st)));
        }
      },
      handleError: (error, stackTrace, sink) {
        sink.add(Result.failure(
            RepositoryFailure('Stream error: $error', stackTrace)));
      },
    );
  }
}
