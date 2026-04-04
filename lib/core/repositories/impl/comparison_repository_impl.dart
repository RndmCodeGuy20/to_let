import 'package:to_let/core/datasources/comparison_data_source.dart';
import 'package:to_let/core/entities/property_comparison.dart';
import 'package:to_let/core/errors/failures.dart';
import 'package:to_let/core/types/result.dart';
import 'package:to_let/core/repositories/comparison_repository.dart';

class ComparisonRepositoryImpl implements ComparisonRepository {
  final ComparisonDataSource _dataSource;

  ComparisonRepositoryImpl({required ComparisonDataSource dataSource})
      : _dataSource = dataSource;

  @override
  Stream<Result<PropertyComparison?>> watchForProperties(
      String propertyAId, String propertyBId) {
    return _dataSource
        .watchForProperties(propertyAId, propertyBId)
        .map((c) => Result<PropertyComparison?>.success(c))
      ..handleError((Object e, StackTrace st) =>
          Result<PropertyComparison?>.failure(
              RepositoryFailure('Stream error: $e', st)));
  }

  @override
  Future<Result<PropertyComparison>> getById(String id) async {
    try {
      final comparison = await _dataSource.getById(id);
      if (comparison == null) {
        return Result.failure(RepositoryFailure('Comparison not found: $id'));
      }
      return Result.success(comparison);
    } catch (e, st) {
      return Result.failure(
          RepositoryFailure('Failed to get comparison: $e', st));
    }
  }

  @override
  Future<Result<PropertyComparison>> create(
      PropertyComparison comparison) async {
    try {
      await _dataSource.create(comparison);
      final created = await _dataSource.getById(comparison.id);
      if (created == null) {
        return Result.failure(RepositoryFailure(
            'Comparison not found after create: ${comparison.id}'));
      }
      return Result.success(created);
    } catch (e, st) {
      return Result.failure(
          RepositoryFailure('Failed to create comparison: $e', st));
    }
  }

  @override
  Future<Result<void>> update(PropertyComparison comparison) async {
    try {
      await _dataSource.update(comparison);
      return const Result.success(null);
    } catch (e, st) {
      return Result.failure(
          RepositoryFailure('Failed to update comparison: $e', st));
    }
  }

  @override
  Future<Result<void>> delete(String id) async {
    try {
      await _dataSource.delete(id);
      return const Result.success(null);
    } catch (e, st) {
      return Result.failure(
          RepositoryFailure('Failed to delete comparison: $e', st));
    }
  }
}
