import 'package:to_let/core/datasources/broker_data_source.dart';
import 'package:to_let/core/entities/broker.dart';
import 'package:to_let/core/errors/failures.dart';
import 'package:to_let/core/types/result.dart';
import 'package:to_let/core/repositories/broker_repository.dart';

class BrokerRepositoryImpl implements BrokerRepository {
  final BrokerDataSource _dataSource;

  BrokerRepositoryImpl({required BrokerDataSource dataSource})
      : _dataSource = dataSource;

  @override
  Stream<Result<List<Broker>>> watchAll() {
    return _dataSource.watchAll().map((brokers) => Result.success(brokers))
      ..handleError((Object e, StackTrace st) =>
          Result<List<Broker>>.failure(
              RepositoryFailure('Stream error: $e', st)));
  }

  @override
  Future<Result<List<Broker>>> getAll() async {
    try {
      return Result.success(await _dataSource.getAll());
    } catch (e, st) {
      return Result.failure(
          RepositoryFailure('Failed to get brokers: $e', st));
    }
  }

  @override
  Future<Result<Broker>> getById(String id) async {
    try {
      final broker = await _dataSource.getById(id);
      if (broker == null) {
        return Result.failure(RepositoryFailure('Broker not found: $id'));
      }
      return Result.success(broker);
    } catch (e, st) {
      return Result.failure(RepositoryFailure('Failed to get broker: $e', st));
    }
  }

  @override
  Future<Result<Broker>> create(Broker broker) async {
    try {
      await _dataSource.create(broker);
      final created = await _dataSource.getById(broker.id);
      if (created == null) {
        return Result.failure(
            RepositoryFailure('Broker not found after create: ${broker.id}'));
      }
      return Result.success(created);
    } catch (e, st) {
      return Result.failure(
          RepositoryFailure('Failed to create broker: $e', st));
    }
  }

  @override
  Future<Result<Broker>> update(Broker broker) async {
    try {
      await _dataSource.update(broker);
      final updated = await _dataSource.getById(broker.id);
      if (updated == null) {
        return Result.failure(
            RepositoryFailure('Broker not found after update: ${broker.id}'));
      }
      return Result.success(updated);
    } catch (e, st) {
      return Result.failure(
          RepositoryFailure('Failed to update broker: $e', st));
    }
  }

  @override
  Future<Result<void>> delete(String id) async {
    try {
      await _dataSource.delete(id);
      return const Result.success(null);
    } catch (e, st) {
      return Result.failure(
          RepositoryFailure('Failed to delete broker: $e', st));
    }
  }
}
