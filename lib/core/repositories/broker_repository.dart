import 'package:to_let/core/entities/broker.dart';
import 'package:to_let/core/types/result.dart';

abstract class BrokerRepository {
  Stream<Result<List<Broker>>> watchAll();
  Future<Result<List<Broker>>> getAll();
  Future<Result<Broker>> getById(String id);
  Future<Result<Broker>> create(Broker broker);
  Future<Result<Broker>> update(Broker broker);
  Future<Result<void>> delete(String id);
}
